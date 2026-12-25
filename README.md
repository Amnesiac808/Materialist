# Materialist

A WoW Forever addon that tells you which crafting materials in your bags
and bank you can sell, which to keep for recipes you haven't trained yet,
which you still need for skill-ups, and which to mail to another of your
characters. At the bank it moves them in or out for you, a whole group at
a time. It lists the recipes that still give skill-ups with how many you
could make right now, and points out any item a vendor pays more for than
the auction house.

## Installing

1. Unzip the download. It contains one folder, `Materialist`.
2. Move that folder into your WoW Forever AddOns folder, so you end up with
   `World of Warcraft/_forever_/Interface/AddOns/Materialist/Materialist.toc`.
   If you end up with `AddOns/Materialist/Materialist/...`, or a folder named
   after the zip with `Materialist` inside, the game won't see it: move the
   inner `Materialist` folder straight into `AddOns`.
3. If the game is running, type `/reload`; there's no need to quit. Otherwise
   start the game. Make sure Materialist is ticked in the AddOns list on the
   character select screen. If it isn't listed, restart the game.

It doesn't need any other addon.

## Getting started

1. `/reload` (or restart) with Materialist enabled.
2. Type `/materialist` (or `/mats`), or click Materialist in the minimap's addon
   menu. The first time, it opens on the **Professions** tab, which lists
   your crafting professions.
3. Click **Scan** next to each profession. That opens the profession window,
   and Materialist reads every recipe in it, learned or not. Opening a
   profession from your spellbook works just as well. After that it
   re-reads a profession whenever you open it.

Profession data is saved **per character**, so what each character is told
comes from its own professions. Do this once on each character you play;
that's also what lets your characters see each other's needs (see below).

## What the marks mean

| Mark | Meaning |
|---|---|
| **Sell** | Your recipes use it, but none of them can give a skill-up any more. |
| **Vendor** | It sells for more at a vendor than on the auction house. Any item you could sell can get this, not only materials (see *Vendor or auction house*). |
| **Unused** | A trade good none of your professions use at all. Only shown once every crafting profession you have has been scanned. |
| **Mail** | This character doesn't need it, but another of yours does (or keeps it). Only characters you can mail count: same faction, and the same or a connected realm (on WoW Forever, the same rules). Never something that's soulbound once picked up. |
| **Keep** | Nothing you know needs it today, but a recipe you haven't trained does, and it's within reach (see *Keep horizon*). |
| **Needed** | A recipe you already know can still give skill-ups from it, a quest in your log asks for it, or it's a tool one of your professions needs in your bags (enchanting rods, hammers, mining picks, skinning knives, fishing poles, Arclight Spanner and so on). |
| **Done** | A quest item, and you've finished every quest it's known to be for. |
| **Quest?** | A quest item that isn't for any quest you have now. Its tooltip says which quest it's for, so check before deleting (see *Quest items*). |

Hover any item (in your bags, bank or the window) and the tooltip shows the
mark and the reason: which recipes, the skill each goes grey at, which quest,
or which of your characters wants it. For example, a Keep item might list
*Tailoring: Admiral's Hat (Tailoring / Hoods, grey at 245)*.

The tooltip also says how many your other characters have, in their bags
and in their bank as of their last visit, such as *Your other characters:
Brindle 40 (30 in bank), Tansy 5*. A character counts once you've logged in
on it with Materialist 1.14.0 or later. Untick *Show how many my other
characters have* in Options to leave this out.

The marks are about skill-ups and quests, not whether you still want to craft
an item for its own sake. That call is still yours.

## Crafting chains

Materialist follows ingredients that you turn into something else first. Bolt
of Mageweave gives no skill-up to make, but Tuxedo Pants, which uses the
bolts, does. So Mageweave Cloth shows as Needed, for *Tailoring: Bolt of
Mageweave, for Tuxedo Pants*, rather than Sell. If you'd still have to learn
the recipe that makes the in-between item, its ingredients are Kept rather
than Needed. This works through several steps.

Things you change into something else by using them are followed too. Three
lesser essences make a greater one, and a greater one splits back into three,
so if a recipe needs either, both are Needed (or Kept). The same goes for
Deeprock Salt and what a Salt Shaker makes of it.

It needs to know what each recipe makes, which Materialist records when it
scans, so after updating from an older version open each profession once.

This works across professions too, as long as the same character has both:
ore you smelt into bars counts for the Blacksmithing or Engineering recipes
that use the bars. It doesn't cross characters yet: if an alt's
Blacksmithing needs Copper Bars, the ore on your miner isn't marked Mail.

## Skill-ups you can make now

Under your professions, the **Professions** tab lists every recipe you know
that still gives skill-ups, in the game's orange, yellow and green. The ones
you can make come first, with how many:

- It counts what's in your bags, and in your bank as of your last visit
  (unless you've unticked *Include my bank in the list*).
- It counts what you'd make on the way. With 10 Linen Cloth, 3 Bolts of Linen
  Cloth and enough thread, a belt that takes one bolt says *make 8*, and its
  tooltip says to make 5 bolts first. Essences you can combine or split count
  the same way.
- Recipes with a cooldown, such as Mooncloth and the transmutes, never say
  more than one.
- For the rest, the row says what you're short of, such as *needs Rugged
  Leather*.

Hover a recipe for everything it takes, how many you have and where, and the
skill where it goes grey. When you're at the top of your rank, such as 150 of
150, nothing you make gives a skill-up, so its recipes are left out until
you've trained the next rank.

## Quest items

Item tooltips name the quests an item is for, with each quest's number and
where you are with it:

- in your log, with how many you have, or ready to hand in
- not started: who gives it, where, and from what level
- repeatable, finished, or only for the other side or another class
- finished, and the item came from it (some of those are tools you still use)

For cloth, ore, potions and other things lots of quests ask for, only the
quests in your log are listed. Untick *Show which quests an item is for* in
Options to leave the lines out.

Ordinary things that a quest in your log asks for, such as 12 Light Leather or
a stack of Copper Ore, are marked **Needed** with a book icon until you've
handed the quest in. Until then they get no Sell button and aren't mailed to
your other characters.

What the game itself calls a quest item gets one of two marks:

- **Done** (red X): you've finished every quest the item is known to be for.
- **Quest?** (yellow ?): it isn't for any quest you have now. It may be left
  from a quest you dropped, or be for one you haven't started. The tooltip
  says which; check before you delete one.

Quest items for a quest in your log or a repeatable one, and items that start
a quest you haven't done yet, get no mark. Switch quest marks off in Options
if you don't want them.

### Deleting what's left over

Rows marked **Done** in the list have a *Delete* button. The first click asks
"Sure?" and the second deletes; moving the mouse away or waiting a few seconds
takes the question back. It deletes one stack at a time (the game allows no
more for each click), from your bags only, and it can't be undone.

Some things stay useful long after their quest, so these never get the button:

- keys, and anything else that opens a door, chest or cage
- anything with a use, such as the Scepter of Celebras
- anything you can equip
- anything a quest gave you, and anything for a quest that comes back each year

Hover the row to see why it has no button. To delete one of these anyway, drag
it out of your bags as usual. *Always Keep*, in the right-click menu, takes the
button off any other item.

### Where the quest list comes from

An addon can't go online, so Materialist ships with a list of about 4,000 items
and the quests they belong to. `tools/quests.py` pulls it from the internet
again for each release: the WoW Forever client's own tables (from
[wago.tools](https://wago.tools)),
[AllTheThings](https://github.com/ATTWoWAddon/AllTheThings) and
[pfQuest](https://github.com/shagu/pfQuest). Their licences are in
`LICENSE-DATA.txt`.

It also learns as you play. When a quest in your log, or an NPC you hand
things in to, asks for an item the list doesn't have, Materialist remembers it
for all your characters, and forgets it again once an update adds it to the
list. No other addon is needed for any of this.

## Keep horizon

The game doesn't tell addons what skill a recipe is learned at, only the
skill where it goes grey. By default Materialist only keeps materials for
untrained recipes that go grey within **100 points** of your current skill.
That's roughly "recipes you'll reach in your next training rank or so", and
it keeps the list from filling up with materials for recipes 150 points
away. Change it in Options (0 = no limit) or with `/materialist horizon 150`.

## Your other characters

Each character saves what it needs and keeps. When you log in on another,
an item this character doesn't need but another one does shows as **Mail**,
with a letter icon, and the tooltip names who wants it. The Options view
lists your other characters with a tick box each, so you can leave one out.
Characters of the other faction are ignored, and so are ones you can't mail
from here: on another realm or, on WoW Forever, playing under other rules.

Each character's needs are as of the last time you played it, so log in on
an alt now and then to keep its list current.

Characters are saved under their full WoW Forever name, first name and
surname, since that's what the mailbox needs.

## Mailing to your alts

At a mailbox, the Materialist window opens with a **Mail** button for each
character you have items for, such as *Mail Brindle (5)*. The button shows
the first name (the full name if two of yours share a first name); hover it
to see the full name and what it will attach. Click it, and Materialist fills
in the full name and attaches those items, up to the 12 a mail can hold.
**You press Send.** If there's more than 12, send that mail and click again.
When there isn't room for a button for everyone, the last one says how many
are left, such as *2 more*, and lists them.

- **Items marked Mail** go to the character that wants them, preferring one
  that needs an item over one that only keeps it.
- **A bank alt** (optional, in Options under *Your bank and other
  characters*): click the button and pick it from your characters, and it
  receives your Keep items. The list has every character of yours you can
  mail that has logged in with Materialist 1.14.0 or later, so log in on
  your bank alt once. *Type a name...* takes one it hasn't seen yet: type the
  full name, first name and surname. You can also send it Sell and Unused
  items. It doesn't need any professions.
- **Unbound gear** (optional, in the same part of Options): pick a character
  the same way, such as your enchanter, and it receives your weapons and armour that are
  green or better and not soulbound, the Bind on Equip gear you'd disenchant.
  The gear gets its own button, such as *BoE to Brindle (4)*, apart from the
  Mail button, even when it goes to your bank alt. Hover it to see what it
  will attach, and click an attachment to take it back off before you press
  Send.
- **Never sent:** soulbound and locked items, and items you've hidden.
- **Combat:** it won't fill a mail during combat.
- **Your mail is safe:** it won't add items to a mail you've already started
  for someone else.
- **Turned down?** The game won't attach some things, such as an item that's
  soulbound to you. It says how many that was.
- **If the mail window closes mid-fill**, it stops straight away. With the
  window closed, "using" an item would use it for real rather than attach
  it, so it checks before every item.

Why not send automatically too? WoW Forever lets addons fill in a mail, but
other addons here don't send mail themselves either. And opening profession
windows turned out to be blocked for addons, so sending is left to your
click.

## At the bank

At the bank, the Materialist window opens with two buttons:

- **Put in bank**: pick a mark from its menu, such as *Keep (6 stacks)*,
  and every stack of it in your bags goes into the bank.
- **Take from bank**: the same the other way, such as *Sell (4 stacks)* to
  take everything you can sell out to your bags before heading to the
  auction house.

Each menu lists only the marks that have something to move, plus
*Everything the list shows*, which goes by the window's current filters and
search. So to move just your essences, search "essence" and pick that.

- Each stack moves the way a right-click at the bank moves it, one stack at
  a time, so it works with any bag addon.
- **Never moved:** items you've hidden from the list, and locked items.
- **Full:** if the bank (or your bags) runs out of room, it stops and says
  how many stacks it moved.
- **If the bank closes mid-move**, or combat starts, it stops straight away.
  With the bank closed, "using" an item would use it for real, so it
  checks before every stack. It also won't start with a vendor, mailbox or
  trade window open.

## At a vendor

With a vendor's window open, each Sell, Vendor and Unused row in the list
gets a **Sell** button on the right. One click sells every stack of that
item in your bags; hover it first to see how many and for how much. Click
more rows while it's selling and they join the queue.

**Sell all**, in the bar at the bottom, does the same for every row with a
Sell button. It follows the list's filters and search, so untick *Unused*
(say) to keep those. Over 12 stacks it asks first, since the vendor's
Buyback tab only keeps your last 12.

- Each stack sells the way a right-click at the vendor sells it, one at a
  time, so it works with any bag addon.
- **Only your bags:** stacks in the bank stay there. Hidden items get no
  button.
- **If the vendor closes mid-sale**, it stops straight away. With the vendor
  gone, "using" an item would use it for real (eat it, equip it), so it
  checks before every stack.
- **Worth more on the auction house?** An item whose AH price, after the
  AH's 5% cut, beats what the vendor pays gets no Sell button: a grey **AH**
  sits there instead (hover it for both prices), and Sell all leaves it.
  Untick *Don't sell what the auction house pays more for* in Options to sell those
  anyway. An item with no AH price yet can still be sold, so check AH prices
  first (see *Vendor or auction house*).
- **Changed your mind?** Buy it back from the vendor's Buyback tab.
- The window doesn't open by itself at a vendor unless you tick *A vendor*
  in Options; `/mats` opens it.

## Opening containers

Tick *Open clams and other containers when they reach my bags* in Options
(under *Containers*), or type `/mats openon`, and anything that says
*<Right Click to Open>* opens by itself: Big-mouth Clams and other clams,
pouches, satchels, and a lockbox once it's been picked. It's off by
default.

- **One at a time**, and only while you're free: never in combat, while
  casting (using an item would cancel the cast), aiming a spell or looting.
- **Not at a vendor, mailbox, bank, auction house or trade window**, where
  using an item would sell it or hand it over. It carries on once you've
  left.
- **Bags full?** If what's inside doesn't fit, the container keeps it and
  you're told once. It's opened again when you have more room.
- **Left shut:** gift-wrapped items, locked lockboxes, anything a quest in
  your log wants handed in unopened, and anything that doesn't open when tried
  twice (until you log in again).
- **EllesmereUI** has the same option, *Auto Open Containers*. While that's
  on, EllesmereUI does the opening and Materialist leaves it alone.
- **Nothing opening?** `/mats opencheck` says whether it's on, what it's
  waiting for, and what in your bags it would open.

## Vendor or auction house

At the auction house the window has a **Check AH prices** button. It
searches the auction house for each item in your bags you could sell, about
one a second, and notes the price. Searches you make there yourself are
noted too.

- **Skipped:** items you're keeping (Needed, Keep, Mail, quest items),
  soulbound and hidden items, and anything checked in the last 10 minutes.
- Click the button again to stop. Leaving the auction house stops it too.
- `/mats ahcheck` does the same as the button.
- It searches one item at a time and waits for the game to say it's ready
  before each one, since the server disconnects clients that search too
  fast. It never uses the auction house's full scan, which is allowed once
  every 15 minutes per account and which other addons may be using.

An item is marked **Vendor** when a vendor pays more for it than the
auction house would after its 5% cut. The auction house price is that of the
third cheapest item listed, so one item listed far too cheap doesn't set it.
If none are listed, there's no price and no mark. Gear is priced per item
level, as the auction house lists it.

The tooltip gives both prices, where the price came from and how old it is,
for example: *Vendor 25c. AH 22c, 20c after its 5% cut (Materialist, 2 h
ago)*.

**Other addons' prices.** With AuctionMaster or Auctionator installed,
Materialist can use their prices too. *Auction prices from* in Options picks:

- **Newest available** (default): whichever price is most recent. A price
  whose age isn't known is only used when there's no other.
- **Materialist's own check** only.
- **AuctionMaster** or **Auctionator** only.

Prices from the check are kept per realm and faction (on WoW Forever, per set
of rules and faction), in Materialist's saved variables, and dropped after 30
days.

## The window

The window has three tabs: **Items**, **Professions** and **Options**.

**Professions** lists your crafting professions with their skill, whether
each is scanned, and a Scan or Open button. While one still needs a scan,
the tab shows how many, such as *Professions (1)*. Below them are the recipes
that still give skill-ups (see *Skill-ups you can make now*).

**Items** lists every material in your bags (and bank) that Materialist has marked,
and anything marked Vendor, with stacks added together. Vendor and Sell
items come first.

- **Drag or click** a row to pick the item up, then drop it on the auction
  house sell slot, a mailbox, a vendor, or anywhere else. Clicking again
  while holding it puts it back.
- **Shift-click** a row to link the item in chat, or **Ctrl-click** it to try
  it on.
- **Right-click** a row to decide for yourself: *Always Sell*, *Always
  Keep* or *Hide it from this list*. Items you've set show a `*`, and *Let
  Materialist decide again* undoes it.
- Filter the list with the tick boxes (Quest covers both Done and
  Quest?, and Sell covers Vendor), or search by name. Each checkbox says
  how many items it has. Tick *Hidden* to see the items you've hidden,
  dimmed, and right-click one to bring it back.
- **Bank:** items in your bank are shown as "+30 in bank" next to the name.
  Materialist remembers your bank from your last visit, so it's listed even
  when you're elsewhere (the count line says when it was last seen). While
  the bank is open you can pick bank items up from the list too.
- *Vendor value* at the bottom adds up what a vendor would pay for your
  Sell, Vendor and Unused items.
- At the auction house, **Check AH prices** looks up what you could sell
  (see *Vendor or auction house*).

The window can be moved by its title bar and made taller or wider by
dragging its bottom-right corner; Options has a size setting too. To open
it with a key, set one under Key Bindings > AddOns > Materialist (one opens
the window, one opens Options).

**Options** is split into cards, in this order:

- **Window**: where it opens by itself (the auction house, the mailbox and
  the bank are on by default, a vendor is off), and whether it waits until
  there's something to do there (off by default: something to sell at the
  auction house or a vendor, something to mail at the mailbox, Keep
  materials to put away or something to take out at the bank). Then whether
  walking away closes it even if you opened it yourself. Its **size** (80% to 140%), a
  *Reset position and size* button, and its **skin** (see *Skins*).
- **Bags and tooltips**: icons on items in your bags (a coin for Sell, a
  pocket watch for Keep, a letter for Mail, the profession's icon or a
  book for Needed), quest item marks (red X / yellow ?), coloured borders instead of
  icons, a line in item tooltips, which quests an item is for, and how many
  your other characters have.
- **What to keep**: whether recipes you haven't learned count, and how far
  ahead to plan for them (see *Keep horizon*); Season of Discovery recipes
  (off by default; see Known limits); ignoring potions, gear and other
  non-materials (on by default; raw fish and meat still count for
  Cooking); pointing out trade goods none of your professions use; and
  ignoring a profession once its skill reaches 300 (a tier cap like 75/75
  doesn't count, so that profession just shows "train next rank").
  **Items you've set yourself** lists every item you've marked Always Sell,
  Always Keep or hidden, each with a *Remove* button, plus *Clear all*,
  which asks first.
- **Your bank and other characters**: include your bank in the list; count
  your other characters' professions, with a tick for each character; your
  bank alt, picked from your characters, and what to send it; and who gets
  your unbound gear.
- **Selling**: the vendor bag icon on or off, whether items the auction
  house pays more for can be sold at a vendor (not by default), and where
  auction prices come from.
- **Opening containers**: open clams and other containers as they reach
  your bags (off by default; see *Opening containers*).
- **Recipes you haven't learned**: one line per profession, folded away.
  Click one for a tick box per kind of recipe. Untick one, such as Camping
  if you'll never make those, and Materialist stops keeping materials for
  it.

Hover any setting for more about it.

## Skins

Pick the window's look in Options under *Window*, or with
`/mats skin`:

- **Modern**: Materialist's own flat, dark look, with thin borders and a
  green accent. No other addon needed.
- **WoW Forever**: the game's own window, buttons and boxes.
- **Classic**: the vanilla dialog box, a dark background in a stone border
  with the title on a banner, and each list in a bordered box. It's all art
  that ships with the game.
- **EllesmereUI**: if you have EllesmereUI, it paints the window in your
  theme and accent colour, through its skinning API. You can also switch it
  off on EllesmereUI's side, under Blizzard Skins+ > Window Skins >
  Third-Party Addons. The skin comes from EllesmereUI's **Blizzard Skins+**
  module: with that module disabled, you get Modern in EllesmereUI's accent
  colour and font instead (*EllesmereUI colours* in the menu).
- **ElvUI**: if you have ElvUI, its Skins module styles the window the way
  it styles the game's own.
- **Automatic** (the default): whichever matches your UI. With EllesmereUI,
  its Classic WoW UI gets Classic, its Blizzard or WoW Forever style gets
  WoW Forever, and its own style gets EllesmereUI. With ElvUI, it's ElvUI.
  With neither, it's WoW Forever.

The menu only lists EllesmereUI and ElvUI when they're installed.

A new skin goes on after a `/reload`; Options shows a *Reload to apply*
button until then.

## Bag marking

Items get a small round icon in the top-right corner of their bag slot: a **gold
coin** for Sell and Unused, a **vendor bag** for Vendor, a **pocket watch**
for Keep, a **letter** for Mail, and the **icon of the profession that needs
it** for Needed (so Bolt of Silk shows Tailoring's icon, Soul Dust shows
Enchanting's), or a **book** when a quest in your log asks for it. The same
icons appear in the window and in tooltips. Untick
*Use the profession's icon for items I still need* in Options to leave Needed
items unmarked.

Icons rather than colours, because item quality already owns slot border
colours (grey junk, white, green, blue, purple, orange) and gold is used for
quest items and new-item glows. The top-right corner is free on materials:
bag addons only put equipment-set icons there, and those are gear-only.

AuctionMaster (12.1 and later) marks bag items too, with what to do with them
(auction, vendor, disenchant), in the same corner. Materialist's icons match
its look and size, so the two read as one set. With both on, Materialist's
icon sits just left of AuctionMaster's. Where both say an item can go (Sell,
Unused, the item of a finished quest, or Vendor where AuctionMaster also says
vendor), only AuctionMaster's shows, as it also says where to sell it. With
either addon alone, its icon takes the corner.

If you'd rather have borders, tick *Use coloured borders* in Options (or
`/materialist borders`). They default to pink (Sell) and teal (Keep and
Mail), which no item quality uses. Needed items get no border.

Marking works with **any bag addon** whose slots are built from the game's
own item buttons, which is nearly all of them (they need that to let you
click an item to use or equip it). Materialist finds those buttons itself and
repaints its mark whenever the bag addon sets a slot's icon, so it needs no
code for any particular bag addon. That includes the bank, while it's open.

A mark only appears when the icon a slot shows matches the item really in
that bag slot. Bag addons that show another character's bags or an offline
bank reuse the same slot numbers for different items; those views get no
marks rather than wrong ones.

`/materialist status` shows how many bag slots it has found. If that's 0 with
your bags open, the tooltips and the window still work, since neither
depends on the bag addon.

## Slash commands

- `/materialist` or `/mats`: open or close the window
- `/materialist options`: open the Options view
- `/materialist reset`: put the window back in the middle of the screen, at
  its first size
- `/materialist horizon <points>`: the keep horizon (0 = no limit)
- `/materialist on` / `off`: bag marks
- `/materialist icons` / `borders`: corner icons (default) or coloured borders
- `/materialist tooltipon` / `tooltipoff`: the line in item tooltips
- `/materialist vendoron` / `vendoroff`: Vendor marks
- `/materialist ahcheck`: check AH prices, or stop (at the auction house)
- `/materialist openon` / `openoff`: open clams and other containers by
  themselves
- `/materialist opencheck`: whether containers are opening, what it's
  waiting for, and what in your bags it would open
- `/materialist skin auto|modern|forever|classic|ellesmere|elvui`: the
  window's skin
- `/materialist untrainedon` / `untrainedoff`: count untrained recipes
- `/materialist sodon` / `sodoff`: count untrained Season of Discovery recipes
- `/materialist maxon` / `maxoff`: ignore maxed professions
- `/materialist color <r> <g> <b> [a]`: Sell border colour, border style only (each 0–1)
- `/materialist keepcolor <r> <g> <b> [a]`: Keep and Mail border colour
- `/materialist refresh`: recompute everything and repaint
- `/materialist status`: what's scanned, bag slots found, and how many items
  have each mark
- `/materialist debug [recipe name]`: API availability, plus every field the
  game reports for a recipe in the open profession: the first untrained one,
  or up to three whose names contain the text you give

## Known limits

- The game reports every untrained recipe as able to give skill-ups, so
  Materialist goes by the skill each recipe goes grey at instead, which the
  game does report. A recipe you've already outlevelled no longer keeps its
  materials, learned recipes go grey as your skill rises without waiting
  for a rescan, and the keep horizon leaves out recipes that are still far
  off. Because the game gives the grey level rather than the level a recipe
  is learned at, the horizon is approximate.
- The game doesn't say where a recipe comes from (trainer, pattern, drop),
  so a Keep can be for a seasonal or rare pattern. Hover the item to see
  which recipes are behind it, and untick their category if you don't want
  them counted.
- The recipe list the game gives addons includes recipes it files under its
  own **SEASON OF DISCOVERY** category (Gnomeregan filament patterns, Void,
  Nightmare, Qiraji and Naxx rune ones). A WoW Forever recipe database that
  covers Forever's own new recipes leaves almost all of these out, so they
  most likely can't be learned here. Untrained ones are left out unless you
  tick *Also keep materials for Season of Discovery recipes*; learned ones
  always count.
- Beyond the original Classic recipes, WoW Forever adds many of its own
  (Camping, First Aid healing potions, new gear), and some of those take
  potions as ingredients. With *Ignore potions, gear and other
  non-materials* on (the default), potions get no mark even when a recipe
  uses them, unless a quest in your log asks for one.
- WoW Forever only lets a profession window be opened by your own click, one
  per click, so there's no "scan everything at once" button. The Scan/Open
  buttons cast the profession's spell for you (Smelting for Mining), the
  same as clicking it in your spellbook, and they don't work during combat.
- Gear with a random suffix, such as "of the Bear", shares one auction house
  price across its suffixes, so check valuable ones yourself.
- The auction house cut is taken as 5%. The deposit isn't counted, since
  you get it back when an item sells.
- If something looks wrong, run `/materialist status` and `/materialist debug`
  with a profession window open. Their output shows what the game reported
  to Materialist, which is the quickest way to find out why.

## Licence

MIT. See `LICENSE.txt`.
