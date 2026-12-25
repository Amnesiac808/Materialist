#!/usr/bin/env python3
"""Pulls the quest list that ships in Materialist from the internet and writes
QuestData.lua: which quests each item belongs to, and what's known about them.

    python3 tools/quests.py            (needs git, lua and an internet connection)
    python3 tools/quests.py --keep DIR (keeps the downloads in DIR and reuses them)

Where it comes from:
  * wago.tools: the WoW Forever game client's own tables. Which item starts which
    quest, which quests exist in Forever, item names and zones. Also which items
    open a lock or have a "Use:" effect, so the addon never offers to delete them.
  * AllTheThings (MIT): its hand-kept WoW Forever quests. What each one needs,
    who gives it, for which side and class.
  * pfQuest (MIT): Classic quest items, to fill gaps. Only for quests that
    AllTheThings or the Forever client has.
The two licences are in LICENSE-DATA.txt, which ships with the addon.
"""
import argparse, collections, csv, datetime, json, os, re, subprocess, sys, tempfile, urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
ADDON = os.path.dirname(HERE)
AGENT = {"User-Agent": "Materialist-quest-data/1.0"}
PFQUEST = "https://raw.githubusercontent.com/shagu/pfQuest/master/db/"

ap = argparse.ArgumentParser()
ap.add_argument("--keep")
work = ap.parse_args().keep or tempfile.mkdtemp(prefix="materialist-quests-")
os.makedirs(work, exist_ok=True)

CLASS = {1: "WARRIOR", 2: "PALADIN", 4: "HUNTER", 8: "ROGUE", 16: "PRIEST", 64: "SHAMAN", 128: "MAGE", 256: "WARLOCK", 1024: "DRUID"}


def get(url, name):
    path = os.path.join(work, name)
    if not os.path.exists(path):
        with urllib.request.urlopen(urllib.request.Request(url, headers=AGENT), timeout=180) as r:
            body = r.read()
        with open(path, "wb") as f:
            f.write(body)
    return path


# The newest WoW Forever build wago.tools has read.
build = json.load(open(get("https://wago.tools/api/builds/wowf/latest", "build.json")))
build = build.get("version") or build["build"]["version"]
def table(name):
    return csv.DictReader(open(get(f"https://wago.tools/db2/{name}/csv?version={build}", f"{name}.{build}.csv"), encoding="utf-8"))

item_name, starts = {}, {}
for r in table("ItemSparse"):
    item_name[int(r["ID"])] = r["Display_lang"]
    if r["StartQuestID"] not in ("", "0"):
        starts[int(r["ID"])] = int(r["StartQuestID"])
quest_class = {int(r["ID"]) for r in table("Item") if r["ClassID"] == "12"}
# Things you may still want when their quest is long finished: whatever a door,
# chest or cage asks for (Type 1 is an item) or is called a key, and whatever
# can be used (trigger 0).
keys = {i for i, n in item_name.items() if re.search(r"\bkey(s|stone|stones)?\b", n, re.I)}
for r in table("Lock"):
    keys.update(int(r[f"_Index_{n}"]) for n in range(8) if r[f"Type_{n}"] == "1")
on_use = {r["ID"] for r in table("ItemEffect") if r["TriggerType"] == "0"}
usable = {int(r["ItemID"]) for r in table("ItemXItemEffect") if r["ItemEffectID"] in on_use}
if len(keys) < 100 or len(usable) < 1000:
    sys.exit(f"Only {len(keys)} keys and {len(usable)} usable items came back, so something's wrong. QuestData.lua is left as it was.")
in_client = {int(r["ID"]) for r in table("QuestV2")}
squash = lambda s: re.sub(r"[^A-Z]", "", s.upper())
maps = {}
for r in table("UiMap"):
    maps.setdefault(squash(r["Name_lang"]), int(r["ID"]))

# AllTheThings: only its Forever folder.
att = os.path.join(work, "AllTheThings")
if not os.path.exists(att):
    git = lambda *a: subprocess.run(["git", "-c", "core.hooksPath=/dev/null", *a], check=True)
    git("clone", "-q", "--depth", "1", "--filter=blob:none", "--no-checkout", "https://github.com/ATTWoWAddon/AllTheThings.git", att)
    git("-C", att, "sparse-checkout", "set", "--no-cone", "/.contrib/.db/forever/**/*.lua", "!/.contrib/.db/forever/.config/")
    git("-C", att, "checkout", "-q")
listing = os.path.join(work, "files.txt")
with open(listing, "w") as f:
    for root, _, names in sorted(os.walk(os.path.join(att, ".contrib/.db/forever"))):
        f.writelines(os.path.join(root, n) + "\n" for n in sorted(names) if n.endswith(".lua"))
named = os.path.join(work, "names.tsv")
with open(named, "w", encoding="utf-8") as f:
    f.writelines(f"{i}\t{n}\n" for i, n in item_name.items())
out = subprocess.run(["lua", os.path.join(HERE, "att_quests.lua"), listing, named], check=True, capture_output=True, text=True, encoding="utf-8", cwd=HERE)
print("AllTheThings:", out.stderr.strip())


def items(s):
    return {int(p.split("x")[0]): int(p.split("x")[1]) if "x" in p else 0 for p in s.split(",") if p}


# Their own notes on a name: "[H]", "(Alliance)", "(Before 2015)", "TODO: ...",
# "Completes with ..." (in place of one).
def clean(name):
    name = name.replace('\\"', '"')
    name = re.sub(r"^(TODO|Completes with\b).*|\s*\((classic|TBC|Contributor|Original|Post \d|after \d|Orgrimmar;|Part 1 -).*|(?<=\d\)) / .*", "", name, flags=re.I)
    return re.sub(r"\s*(\[[^\]]*\]|\((A|H|Alliance|Horde|Repeatable|Before \d+|After \d+)\))", "", name).strip()


quests = {}
links = collections.defaultdict(dict)  # item -> quest -> "s" (starts it), count needed (0 = not known), "p" (part of it) or "g" (you get it from the quest)
def link(item, quest, how):
    if item not in item_name:
        return  # not an item Forever has
    had = links[item].get(quest)
    rank = lambda h: {None: 0, "g": 1, "p": 2, 0: 3, "s": 5}.get(h, 4)
    if rank(how) > rank(had):
        links[item][quest] = how


unknown_maps = collections.Counter()
for line in out.stdout.splitlines():
    qid, title, side, classes, again, level, zone, giver, s, needs, part, listed = line.split("\t")
    qid = int(qid)
    title = clean(title)
    if not set(classes.split("+")) <= set(CLASS.values()):
        classes = ""  # "everyone except...", which isn't worth a line
    if zone and squash(zone) not in maps:
        unknown_maps[zone] += 1
    quests[qid] = dict(title=title, side=side, classes=classes, again=again, level=level, map=maps.get(squash(zone), "") if zone else "",
                       giver=clean(re.sub(r"^.*\[TBC\+\] / |\s*<[^>]*>|\s*\([^)]*\)$", "", giver)))
    for i in items(s): link(i, qid, "s")
    for i, n in items(needs).items(): link(i, qid, n)
    for i in items(part): link(i, qid, "p")
    # Rewards and the like. Only quest items: nobody wonders about the rest.
    for i in items(listed):
        if i in quest_class: link(i, qid, "g")

# pfQuest: Lua tables, simple enough to read as text.
def blocks(path):
    for m in re.finditer(r"\n  \[(\d+)\] = \{(.*?)\n  \},", open(path, encoding="utf-8").read(), re.S):
        yield int(m.group(1)), m.group(2)
titles = {}
for qid, body in blocks(get(PFQUEST + "enUS/quests.lua", "pfquest-titles.lua")):
    m = re.search(r'\["T"\] = "((?:[^"\\]|\\.)*)"', body)
    if m: titles[qid] = re.sub(r"\\(.)", r"\1", m.group(1))
for qid, body in blocks(get(PFQUEST + "quests.lua", "pfquest-quests.lua")):
    if qid not in quests and qid not in in_client:
        continue
    def part(name):
        m = re.search(r'\["%s"\] = \{(.*?)\n    \},' % name, body, re.S)
        m = m and re.search(r'\["I"\] = \{([^}]*)\}', m.group(1))
        return [int(x) for x in re.findall(r"\d+", m.group(1))] if m else []
    def number(name):
        m = re.search(r'\n    \["%s"\] = (\d+)' % name, body)
        return int(m.group(1)) if m else 0
    if qid not in quests:
        race, cls = number("race"), number("class")
        quests[qid] = dict(title=titles.get(qid, ""), side="A" if race and not race & 178 else "H" if race and not race & 77 else "",
                           classes="+".join(n for bit, n in CLASS.items() if cls & bit), again="", level=number("min") or "", map="", giver="")
    for i in part("start"): link(i, qid, "s")
    for i in part("obj"): link(i, qid, 0)
# The game's own word on what starts what comes last, so it wins.
for i, qid in starts.items():
    quests.setdefault(qid, dict(title=titles.get(qid, ""), side="", classes="", again="", level="", map="", giver=""))
    link(i, qid, "s")
for qid, q in quests.items():
    q["title"] = q["title"] or titles.get(qid, "")

# Quests that never made it into the game, and quest 1, a developer's test.
unused = {qid for qid, q in quests.items() if re.search(r"<(UNUSED|NYI|TXT|TEST)>|^(UNUSED|REUSE|DEPRECATED)\b|\(removed\)|\(123\)aa$", q["title"], re.I)}
for i in list(links):
    links[i] = {q: how for q, how in links[i].items() if q not in unused}
    if not links[i]: del links[i]
used = {q for of in links.values() for q in of}
rows = []
for qid in sorted(used):
    q = quests[qid]
    if not q["title"]:
        continue  # mostly Season of Discovery leftovers; the addon asks the game for the name
    row = "|".join(str(x) for x in (qid, q["title"], q["side"], q["classes"], {"again": "r", "yearly": "y"}.get(q["again"], ""), q["level"], q["map"], q["giver"]))
    assert row.count("|") == 7 and "]==]" not in row and "\n" not in row, row
    rows.append(row.rstrip("|"))
lines = []
for i in sorted(set(links) | (keys & quest_class)):
    of = [f"{q}{how}" if how in ("s", "p", "g") else f"{q}x{how}" if how else str(q) for q, how in sorted(links.get(i, {}).items())]
    lines.append(f"{i}:" + ",".join(of + ["k"] * (i in keys) + ["u"] * (i in usable)))

if len(rows) < 3000 or len(links) < 3000:
    sys.exit(f"Only {len(rows)} quests and {len(links)} items came back, so something's wrong. QuestData.lua is left as it was.")
with open(os.path.join(ADDON, "QuestData.lua"), "w", encoding="utf-8", newline="\n") as f:
    f.write(f"""-- Materialist quest list. Made by tools/quests.py, so don't edit it by hand.
-- From the WoW Forever client's own tables (wago.tools), AllTheThings and
-- pfQuest; the last two are under the MIT licence, see LICENSE-DATA.txt.
Materialist = Materialist or {{}}
Materialist.QuestData = {{
	pulled = "{datetime.date.today().isoformat()}", build = "{build}", quests = {len(rows)}, items = {len(links)},
	-- quest|title|side|classes|r = repeatable, y = yearly|level|map|who gives it
	questRows = [==[

""" + "\n".join(rows) + """
]==],
	-- item:quest, then x and how many it needs, s = the item starts it, p = part of it, g = you get it from it.
	-- After those: k = it's a key, u = it has a use.
	itemRows = [==[

""" + "\n".join(lines) + """
]==],
}
""")
print(f"Forever {build}: {len(links)} items linked to {len(rows)} quests ({len(used) - len(rows)} more without a title), {sum(len(v) for v in links.values())} links")
if unknown_maps: print("Zones without a map:", dict(unknown_maps.most_common(12)))
