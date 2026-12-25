Materialist sorts the crafting materials in your bags and bank by what they're still useful for. It reads your professions' recipes and marks each material as needed, worth keeping, worth mailing to another of your characters, or safe to sell. It lists the recipes that still give skill-ups with how many you could make right now, and points out any item a vendor pays more for than the auction house.

Made for WoW Forever.

### Getting started

Type `/mats` (or `/materialist`), or click Materialist in the minimap's addon menu. The first time, it opens on the Professions tab, which lists your crafting professions. Click Scan next to each one. This opens the profession so Materialist can read its recipes, learned and unlearned. Opening a profession from your spellbook does the same, and it reads the profession again each time you open it.

Profession data is kept per character, so do this once on each character.

### What the marks mean

- **Needed**: a recipe you know can still give a skill-up from it, or a quest in your log asks for it. Tools your professions need in your bags, such as enchanting rods, a mining pick or a skinning knife, also count.
- **Keep**: nothing you know needs it now, but a recipe you haven't trained yet does, and you're within about 100 skill points of it.
- **Mail**: this character doesn't need it, but another of your characters does. Only characters you can mail count: same faction, and the same or a connected realm (on WoW Forever, the same rules).
- **Sell**: your recipes use it, but none of them can give a skill-up any more.
- **Vendor**: it sells for more at a vendor than on the auction house. Any item you could sell can get this, not only materials. See Vendor or auction house below.
- **Unused**: a trade good none of your professions use. This only appears once all your crafting professions have been scanned.
- **Done**: a quest item, and you've finished every quest it's known to be for. Its row has a Delete button, which asks before it deletes. Keys, things with a use, things you can equip and things a quest gave you never get one.
- **Quest?**: a quest item that isn't for any quest you have now. It may be left from a quest you dropped, or be for one you haven't started. Its tooltip says which, so check before deleting.

The tooltip on any item says what to do with it and why: the recipe that needs it and the skill where that recipe goes grey, the quest that asks for it, or which of your characters wants it. It also says how many your other characters have, in their bags and their bank.

It names the quests an item is for too, with each quest's number, and says whether it's in your log, ready to hand in, repeatable, finished or not started, and who gives it. The list of about 4,000 quest items comes with the addon, and Materialist adds to it as you play. It's made from the game's own data, AllTheThings and pfQuest.

The marks are about skill-ups and quests, not about whether you still want to craft an item for its own sake.

### Skill-ups you can make now

Under your professions, the Professions tab lists every recipe you know that still gives skill-ups, coloured orange, yellow or green as in the game. The ones you can make come first, with how many. It counts your bags and your bank, bolts you'd make from cloth on the way, and essences you'd combine or split. For the rest it says what you're short of. Hover a recipe for everything it takes, how many you have and where, and the skill where it goes grey.

### Crafting chains

Materials you turn into something else first are followed through. Making Bolt of Mageweave gives no skill-up, but Tuxedo Pants uses the bolts and does, so Mageweave Cloth shows as Needed rather than Sell. This works through several steps, and across professions on the same character, such as ore you smelt into bars for Blacksmithing. Lesser and greater essences count for each other too, as three lesser ones make a greater one and back.

### Bag marks

Each item gets a small round icon in the top-right corner of its bag slot: a gold coin for Sell and Unused, a small vendor bag for Vendor, a pocket watch for Keep, a letter for Mail, and the profession's icon for Needed, or a book when a quest asks for it. Coloured borders are available instead in Options.

AuctionMaster (12.1 and later) marks bag items in the same corner and the same style. With both on, Materialist's icon sits beside AuctionMaster's, and where both say an item can go, only AuctionMaster's shows.

Marks work with most bag addons, since nearly all of them build their slots from the game's own item buttons. Views of another character's bags or an offline bank get no marks rather than wrong ones. The tooltip and the window don't depend on the bag addon at all.

### The window

The Items view lists every material Materialist has marked, and anything marked Vendor, from your bags and bank, with stacks added together.

- Drag or click a row to pick the item up, then drop it on the auction house, a mailbox or a vendor.
- Shift-click a row to link it in chat, or ctrl-click it to try it on.
- Right-click a row to set it to Always Sell or Always Keep, or to hide it from the list.
- Filter by mark, or search by name. Each filter shows its count, and Vendor items show with Sell.
- Items in your bank show as "+30 in bank" next to the name. The bank is remembered from your last visit, so this still shows when you're elsewhere.
- The footer shows what your Sell, Vendor and Unused items would fetch at a vendor.

The window opens by itself at the auction house, mailbox and bank, and closes when you leave unless you opened it yourself. Each place can be turned off in Options, and the vendor can be turned on. Tick Only when there's something to do there, and it waits until you have something to sell, something to mail, or materials to put away or take out. Tick Close it when I leave, and it closes when you walk away even if you opened it yourself.

### Skins

Pick the window's look in Options or with `/mats skin`. Materialist draws three of its own: Modern (flat and dark, with a green accent), WoW Forever (the game's own) and Classic (the vanilla dialog box with its banner). If you use EllesmereUI or ElvUI, the window can wear its skin instead, in your theme. (EllesmereUI's skin needs its Blizzard Skins+ module; without it you get Modern in EllesmereUI's colours and font.) Automatic, the default, matches your UI: EllesmereUI's look, or ElvUI's, or WoW Forever without either. A new skin goes on after a reload.

### At the mailbox

The window shows a Mail button for each of your characters that has items to send. Clicking it fills in the name and attaches the items, up to 12 per mail. You press Send yourself. If there are more than 12, send that mail and click again.

You can also pick a bank alt in Options, from a list of your characters. It receives your Keep items, and Sell and Unused items too if you want. It doesn't need any professions.

You can also pick a character to receive your unbound gear: weapons and armour, green or better, that aren't soulbound. That suits an enchanter who disenchants your Bind on Equip finds. The gear gets its own BoE button, apart from the Mail button, even when it goes to your bank alt. Hover it to see what it will attach, and click an attachment to take it back off before pressing Send.

Soulbound, locked and hidden items are never attached. It won't add items to a mail you've already started for someone else, and it stops if the mailbox closes.

### At the bank

Put in bank and Take from bank each open a menu of groups with a stack count, for example Keep (6 stacks). Pick one and every stack of it moves across. The last entry, Everything the list shows, follows the window's current filters and search.

Stacks move one at a time, the same as right-clicking them. Hidden and locked items stay where they are. It stops if the bank or your bags fill up, if the bank closes or if combat starts, and it won't start while a vendor, mailbox or trade window is open.

### At a vendor

With a vendor's window open, each Sell, Vendor and Unused row in the list gets a Sell button. One click sells every stack of that item in your bags, one stack at a time; hover it to see how many and for how much. Sell all, at the bottom, does it for every row with a Sell button, following the list's filters and search, and asks first if that's more than the 12 stacks the Buyback tab keeps. Bank stacks stay where they are. Items the auction house pays more for, after its cut, get no Sell button (a grey AH instead, with both prices on hover) unless you untick that in Options. It stops if the vendor closes, and the vendor's Buyback tab has your recent sales. To have the window open by itself at a vendor, tick A vendor in Options.

### Opening containers

Tick Open clams and other containers in Options, or type `/mats openon`, and anything that says <Right Click to Open> opens by itself as it reaches your bags: clams, pouches, satchels, a lockbox once it's picked. It opens one at a time, and waits while you're in combat, casting, looting, or at a vendor, mailbox, bank, auction house or trade window, where using an item would sell it or hand it over. If your bags are too full for what's inside, it tells you and tries again when there's room. Gift-wrapped items stay shut, and so does anything a quest in your log wants handed in unopened. It's off by default, and if EllesmereUI's Auto Open Containers is on, Materialist leaves the opening to that.

### Vendor or auction house

At the auction house the window has a Check AH prices button. It searches the auction house for each item in your bags you could sell, about one a second, and notes the price. Searches you make there yourself are noted too. Items you're keeping, soulbound items and ones checked in the last 10 minutes are skipped. Click the button again to stop. `/mats ahcheck` does the same.

An item is marked Vendor when a vendor pays more for it than the auction house would after its 5% cut. The auction house price is that of the third cheapest item listed, so one item listed far too cheap doesn't set it. The tooltip shows both prices, where the price came from and how old it is. Needed, Keep and Mail items are never marked Vendor.

If you have AuctionMaster or Auctionator, Materialist can use their prices too. Auction prices from, in Options, picks Newest available (the default, whichever price is most recent), Materialist's own check, AuctionMaster or Auctionator.

Prices are kept per realm and faction (on WoW Forever, per set of rules and faction), and dropped after 30 days.

### Options

Options is split into cards:

- **Window**: where it opens by itself, whether it waits until there's something to do there, whether walking away closes it, its size and its skin.
- **Bags and tooltips**: bag icons on or off, quest item marks, icons or borders, the line in item tooltips, which quests an item is for, and your other characters' counts.
- **What to keep**: recipes you haven't learned and how far ahead to plan for them, Season of Discovery recipes, potions and other non-materials, unused trade goods, maxed professions, and the items you've set yourself, listed by name with a Remove button for each.
- **Your bank and other characters**: the bank, which characters count, your bank alt and what to send it, and who gets your unbound gear.
- **Selling**: the vendor bag icon, whether items the auction house pays more for can be sold at a vendor, and where auction prices come from.
- **Opening containers**: open clams and other containers as they reach your bags.
- **Recipes you haven't learned**, folded into one line per profession.

The window can be dragged taller or wider from its bottom-right corner, and has a key binding under Key Bindings > AddOns.

### Slash commands

- `/mats` or `/materialist`: open or close the window
- `/mats options`: open Options
- `/mats reset`: put the window back in the middle of the screen, at its first size
- `/mats horizon <points>`: how far ahead Keep looks (0 for no limit)
- `/mats on` or `/mats off`: bag marks
- `/mats icons` or `/mats borders`: the style of bag mark
- `/mats vendoron` or `/mats vendoroff`: Vendor marks
- `/mats ahcheck`: check AH prices, or stop (at the auction house)
- `/mats openon` or `/mats openoff`: open containers by themselves
- `/mats opencheck`: what it's waiting for, and what it would open
- `/mats skin auto|modern|forever|classic|ellesmere|elvui`: the window's skin
- `/mats status`: what's been scanned, and how many bag slots were found
- `/mats debug [recipe name]`: what the game reports for recipes in the open profession
- `/mats help`: the full list

### Known limits

- The game tells addons the skill where a recipe goes grey, not the skill it's learned at, so the 100-point Keep range is approximate.
- The game doesn't say where a recipe comes from, so a Keep can be for a rare or seasonal pattern. The tooltip shows which recipes are behind it, and you can leave their category out in Options.
- Some recipes are listed under a Season of Discovery category. Most of them can't be learned in Forever, so untrained ones are left out unless you turn them on.
- Profession windows can only be opened by your own click, one at a time, so there's no button to scan everything at once. Scan doesn't work during combat.
- Gear with a random suffix, such as "of the Bear", shares one auction house price across its suffixes, so check valuable ones yourself.
- The auction house cut is taken as 5%. The deposit isn't counted, since you get it back when an item sells.
- Crafting chains don't cross characters yet. Ore on your miner isn't marked Mail because an alt's Blacksmithing needs the bars.
