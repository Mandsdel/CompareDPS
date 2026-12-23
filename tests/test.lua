local frame = {}
function frame:RegisterEvent() end
function frame:SetScript(_, handler) self.handler = handler end
function CreateFrame() return frame end

GameTooltip = { lines = {} }
ItemRefTooltip = { lines = {} }
ShoppingTooltip1 = { lines = {} }
ShoppingTooltip2 = { lines = {} }
ItemRefShoppingTooltip1 = { lines = {} }
ItemRefShoppingTooltip2 = { lines = {} }
local playerClass = "WARLOCK"
function UnitClass() return "Warlock", playerClass end
function UnitIsUnit(unit, other) return unit == other or unit == "self-alias" end
ITEM_CLASSES_ALLOWED = "Classes: %s"
ITEM_RACES_ALLOWED = "Races: %s"
function UnitRace() return "Human", "Human" end
function GameTooltip:AddLine(text, r, g, b)
    self.lines[#self.lines + 1] = text
    self.colors = self.colors or {}
    self.colors[#self.lines] = { r, g, b }
end
function GameTooltip:GetProcessingTooltipInfo() return self.info end
ItemRefTooltip.GetProcessingTooltipInfo = GameTooltip.GetProcessingTooltipInfo
ShoppingTooltip1.AddLine = GameTooltip.AddLine
ShoppingTooltip2.AddLine = GameTooltip.AddLine
ItemRefTooltip.AddLine = GameTooltip.AddLine
ItemRefShoppingTooltip1.AddLine = GameTooltip.AddLine
ItemRefShoppingTooltip2.AddLine = GameTooltip.AddLine
SlashCmdList = {}
Enum = { TooltipDataType = { Item = 1, Spell = 2 }, TooltipDataLineType = { NestedBlock = 19 } }
TooltipDataProcessor = { AllTypes = "ALL" }
function TooltipDataProcessor.AddTooltipPostCall(tooltipType, callback)
    assert(tooltipType == TooltipDataProcessor.AllTypes)
    TooltipDataProcessor.callback = function(tooltip, data)
        if data.type == nil then data.type = Enum.TooltipDataType.Item end
        callback(tooltip, data)
    end
end

local items = {
    ["item:1"] = { loc = "INVTYPE_FINGER", int = 20, spell = 10 },
    ["item:2"] = { loc = "INVTYPE_FINGER", int = 10, spell = 5 },
    ["item:3"] = { loc = "INVTYPE_2HWEAPON", int = 30, spell = 20 },
    ["item:4"] = { loc = "INVTYPE_WEAPONMAINHAND", int = 5, spell = 5 },
    ["item:5"] = { loc = "INVTYPE_HOLDABLE", int = 10, spell = 5 },
    ["item:6"] = { loc = "INVTYPE_FINGER", int = 0, spell = 0, mp5 = 10 },
    ["item:7"] = { loc = "INVTYPE_FINGER", int = 0, spell = 0, rating = 5 },
    ["item:8"] = { loc = "INVTYPE_FINGER", int = 0, spell = 0, rating = 5, hit = 1 },
    ["item:9"] = { loc = "INVTYPE_FINGER", int = 0, spell = 0, fire = 10 },
    ["item:10"] = { loc = "INVTYPE_CHEST", int = 10, spell = 5 },
    ["item:11"] = { loc = "INVTYPE_WAIST", int = 5, spell = 10 },
    ["item:12"] = { loc = "INVTYPE_HEAD", int = 0, spell = 0, str = 10, agi = 5, ap = 20, armor = 100 },
    ["item:13"] = { loc = "INVTYPE_HEAD", int = 4, spell = 0, heal = 20, mp5 = 3 },
    ["item:14"] = { loc = "INVTYPE_2HWEAPON", int = 0, spell = 0, dps = 10, speed = 3 },
    ["item:15"] = { loc = "INVTYPE_HEAD", int = 0, spell = 0, defenseRating = 5 },
    ["item:16"] = { loc = "INVTYPE_FINGER", int = 0, spell = 0, crit = 1 },
    ["item:17"] = { loc = "INVTYPE_WEAPON", int = 0, spell = 0, dps = 10, speed = 3 },
    ["item:18"] = { loc = "INVTYPE_HEAD", int = 0, spell = 0, splitHeal = true },
    ["item:19"] = { loc = "INVTYPE_CHEST", int = 10, spell = 0, classID = 4, subclass = 4 },
    ["item:20"] = { loc = "INVTYPE_CHEST", int = 10, spell = 0, classID = 4, subclass = 2 },
    ["item:21"] = { loc = "INVTYPE_RANGEDRIGHT", int = 0, spell = 0, classID = 2, subclass = 19 },
    ["item:22"] = { loc = "INVTYPE_2HWEAPON", int = 0, spell = 0, classID = 2, subclass = 5, dps = 10, speed = 3 },
    ["item:23"] = { loc = "INVTYPE_FINGER", int = 10, spell = 0, classes = "Mage, Priest" },
    ["item:24"] = { loc = "INVTYPE_FINGER", int = 10, spell = 0, classes = "Mage, Warlock", requirements = true },
    ["item:25"] = { loc = "INVTYPE_FINGER", int = 10, spell = 0, unavailable = true },
    ["item:26"] = { loc = "INVTYPE_FINGER", int = 10, spell = 0, races = "Orc, Troll" },
    ["item:27"] = { loc = "INVTYPE_WEAPONOFFHAND", int = 0, spell = 0, classID = 2, subclass = 7, dps = 10, speed = 3 },
    ["item:28"] = { loc = "INVTYPE_HOLDABLE", int = 0, spell = 0, classID = 4, subclass = 6 },
    ["item:29"] = { loc = "INVTYPE_CHEST", int = 10, spell = 0, classID = 4, subclass = 3 },
    ["item:30"] = { loc = "INVTYPE_HEAD", int = 0, spell = 0, defenseRating = 5, blockValue = 10, blockPercent = 2 },
    ["item:31"] = { loc = "INVTYPE_HEAD", int = 0, spell = 0, defenseText = 5, blockValueText = 10 },
    ["item:32"] = { loc = "INVTYPE_WEAPON", int = 0, spell = 0, classID = 2, subclass = 7, dps = 5, speed = 2 },
    ["item:33"] = { loc = "INVTYPE_HEAD", int = 0, spell = 0, blockText = 2 },
    ["item:34"] = { loc = "INVTYPE_HEAD", int = 0, spell = 0, spellPen = 4, spellPenAPI = 4 },
    ["item:35"] = { loc = "INVTYPE_HEAD", int = 0, spell = 0, spellPen = 4 },
    ["item:36"] = { loc = "INVTYPE_HEAD", int = 0, spell = 0, spellPenText = 4 },
    ["item:216"] = { loc = "INVTYPE_FINGER", int = 0, spell = 0,
        extraLines = { "Equip: Your spells pierce 10 Magical Resistance." } },
    ["item:217"] = { loc = "INVTYPE_FINGER", int = 0, spell = 0, spellPenAPI = 10,
        extraLines = { "Your spells pierce 10 Magical Resistance." } },
    ["item:218"] = { loc = "INVTYPE_FINGER", int = 0, spell = 0,
        extraLines = { "Equip: Your enemy's spells pierce 10 Magical Resistance." } },
    ["item:37"] = { loc = "INVTYPE_LEGS", int = 10, spell = 5 },
    ["item:38"] = { loc = "INVTYPE_LEGS", int = 5, spell = 5 },
    ["item:39"] = { loc = "INVTYPE_2HWEAPON", int = 0, spell = 36 },
    ["item:40"] = { loc = "INVTYPE_2HWEAPON", int = 0, spell = 32, spirit = 11, sleepResistance = true },
    ["item:41"] = { loc = "INVTYPE_FINGER", int = 0, spell = 0, increasedHit = 2 },
    ["item:42"] = { loc = "INVTYPE_HEAD", int = 0, spell = 0, defensiveEffects = true },
    ["item:43"] = { loc = "INVTYPE_HEAD", int = 0, spell = 0, combatBonuses = true },
    ["item:44"] = { loc = "", int = 0, spell = 0 },
    ["item:45"] = { loc = "INVTYPE_HEAD", int = 0, spell = 0, defenseBonuses = true },
    ["item:46"] = { loc = "INVTYPE_HEAD", int = 0, spell = 20 },
    ["item:47"] = { loc = "INVTYPE_HEAD", int = 0, spell = 0, splitHeal = true, apiStats = {
        ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = 10, ITEM_MOD_SPELL_HEALING_DONE_SHORT = 20,
    } },
    ["item:48"] = { loc = "INVTYPE_FINGER", int = 0, spell = 0, apiStats = {
        ITEM_MOD_HIT_RATING_SHORT = 10, ITEM_MOD_HIT_MELEE_RATING_SHORT = 10,
        ITEM_MOD_HIT_RANGED_RATING_SHORT = 10, ITEM_MOD_HIT_SPELL_RATING_SHORT = 10,
        ITEM_MOD_CRIT_RATING_SHORT = 14, ITEM_MOD_CRIT_MELEE_RATING_SHORT = 14,
        ITEM_MOD_CRIT_RANGED_RATING_SHORT = 14, ITEM_MOD_CRIT_SPELL_RATING_SHORT = 14,
    } },
    ["item:49"] = { loc = "INVTYPE_FINGER", int = 0, spell = 0, apiStats = {
        ITEM_MOD_HIT_MELEE_RATING_SHORT = 10, ITEM_MOD_CRIT_MELEE_RATING_SHORT = 14,
    }, extraLines = {
        "Equip: Improves your chance to hit with spells by 1%.",
        "Equip: Improves your chance to get a critical hit with spells by 1%.",
    } },
    ["item:50"] = { loc = "INVTYPE_FINGER", int = 0, spell = 0, extraLines = {
        "Equip: Improves your chance to hit with ranged attacks by 1%.",
        "Equip: Improves your chance to get a critical hit with ranged attacks by 1%.",
    } },
    ["item:51"] = { loc = "INVTYPE_FINGER", int = 0, spell = 0, extraLines = {
        "Equip: Improves your chance to hit with melee attacks by 1%.",
        "Equip: Improves your chance to get a critical hit with melee attacks by 1%.",
    } },
    ["item:52"] = { loc = "INVTYPE_HEAD", int = 0, spell = 20, apiStats = {
        ITEM_MOD_SPELL_POWER_SHORT = 20, ITEM_MOD_SPELL_HEALING_DONE_SHORT = 20,
    } },
    ["item:53"] = { loc = "INVTYPE_FINGER", int = 0, spell = 0, apiStats = {
        ITEM_MOD_HIT_MELEE_RATING_SHORT = 10, ITEM_MOD_HIT_RANGED_RATING_SHORT = 20,
        ITEM_MOD_HIT_SPELL_RATING_SHORT = 30,
        ITEM_MOD_CRIT_MELEE_RATING_SHORT = 14, ITEM_MOD_CRIT_RANGED_RATING_SHORT = 28,
        ITEM_MOD_CRIT_SPELL_RATING_SHORT = 42,
    } },
    ["item:100"] = { loc = "", int = 0, spell = 0, classID = 9 },
    ["item:101"] = { loc = "", int = 0, spell = 0, classID = 9 },
    ["item:102"] = { loc = "", int = 0, spell = 0, classID = 9 },
    ["item:103"] = { loc = "", int = 0, spell = 0, classID = 9 },
    ["item:104"] = { loc = "", int = 0, spell = 0, classID = 9 },
    ["item:105"] = { loc = "", int = 0, spell = 0 },
    ["item:106"] = { loc = "INVTYPE_RANGEDRIGHT", int = 0, spell = 5,
        classID = 2, subclass = 19, dps = 29, speed = 2 },
    ["item:107"] = { loc = "INVTYPE_RANGEDRIGHT", int = 0, spell = 0,
        classID = 2, subclass = 19, dps = 20, speed = 2 },
    ["item:108"] = { loc = "INVTYPE_THROWN", int = 0, spell = 0,
        classID = 2, subclass = 16, dps = 18, speed = 1.8 },
    ["item:109"] = { loc = "INVTYPE_RANGEDRIGHT", int = 0, spell = 0,
        classID = 2, subclass = 18, dps = 20, speed = 2 },
}
C_Item = {}
local equipped = { [5] = "item:10", [11] = "item:2", [12] = "item:1", [16] = "item:4", [17] = "item:5" }
function GetInventoryItemLink(_, slot) return equipped[slot] end
function GetMerchantItemLink(index) if index == 1 then return "item:100" end end
ItemLocation = {}
function ItemLocation:CreateFromEquipmentSlot(slot) return slot end
function C_Item.GetItemGUID(slot) return "guid:" .. slot end
function C_Item.GetItemInfoInstant(link)
    local item = items[link]
    if not item then return end
    local classID = item.classID or 4
    if item.unavailable then classID = nil end
    return 1, nil, nil, item.loc, nil, classID, item.subclass or 0
end
function C_Item.GetItemLinkByGUID(guid) if guid == "equipped-guid" then return "item:2" end end
function C_Item.GetItemInfo(link) if items[link] then return "Item " .. link end end
function C_Item.GetItemStats(link)
    local item = items[link]
    if not item then return nil end
    local stats = {
        ITEM_MOD_INTELLECT_SHORT = item.int,
        ITEM_MOD_SPIRIT_SHORT = item.spirit,
        ITEM_MOD_MANA_REGENERATION_SHORT = item.mp5,
        ITEM_MOD_HIT_SPELL_RATING_SHORT = item.rating,
        ITEM_MOD_STRENGTH_SHORT = item.str,
        ITEM_MOD_AGILITY_SHORT = item.agi,
        ITEM_MOD_ATTACK_POWER_SHORT = item.ap,
        ITEM_MOD_SPELL_HEALING_DONE_SHORT = item.heal,
        ITEM_MOD_DEFENSE_SKILL_RATING_SHORT = item.defenseRating,
        ITEM_MOD_BLOCK_VALUE_SHORT = item.blockValue,
        ITEM_MOD_SPELL_PENETRATION_SHORT = item.spellPenAPI,
    }
    for key, value in pairs(item.apiStats or {}) do stats[key] = value end
    return stats
end
C_TooltipInfo = {}
function C_TooltipInfo.GetHyperlink(link)
    if link == "spell:200" then
        return { lines = { { type = 19, tooltipType = 1, tooltipID = 10 } } }
    end
    if link == "spell:201" then
        return { lines = { { type = 19, tooltipType = 1, tooltipID = 19 } } }
    end
    if link == "spell:202" then
        return { lines = { { type = 19, tooltipType = 1, tooltipID = 106 } } }
    end
    if link == "item:100" then
        return { lines = { { type = 19, tooltipType = 1, tooltipID = 10 } } }
    end
    if link == "item:101" then
        return { lines = { { type = 19, tooltipType = 2, tooltipID = 200 } } }
    end
    if link == "item:102" then return { lines = {} } end
    if link == "item:103" then
        return { lines = { { type = 19, tooltipType = 1, tooltipID = 105 } } }
    end
    if link == "item:104" then
        return { lines = { { type = 19, tooltipType = 1, tooltipID = 999 } } }
    end
    local item = items[link]
    if not item then return nil end
    local lines = {
        { leftText = "Equip: Increases damage and healing done by magical spells and effects by up to " .. item.spell .. "." },
    }
    if item.hit then
        lines[#lines + 1] = { leftText = "Equip: Improves your chance to hit with spells by " .. item.hit .. "%." }
    end
    if item.increasedHit then
        lines[#lines + 1] = { leftText = "Equip: Increases your chance to hit by " .. item.increasedHit .. "%." }
    end
    if item.sleepResistance then
        lines[#lines + 1] = { leftText = "Equip: Reduces the hit chance of Sleep effects against you by 5%." }
    end
    if item.defensiveEffects then
        lines[#lines + 1] = { leftText = "Equip: Reduces the chance of a critical hit against you by 5%." }
        lines[#lines + 1] = { leftText = "Equip: Reduces your enemy's chance to dodge by 5%." }
        lines[#lines + 1] = { leftText = "Equip: Reduces your target's haste by 5%." }
        lines[#lines + 1] = { leftText = "Equip: Reduces damage taken from Shadow spells by up to 10." }
        lines[#lines + 1] = { leftText = "Equip: Increases damage taken from Shadow spells by up to 10." }
        lines[#lines + 1] = { leftText = "Equip: Reduces your target's defense by 5." }
        lines[#lines + 1] = { leftText = "Equip: Reduces your target's spell penetration by 10." }
        lines[#lines + 1] = { leftText = "Equip: Reduces your target's block value by 10." }
    end
    if item.combatBonuses then
        lines[#lines + 1] = { leftText = "Equip: Improves your chance to get a critical strike by 1%." }
        lines[#lines + 1] = { leftText = "Equip: Increases your chance to dodge by 1%." }
        lines[#lines + 1] = { leftText = "Equip: Improves your parry chance by 1%." }
        lines[#lines + 1] = { leftText = "Equip: Improves your chance to block by 1%." }
    end
    if item.defenseBonuses then
        lines[#lines + 1] = { leftText = "Equip: Increases your defense skill by 5." }
        lines[#lines + 1] = { leftText = "Equip: Increases the block value of your shield by 10." }
    end
    for _, text in ipairs(item.extraLines or {}) do
        lines[#lines + 1] = { leftText = text }
    end
    if item.crit then
        lines[#lines + 1] = { leftText = "Equip: Improves your chance to get a critical hit by " .. item.crit .. "%." }
    end
    if item.fire then
        lines[#lines + 1] = { leftText = "Equip: Increases damage done by Fire spells and effects by up to " .. item.fire .. "." }
    end
    if item.armor then lines[#lines + 1] = { leftText = item.armor .. " Armor" } end
    if item.dps then lines[#lines + 1] = { leftText = "(" .. item.dps .. " damage per second)", rightText = "Speed " .. item.speed } end
    if item.splitHeal then
        lines[#lines + 1] = { leftText = "Equip: Increases healing done by spells by up to 20 and damage done by spells by up to 10." }
    end
    if item.spellPen then
        lines[#lines + 1] = { leftText = "Equip: Increases your spell penetration by " .. item.spellPen .. "." }
    end
    if item.spellPenText then
        lines[#lines + 1] = { leftText = "+" .. item.spellPenText .. " Spell Penetration" }
    end
    if item.blockPercent then lines[#lines + 1] = { leftText = "Equip: Improves your chance to block by " .. item.blockPercent .. "%." } end
    if item.blockText then lines[#lines + 1] = { leftText = "+" .. item.blockText .. "% Block" } end
    if item.defenseText then lines[#lines + 1] = { leftText = "+" .. item.defenseText .. " Defense" } end
    if item.blockValueText then lines[#lines + 1] = { leftText = "+" .. item.blockValueText .. " Block Value" } end
    if item.classes then lines[#lines + 1] = { leftText = "Classes: " .. item.classes } end
    if item.races then lines[#lines + 1] = { leftText = "Races: " .. item.races } end
    if item.requirements then
        lines[#lines + 1] = { leftText = "Requires Level 60" }
        lines[#lines + 1] = { leftText = "Requires Engineering (300)" }
        lines[#lines + 1] = { leftText = "Requires Argent Dawn - Exalted" }
    end
    return { lines = lines }
end
local namespace = {}
assert(loadfile("Profiles.lua"))("CompareDPS", namespace)
assert(loadfile("DynamicWeights.lua"))("CompareDPS", namespace)
assert(loadfile("Core.lua"))("CompareDPS", namespace)
frame.handler(frame, "ADDON_LOADED", "CompareDPS")
assert(SLASH_COMPAREDPS1 == "/comparedps" and SLASH_COMPAREDPS2 == "/compare")
local toggles = 0
namespace.toggleOptions = function() toggles = toggles + 1 end
SlashCmdList.COMPAREDPS("")
SlashCmdList.COMPAREDPS("   ")
assert(toggles == 2)

local function tooltip(link)
    GameTooltip.lines = {}
    GameTooltip.colors = {}
    TooltipDataProcessor.callback(GameTooltip, { hyperlink = link })
    return table.concat(GameTooltip.lines, "\n")
end

assert(tooltip("item:1"):find("Choose a spec", 1, true))
assert(namespace.selectProfile("demonology"))
assert(CompareDPSDB.profile == "demonology")
GameTooltip.info = { getterName = "GetMerchantItem" }
local recipe = tooltip("item:100")
assert(recipe:find("Crafted item: Item item:10", 1, true), recipe)
assert(recipe:find("Chest: 9.00 points (+0.00)", 1, true), recipe)
assert(tooltip("item:101"):find("Chest: 9.00 points (+0.00)", 1, true))
assert(tooltip("item:102"):find("crafted item unavailable", 1, true))
assert(tooltip("item:103") == "")
assert(tooltip("item:104"):find("crafted item data unavailable", 1, true))
GameTooltip.info = { getterName = "GetMerchantItem", getterArgs = { 1 } }
GameTooltip.lines, GameTooltip.colors = {}, {}
TooltipDataProcessor.callback(GameTooltip, {})
assert(table.concat(GameTooltip.lines, "\n"):find("Chest: 9.00 points (+0.00)", 1, true))
GameTooltip.info = nil
GameTooltip.lines, GameTooltip.colors = {}, {}
TooltipDataProcessor.callback(GameTooltip, { id = 100 })
assert(table.concat(GameTooltip.lines, "\n"):find("Chest: 9.00 points (+0.00)", 1, true))
ItemRefTooltip.lines, ItemRefTooltip.colors = {}, {}
TooltipDataProcessor.callback(ItemRefTooltip, {
    hyperlink = "item:100",
    lines = { { type = 19, tooltipType = 1, tooltipID = 10 } },
})
assert(table.concat(ItemRefTooltip.lines, "\n"):find("Chest: 9.00 points (+0.00)", 1, true))
ItemRefTooltip.info = { getterName = "GetHyperlink", getterArgs = { "enchant:200" } }
ItemRefTooltip.lines, ItemRefTooltip.colors = {}, {}
TooltipDataProcessor.callback(ItemRefTooltip, {
    type = Enum.TooltipDataType.Spell,
    lines = { { type = 19, tooltipType = 1, tooltipID = 10 } },
})
local linkedRecipe = table.concat(ItemRefTooltip.lines, "\n")
assert(linkedRecipe:find("Crafted item: Item item:10", 1, true), linkedRecipe)
assert(linkedRecipe:find("Chest: 9.00 points (+0.00)", 1, true), linkedRecipe)
assert(#ItemRefTooltip.lines == 4, linkedRecipe)
ItemRefTooltip.lines, ItemRefTooltip.colors = {}, {}
TooltipDataProcessor.callback(ItemRefTooltip, { type = Enum.TooltipDataType.Spell, lines = {} })
assert(table.concat(ItemRefTooltip.lines, "\n"):find("Chest: 9.00 points (+0.00)", 1, true))
C_TradeSkillUI = { GetRecipeOutputItemData = function(id)
    if id == 300 then return { itemID = 10 } end
    if id == 301 then return { hyperlink = "item:10" } end
    if id == 302 then return { itemID = 105 } end
    return {}
end }
for _, id in ipairs({ 300, 301 }) do
    ItemRefTooltip.info.getterArgs[1] = "enchant:" .. id
    ItemRefTooltip.lines, ItemRefTooltip.colors = {}, {}
    TooltipDataProcessor.callback(ItemRefTooltip, { type = Enum.TooltipDataType.Spell, lines = {} })
    assert(table.concat(ItemRefTooltip.lines, "\n"):find("Chest: 9.00 points (+0.00)", 1, true))
end
for _, id in ipairs({ 302, 999 }) do
    ItemRefTooltip.info.getterArgs[1] = "enchant:" .. id
    ItemRefTooltip.lines = {}
    TooltipDataProcessor.callback(ItemRefTooltip, { type = Enum.TooltipDataType.Spell, lines = {} })
    assert(#ItemRefTooltip.lines == 0)
end
ItemRefTooltip.info = nil
GameTooltip.info = { getterName = "GetHyperlink", getterArgs = { "|cffffd000|Henchant:200|h[Recipe]|h|r" } }
GameTooltip.lines, GameTooltip.colors = {}, {}
TooltipDataProcessor.callback(GameTooltip, { type = Enum.TooltipDataType.Spell, lines = {} })
assert(table.concat(GameTooltip.lines, "\n"):find("Chest: 9.00 points (+0.00)", 1, true))
GameTooltip.info = nil
GameTooltip.lines, GameTooltip.colors = {}, {}
TooltipDataProcessor.callback(GameTooltip, { type = Enum.TooltipDataType.Item, hyperlink = "enchant:200", lines = {} })
assert(table.concat(GameTooltip.lines, "\n"):find("Chest: 9.00 points (+0.00)", 1, true))
AtlasLootTooltip = {
    AddLine = GameTooltip.AddLine,
    GetProcessingTooltipInfo = GameTooltip.GetProcessingTooltipInfo,
    GetOwner = function(self) return self.owner end,
}
local atlasOwner = { __atlaslootinfo = {}, SpellID = 200, ItemID = 10 }
AtlasLootTooltip.owner = atlasOwner
AtlasLootTooltip.info = { getterName = "GetItemByID", getterArgs = { 10 } }
AtlasLootTooltip.lines, AtlasLootTooltip.colors = {}, {}
TooltipDataProcessor.callback(AtlasLootTooltip, { id = 10 })
assert(table.concat(AtlasLootTooltip.lines, "\n"):find("Chest: 9.00 points (+0.00)", 1, true))
AtlasLootTooltip.info = { getterName = "GetSpellByID", getterArgs = { 200 } }
AtlasLootTooltip.lines, AtlasLootTooltip.colors = {}, {}
TooltipDataProcessor.callback(AtlasLootTooltip, { type = Enum.TooltipDataType.Spell, lines = {} })
local atlasRecipe = table.concat(AtlasLootTooltip.lines, "\n")
assert(atlasRecipe:find("Crafted item: Item item:10", 1, true), atlasRecipe)
assert(atlasRecipe:find("Chest: 9.00 points (+0.00)", 1, true), atlasRecipe)
atlasOwner.ItemID = nil
AtlasLootTooltip.lines, AtlasLootTooltip.colors = {}, {}
TooltipDataProcessor.callback(AtlasLootTooltip, { type = Enum.TooltipDataType.Spell, lines = {} })
assert(table.concat(AtlasLootTooltip.lines, "\n"):find("Chest: 9.00 points (+0.00)", 1, true))
GameTooltip.GetOwner = function() return atlasOwner end
GameTooltip.info = { getterName = "GetSpellByID", getterArgs = { 200 } }
GameTooltip.lines, GameTooltip.colors = {}, {}
TooltipDataProcessor.callback(GameTooltip, { type = Enum.TooltipDataType.Spell, lines = {} })
assert(table.concat(GameTooltip.lines, "\n"):find("Chest: 9.00 points (+0.00)", 1, true))
atlasOwner.SpellID = 201
GameTooltip.lines = {}
TooltipDataProcessor.callback(GameTooltip, { type = Enum.TooltipDataType.Spell, lines = {} })
assert(#GameTooltip.lines == 0)
GameTooltip.GetOwner, GameTooltip.info = nil, nil
AtlasLootTooltip = nil
local unsupportedTooltip = {
    GetProcessingTooltipInfo = function() error("Unsupported tooltip must not be inspected") end,
    AddLine = function() error("Unsupported tooltip must not be scored") end,
}
for _, tooltipType in ipairs({ Enum.TooltipDataType.Item, Enum.TooltipDataType.Spell }) do
    TooltipDataProcessor.callback(unsupportedTooltip, { type = tooltipType, hyperlink = "item:10" })
end
GameTooltip.info = { getterName = "GetTrainerService", getterArgs = { 7 } }
for _, tooltipType in ipairs({ Enum.TooltipDataType.Spell, Enum.TooltipDataType.Item, 99 }) do
    GameTooltip.lines, GameTooltip.colors = {}, {}
    TooltipDataProcessor.callback(GameTooltip, {
        type = tooltipType, id = 999, hyperlink = "spell:999",
        lines = { { type = 19, tooltipType = 1, tooltipID = 10 } },
    })
    local trained = table.concat(GameTooltip.lines, "\n")
    assert(trained:find("Crafted item: Item item:10", 1, true), trained)
    assert(trained:find("Chest: 9.00 points (+0.00)", 1, true), trained)
    assert(#GameTooltip.lines == 4, trained)
end
GameTooltip.lines, GameTooltip.colors = {}, {}
TooltipDataProcessor.callback(GameTooltip, { type = Enum.TooltipDataType.Spell, id = 200, lines = {} })
assert(table.concat(GameTooltip.lines, "\n"):find("Chest: 9.00 points (+0.00)", 1, true))
GameTooltip.lines, GameTooltip.colors = {}, {}
TooltipDataProcessor.callback(GameTooltip, {
    type = Enum.TooltipDataType.Spell,
    lines = { { type = 19, tooltipType = 2, tooltipID = 200 } },
})
assert(table.concat(GameTooltip.lines, "\n"):find("Chest: 9.00 points (+0.00)", 1, true))
GameTooltip.lines, GameTooltip.colors = {}, {}
TooltipDataProcessor.callback(GameTooltip, { type = Enum.TooltipDataType.Spell, id = 201 })
assert(#GameTooltip.lines == 0) -- Plate armor the current class cannot equip.
equipped[18] = "item:107"
GameTooltip.lines, GameTooltip.colors = {}, {}
TooltipDataProcessor.callback(GameTooltip, { type = Enum.TooltipDataType.Spell, id = 202 })
local trainedWand = table.concat(GameTooltip.lines, "\n")
assert(trainedWand:find("Crafted item: Item item:106", 1, true), trainedWand)
assert(trainedWand:find("Ranged: 39.80 points (+15.80)", 1, true), trainedWand)
assert(GameTooltip.colors[4][1] == 0.25 and GameTooltip.colors[4][2] == 1)
equipped[18] = nil
GameTooltip.lines, GameTooltip.colors = {}, {}
TooltipDataProcessor.callback(GameTooltip, { type = 99, id = 200, lines = {} })
assert(#GameTooltip.lines == 0) -- Non-spell IDs must not be interpreted as spell IDs.
for _, itemID in ipairs({ 105, 999 }) do
    GameTooltip.lines, GameTooltip.colors = {}, {}
    TooltipDataProcessor.callback(GameTooltip, {
        type = Enum.TooltipDataType.Spell,
        lines = { { type = 19, tooltipType = 1, tooltipID = itemID } },
    })
    local trained = table.concat(GameTooltip.lines, "\n")
    if itemID == 105 then
        assert(trained == "", trained)
    else
        assert(trained:find("crafted item data unavailable", 1, true), trained)
    end
end
GameTooltip.lines, GameTooltip.colors = {}, {}
TooltipDataProcessor.callback(GameTooltip, { type = Enum.TooltipDataType.Spell, id = 999, lines = {} })
assert(#GameTooltip.lines == 0) -- Enchants, profession ranks and other non-item services.
GameTooltip.info = { getterName = "GetSpellByID" }
GameTooltip.lines, GameTooltip.colors = {}, {}
TooltipDataProcessor.callback(GameTooltip, {
    type = Enum.TooltipDataType.Spell, id = 200,
    lines = { { type = 19, tooltipType = 1, tooltipID = 10 } },
})
assert(#GameTooltip.lines == 0)
ItemRefTooltip.lines, ItemRefTooltip.colors = {}, {}
TooltipDataProcessor.callback(ItemRefTooltip, { type = Enum.TooltipDataType.Spell, id = 200 })
assert(#ItemRefTooltip.lines == 0)
GameTooltip.info = nil
assert(tooltip("item:34"):find("Head: 0.40 points", 1, true))
assert(tooltip("item:35"):find("Head: 0.40 points", 1, true))
assert(tooltip("item:36"):find("Head: 0.40 points", 1, true))
assert(tooltip("item:216"):find("Ring: 1.00 points", 1, true))
assert(tooltip("item:217"):find("Ring: 1.00 points", 1, true))
assert(tooltip("item:218"):find("Ring: 0.00 points", 1, true))
assert(tooltip("item:19") == "" and tooltip("item:20") == "")
assert(tooltip("item:29") == "" and tooltip("item:28") == "")
assert(tooltip("item:22") == "")
assert(tooltip("item:27") == "")
assert(tooltip("item:23") == "")
assert(tooltip("item:26") == "")
assert(tooltip("item:24"):find("Ring: 4.00 points", 1, true))
assert(tooltip("item:25"):find("compatibility unavailable", 1, true))
ItemRefTooltip.lines = {}
TooltipDataProcessor.callback(ItemRefTooltip, { hyperlink = "item:19" })
assert(#ItemRefTooltip.lines == 0)
local rings = tooltip("item:1")
assert(GameTooltip.lines[1] == "CompareDPS")
assert(GameTooltip.colors[1][1] == 0.8 and GameTooltip.colors[1][2] == 0.65 and GameTooltip.colors[1][3] == 0.25)
assert(GameTooltip.lines[2] == "Demonology")
assert(GameTooltip.colors[2][1] == 0.7 and GameTooltip.colors[2][2] == 0.8 and GameTooltip.colors[2][3] == 1)
assert(rings:find("Ring: 18.00 points", 1, true), rings)
assert(#GameTooltip.lines == 3, rings)
assert(not rings:find("Item:", 1, true) and not rings:find("Settings:", 1, true), rings)

local weapon = tooltip("item:3")
assert(weapon:find("Two-hand: 32.00 points", 1, true), weapon)
assert(tooltip("item:10"):find("Chest: 9.00 points", 1, true))
assert(tooltip("item:11"):find("Waist: 12.00 points", 1, true))
GameTooltip.info = { getterName = "GetBagItem" }
local baggedRing = tooltip("item:1")
assert(baggedRing:find("Ring: 18.00 points (slot 1: |cff40ff40+9.00|r, slot 2: +0.00)", 1, true), baggedRing)
for _, getter in ipairs({ "GetQuestItem", "GetQuestLogItem", "GetLootRollItem" }) do
    GameTooltip.info = { getterName = getter, getterArgs = { "choice", 1 } }
    local reward = tooltip("item:1")
    assert(reward:find("Ring: 18.00 points (slot 1: |cff40ff40+9.00|r, slot 2: +0.00)", 1, true), reward)
end
GameTooltip.info = { getterName = "GetBagItem" }
equipped[12] = nil
assert(tooltip("item:1"):find("(slot 1: |cff40ff40+9.00|r, slot 2: |cff40ff40+18.00|r)", 1, true))
equipped[11] = "item:1"
equipped[12] = "item:2"
local mixed = tooltip("item:2")
assert(mixed:find("(slot 1: |cffff4040-9.00|r, slot 2: +0.00)", 1, true), mixed)
equipped[11] = "item:2"
assert(tooltip("item:10"):find("Chest: 9.00 points (+0.00)", 1, true))
assert(GameTooltip.colors[3][1] == 1 and GameTooltip.colors[3][2] == 1 and GameTooltip.colors[3][3] == 1)
equipped[5] = "item:11"
assert(tooltip("item:10"):find("Chest: 9.00 points (-3.00)", 1, true))
assert(GameTooltip.colors[3][1] == 1 and GameTooltip.colors[3][2] == 0.25)
equipped[7] = "item:38"
for _, getter in ipairs({ "GetRecipeResultItem", "GetRecipeResultItemForOrder", "GetLootItem",
    "GetInboxItem", "GetSendMailItem", "GetTradePlayerItem", "GetTradeTargetItem",
    "GetBuybackItem", "GetGuildBankItem", "GetItemKey" }) do
    GameTooltip.info = { getterName = getter, getterArgs = { 123 } }
    local crafted = tooltip("item:37")
    assert(crafted:find("Legs: 9.00 points (+2.00)", 1, true), crafted)
    assert(GameTooltip.colors[3][1] == 0.25 and GameTooltip.colors[3][2] == 1)
end
equipped[7] = nil
GameTooltip.info = { getterName = "GetMerchantItem", getterArgs = { 1 } }
assert(tooltip("item:10"):find("Chest: 9.00 points (-3.00)", 1, true))
assert(GameTooltip.colors[3][1] == 1 and GameTooltip.colors[3][2] == 0.25)
GameTooltip.info = { getterName = "GetHyperlink", getterArgs = { "item:10" }, compareItem = true }
GameTooltip.lines, GameTooltip.colors = {}, {}
TooltipDataProcessor.callback(GameTooltip, {})
local journalItem = table.concat(GameTooltip.lines, "\n")
assert(journalItem:find("Chest: 9.00 points (-3.00)", 1, true), journalItem)
assert(GameTooltip.colors[3][1] == 1 and GameTooltip.colors[3][2] == 0.25)
GameTooltip.info.compareItem = false
assert(tooltip("item:10"):find("Chest: 9.00 points (-3.00)", 1, true))
GameTooltip.info.compareItem = nil
assert(tooltip("item:10"):find("Chest: 9.00 points (-3.00)", 1, true))
GameTooltip.info = { getterName = "GetItemByID", getterArgs = { 10 } }
assert(tooltip("item:10"):find("Chest: 9.00 points (-3.00)", 1, true))
GameTooltip.info = { getterName = "GetBagItem" }
assert(tooltip("item:3"):find("Two-hand: 32.00 points (+16.00)", 1, true))
assert(GameTooltip.colors[3][1] == 0.25 and GameTooltip.colors[3][2] == 1)
equipped[16], equipped[17] = "item:40", nil
local hydrocane = tooltip("item:39")
assert(hydrocane:find("Two-hand: 36.00 points (+2.35)", 1, true), hydrocane)
assert(GameTooltip.colors[3][1] == 0.25 and GameTooltip.colors[3][2] == 1)
assert(tooltip("item:41"):find("Ring: 24.00 points", 1, true))
assert(tooltip("item:42"):find("Head: 0.00 points", 1, true))
equipped[16] = "item:44"
assert(tooltip("item:39"):find("(equipped item data unavailable)", 1, true))
equipped[16], equipped[17] = "item:4", "item:44"
assert(tooltip("item:39"):find("(off-hand item data unavailable)", 1, true))
equipped[17] = "item:5"
equipped[16] = "item:3"
assert(tooltip("item:5"):find("(requires a one-hand weapon)", 1, true))
equipped[11] = "item:7"
assert(tooltip("item:1"):find("slot 1: |cff40ff40+12.00|r", 1, true))
equipped[11] = "item:2"
GameTooltip.info = { getterName = "GetInventoryItem" }
local worn = tooltip("item:1")
assert(worn:find("Ring: 18.00 points", 1, true) and not worn:find("(slot", 1, true), worn)
assert(GameTooltip.colors[3][1] == 1 and GameTooltip.colors[3][2] == 1 and GameTooltip.colors[3][3] == 1)
for _, unit in ipairs({ "player", "self-alias" }) do
    GameTooltip.info = { getterName = "GetInventoryItem", getterArgs = { unit, 11 } }
    assert(not tooltip("item:1"):find("(slot", 1, true))
end
GameTooltip.info = { getterName = "GetInventoryItem", getterArgs = { "target", 11 } }
local inspected = tooltip("item:1")
assert(inspected:find("Ring: 18.00 points (slot 1: |cff40ff40+9.00|r, slot 2: |cff40ff40+9.00|r)", 1, true), inspected)
GameTooltip.info = nil
ShoppingTooltip1.lines = {}
TooltipDataProcessor.callback(ShoppingTooltip1, { guid = "equipped-guid" })
assert(table.concat(ShoppingTooltip1.lines, "\n"):find("Ring: 9.00 points", 1, true))
ShoppingTooltip2.lines = {}
TooltipDataProcessor.callback(ShoppingTooltip2, { hyperlink = "item:1" })
assert(table.concat(ShoppingTooltip2.lines, "\n"):find("Ring: 18.00 points", 1, true))
ShoppingTooltip2.lines = {}
TooltipDataProcessor.callback(ShoppingTooltip2, { id = 1 })
assert(table.concat(ShoppingTooltip2.lines, "\n"):find("item link unavailable", 1, true))
ItemRefTooltip.lines = {}
TooltipDataProcessor.callback(ItemRefTooltip, { hyperlink = "item:10" })
local linked = table.concat(ItemRefTooltip.lines, "\n")
assert(linked:find("Chest: 9.00 points (-3.00)", 1, true), linked)
assert(ItemRefTooltip.colors[3][1] == 1 and ItemRefTooltip.colors[3][2] == 0.25)
for _, refShoppingTooltip in ipairs({ ItemRefShoppingTooltip1, ItemRefShoppingTooltip2 }) do
    refShoppingTooltip.lines = {}
    TooltipDataProcessor.callback(refShoppingTooltip, { guid = "equipped-guid" })
    local refEquipped = table.concat(refShoppingTooltip.lines, "\n")
    assert(refEquipped:find("Ring: 9.00 points", 1, true) and not refEquipped:find("(slot", 1, true), refEquipped)
    assert(refShoppingTooltip.colors[3][1] == 1 and refShoppingTooltip.colors[3][2] == 1)
end

for _, case in ipairs({
    { "affliction", "Affliction", 18, 13 },
    { "demonology", "Demonology", 18, 10 },
    { "destruction", "Destruction", 17, 8 },
}) do
    assert(namespace.selectProfile(case[1]))
    local result = tooltip("item:1")
    assert(GameTooltip.lines[2] == case[2], result)
    assert(result:find(string.format("Ring: %.2f points", case[3]), 1, true), result)
    local mana = tooltip("item:6")
    assert(mana:find(string.format("Ring: %.2f points", case[4]), 1, true), mana)
    local rating = tooltip("item:7")
    assert(rating:find("Ring: " .. (case[1] == "demonology" and "6.00" or "6.50") .. " points", 1, true), rating)
    local crit = tooltip("item:16")
    assert(crit:find(string.format("Ring: %.2f points", namespace.profiles.WARLOCK[case[1]].weights.crit), 1, true), crit)
    local hit = tooltip("item:8")
    assert(hit:find("Ring: " .. (case[1] == "demonology" and "12.00" or "13.00") .. " points", 1, true), hit)
end
SlashCmdList.COMPAREDPS("spec affliction")
assert(tooltip("item:9"):find("Ring: 0.00 points", 1, true))
assert(tooltip("item:12"):find("Head: 0.00 points", 1, true))
GameTooltip.info = { getterName = "GetBagItem" }
equipped[11] = "item:9"
assert(tooltip("item:1"):find("slot 1: |cff40ff40+18.00|r", 1, true))
equipped[11] = "item:2"
GameTooltip.info = nil
playerClass = "MAGE"
assert(tooltip("item:1"):find("Choose a spec", 1, true))
assert(not namespace.selectProfile("affliction"))
SlashCmdList.COMPAREDPS("spec affliction")
assert(tooltip("item:1"):find("Choose a spec", 1, true))
playerClass = "WARLOCK"
CompareDPSDB = { weights = { int = 0.2, spellpower = 0.5 } }
frame.handler(frame, "ADDON_LOADED", "CompareDPS")
assert(tooltip("item:1"):find("Choose a spec", 1, true))
local expected = {
    HUNTER = { "beastmastery", "marksmanship", "survival" },
    MAGE = { "arcane", "fire", "frost" },
    ROGUE = { "assassination", "combat", "subtlety" },
    WARRIOR = { "arms", "fury", "protection" },
    SHAMAN = { "elemental", "enhancement", "restoration" },
    PALADIN = { "holy", "protection", "retribution" },
    PRIEST = { "discipline", "holy", "shadow" },
    DRUID = { "balance", "feral", "feraltank", "restoration" },
    WARLOCK = { "affliction", "demonology", "destruction" },
}
for _, spec in ipairs({ "arcane", "fire", "frost" }) do assert(namespace.profiles.MAGE[spec].weights.spellpen == 0.1) end
for _, spec in ipairs({ "affliction", "demonology", "destruction" }) do assert(namespace.profiles.WARLOCK[spec].weights.spellpen == 0.1) end
assert(namespace.profiles.PRIEST.shadow.weights.spellpen == 0.1)
assert(namespace.profiles.DRUID.balance.weights.spellpen == 0.1)
assert(namespace.profiles.SHAMAN.elemental.weights.spellpen == 0.1)
for _, spec in ipairs({ "beastmastery", "marksmanship", "survival" }) do assert(namespace.profiles.HUNTER[spec].weights.spellpen == 0.05) end
assert(namespace.profiles.SHAMAN.enhancement.weights.spellpen == 0.05)
assert(namespace.profiles.PRIEST.holy.weights.spellpen == nil)
assert(namespace.profiles.DRUID.restoration.weights.spellpen == nil)
for class, names in pairs(expected) do
    playerClass = class
    for _, name in ipairs(names) do
        assert(namespace.selectProfile(name), class .. " " .. name)
        assert(tooltip("item:1"):find(namespace.profiles[class][name].label, 1, true))
    end
end
playerClass = "WARRIOR"
assert(namespace.selectProfile("arms"))
assert(tooltip("item:8"):find("Ring: 0.00 points", 1, true))
assert(tooltip("item:48"):find("Ring: 26.00 points", 1, true))
assert(tooltip("item:49"):find("Ring: 26.00 points", 1, true))
assert(tooltip("item:53"):find("Ring: 26.00 points", 1, true))
assert(tooltip("item:50"):find("Ring: 0.00 points", 1, true))
assert(tooltip("item:51"):find("Ring: 26.00 points", 1, true))
local output, originalPrint = {}, print
print = function(text) output[#output + 1] = text end
SlashCmdList.COMPAREDPS("list")
print = originalPrint
local listed = table.concat(output, "\n")
assert(listed:find("dps2h: 6.5", 1, true) and listed:find("speed2h: 8", 1, true), listed)
local zeroWeapons = {}
for key, value in pairs(namespace.activeWeights()) do zeroWeapons[key] = value end
zeroWeapons.dps2h, zeroWeapons.speed2h = 0, 0
assert(namespace.saveWeights(zeroWeapons))
GameTooltip.info = { getterName = "GetBagItem" }
equipped[16], equipped[17] = "item:3", nil
assert(tooltip("item:3"):find("Two-hand: 0.00 points (+0.00)", 1, true))
assert(namespace.resetWeights())
GameTooltip.info = nil
assert(tooltip("item:19"):find("Chest:", 1, true))
assert(tooltip("item:21") == "")
local physical = tooltip("item:12")
assert(physical:find("Head: 23.40 points", 1, true), physical)
local physicalWeapon = tooltip("item:14")
assert(physicalWeapon:find("Two-hand: 73.00 points", 1, true), physicalWeapon)
assert(tooltip("item:17"):find("Main hand: 30.00 points", 1, true))
equipped[16], equipped[17] = "item:32", "item:32"
ShoppingTooltip1.lines = {}
TooltipDataProcessor.callback(ShoppingTooltip1, { hyperlink = "item:32", guid = "guid:17" })
assert(table.concat(ShoppingTooltip1.lines, "\n"):find("Off hand: 6.00 points", 1, true))
GameTooltip.info = { getterName = "GetBagItem" }
local bothHands = tooltip("item:17")
assert(bothHands:find("Main hand: 30.00 points (+15.00)", 1, true), bothHands)
assert(bothHands:find("Off hand: 12.00 points (+6.00)", 1, true), bothHands)
equipped[16], equipped[17] = "item:14", nil
local twoHand = tooltip("item:17")
assert(twoHand:find("Main hand: 30.00 points (-43.00)", 1, true), twoHand)
assert(twoHand:find("Off hand: 12.00 points (requires a one-hand weapon)", 1, true), twoHand)
equipped[16], equipped[17] = "item:14", "item:17"
ShoppingTooltip1.lines = {}
TooltipDataProcessor.callback(ShoppingTooltip1, { hyperlink = "item:17" })
assert(table.concat(ShoppingTooltip1.lines, "\n"):find("Off hand: 12.00 points", 1, true))
equipped[16], equipped[17] = "item:3", "item:5"
GameTooltip.info = { getterName = "GetInventoryItem", getterArgs = { "player", 17 } }
assert(tooltip("item:17"):find("Off hand: 12.00 points", 1, true))
GameTooltip.info = { getterName = "GetInventoryItem", getterArgs = { "target", 17 } }
local inspectedWeapon = tooltip("item:17")
assert(inspectedWeapon:find("Main hand: 30.00 points", 1, true), inspectedWeapon)
assert(inspectedWeapon:find("Off hand: 12.00 points", 1, true), inspectedWeapon)
assert(inspectedWeapon:find("requires a one-hand weapon", 1, true), inspectedWeapon)
GameTooltip.info = nil
assert(tooltip("item:3"):find("weapon DPS, weapon speed", 1, true))
assert(namespace.selectProfile("protection"))
assert(tooltip("item:42"):find("Head: 0.00 points", 1, true))
assert(tooltip("item:43"):find("Head: 31.00 points", 1, true))
assert(tooltip("item:45"):find("Head: 10.50 points", 1, true))
assert(tooltip("item:15"):find("Head: 6.50 points", 1, true))
assert(tooltip("item:30"):find("Head: 20.50 points", 1, true))
assert(tooltip("item:31"):find("Head: 10.50 points", 1, true))
assert(tooltip("item:33"):find("Head: 10.00 points", 1, true))
playerClass = "PRIEST"
assert(namespace.selectProfile("holy"))
local healer = tooltip("item:13")
assert(healer:find("Head: 31.00 points", 1, true), healer)
assert(tooltip("item:18"):find("Head: 30.00 points", 1, true))
assert(tooltip("item:47"):find("Head: 30.00 points", 1, true))
assert(tooltip("item:46"):find("Head: 40.00 points", 1, true))
assert(tooltip("item:52"):find("Head: 40.00 points", 1, true))
equipped[1] = "item:18"
GameTooltip.info = { getterName = "GetBagItem" }
assert(tooltip("item:46"):find("Head: 40.00 points (+10.00)", 1, true))
equipped[1], GameTooltip.info = nil, nil
playerClass = "HUNTER"
assert(namespace.selectProfile("beastmastery"))
assert(tooltip("item:50"):find("Ring: 26.00 points", 1, true))
assert(tooltip("item:51"):find("Ring: 0.00 points", 1, true))
assert(tooltip("item:48"):find("Ring: 26.00 points", 1, true))
assert(tooltip("item:53"):find("Ring: 52.00 points", 1, true))
playerClass = "DRUID"
assert(namespace.selectProfile("feral"))
local feral = tooltip("item:12")
assert(feral:find("Head: 25.00 points", 1, true), feral)
assert(namespace.selectProfile("feraltank"))
local bear = tooltip("item:12")
assert(bear:find("Head: 19.45 points", 1, true), bear)
playerClass = "WARLOCK"
assert(namespace.selectProfile("demonology"))
assert(tooltip("item:49"):find("Ring: 20.00 points", 1, true))
assert(tooltip("item:50"):find("Ring: 0.00 points", 1, true))
assert(tooltip("item:48"):find("Ring: 20.00 points", 1, true))
assert(tooltip("item:53"):find("Ring: 60.00 points", 1, true))
local customized = {}
for key, value in pairs(namespace.activeWeights()) do customized[key] = value end
customized.spellpower = 2.5
assert(namespace.saveWeights(customized))
assert(tooltip("item:1"):find("Ring: 33.00 points", 1, true))
assert(namespace.profiles.WARLOCK.demonology.weights.spellpower == 1)
customized.spellpower = 99
assert(namespace.activeWeights().spellpower == 2.5)
for _, invalid in ipairs({ "abc", math.huge, -math.huge, 0 / 0 }) do
    customized.spellpower = invalid
    local saved, errorMessage = namespace.saveWeights(customized)
    assert(not saved and errorMessage and namespace.activeWeights().spellpower == 2.5)
end
customized.spellpower = nil
assert(not namespace.saveWeights(customized))
customized.spellpower = 2.5
customized.unknown = 1
assert(not namespace.saveWeights(customized))
assert(namespace.selectProfile("affliction"))
assert(namespace.activeWeights().spellpower == 1)
assert(namespace.selectProfile("demonology"))
assert(namespace.activeWeights().spellpower == 2.5)
frame.handler(frame, "ADDON_LOADED", "CompareDPS")
assert(namespace.activeWeights().spellpower == 2.5)
assert(namespace.resetWeights())
assert(namespace.activeWeights().spellpower == 1)
assert(tooltip("item:1"):find("Ring: 18.00 points", 1, true))
function UnitLevel() return 60 end
local liveHit = 16
function GetSpellHitModifier() return liveHit end
function GetSpellCritChance() return 20 end
function UnitArmor() return 1000, 1000 end
items["item:210"] = { loc = "INVTYPE_FINGER", int = 0, spell = 0, hit = 1 }
items["item:211"] = { loc = "INVTYPE_FINGER", int = 0, spell = 0 }
items["item:212"] = { loc = "INVTYPE_FINGER", int = 0, spell = 0, hit = 2 }
items["item:213"] = { loc = "INVTYPE_FINGER", int = 0, spell = 0,
    extraLines = { "Equip: Increased Swords +5." } }
equipped[11], equipped[12] = "item:210", "item:211"
GameTooltip.info = { getterName = "GetBagItem" }
assert(namespace.setDynamicWeights(true))
local dynamic = tooltip("item:211")
assert(dynamic:find("slot 1: |cffff4040-12.00|r", 1, true), dynamic)
assert(dynamic:find("slot 2: +0.00", 1, true), dynamic)
function UnitLevel() return 20 end
dynamic = tooltip("item:211")
assert(dynamic:find("slot 1: |cffff4040-12.00|r", 1, true), dynamic)
function UnitLevel() return 60 end
dynamic = tooltip("item:216")
assert(dynamic:find("Ring: 1.00 points", 1, true), dynamic)
assert(dynamic:find("slot 2: |cff40ff40+1.00|r", 1, true), dynamic)
equipped[12] = "item:216"
dynamic = tooltip("item:211")
assert(dynamic:find("slot 2: |cffff4040-1.00|r", 1, true), dynamic)
equipped[12] = "item:211"
dynamic = tooltip("item:210")
assert(dynamic:find("slot 1: +0.00", 1, true), dynamic)
liveHit = 15.5
equipped[11] = "item:211"
dynamic = tooltip("item:212")
assert(dynamic:find("Ring: 6.00 points", 1, true), dynamic)
assert(dynamic:find("slot 1: |cff40ff40+6.00|r", 1, true), dynamic)
assert(tooltip("item:7"):find("live hit rating conversion unavailable", 1, true))
assert(tooltip("item:213"):find("weapon-skill item bonuses are not modeled", 1, true))
GetSpellHitModifier = nil
assert(tooltip("item:210"):find("Dynamic weights unavailable: GetSpellHitModifier", 1, true))
namespace.setDynamicWeights(false)
assert(tooltip("item:210"):find("Ring: 12.00 points", 1, true))
playerClass = "WARRIOR"
assert(namespace.selectProfile("protection"))
function GetHitModifier() return 9 end
function GetCritChance() return 20 end
function GetInventoryItemID() return nil end
C_SkillInfo = { GetSkillLineInfoByID = function() return { rank = 300, modifier = 0 } end }
function UnitAttackSpeed() return 2 end
function UnitDefenseSkill() return 300, 0 end
function GetDodgeChance() return 30 end
function GetParryChance() return 30 end
function GetBlockChance() return 37.4 end
items["item:214"] = { loc = "INVTYPE_SHIELD", classID = 4, subclass = 6, int = 0, spell = 0, blockText = 2 }
items["item:215"] = { loc = "INVTYPE_SHIELD", classID = 4, subclass = 6, int = 0, spell = 0 }
equipped[16], equipped[17] = "item:4", "item:215"
namespace.setDynamicWeights(true)
dynamic = tooltip("item:214")
assert(dynamic:find("Off hand: 0.00 points (+0.00)", 1, true), dynamic)
assert(tooltip("item:15"):find("defense rating requires a defense-skill tooltip value", 1, true))
namespace.setDynamicWeights(false)
assert(tooltip("item:214"):find("Off hand: 10.00 points", 1, true))
assert(namespace.selectProfile("arms"))
equipped[18] = "item:108"
local thrownComparison = tooltip("item:109")
assert(thrownComparison:find("Ranged: 0.00 points (+0.00)", 1, true), thrownComparison)
assert(not thrownComparison:find("equipped item data unavailable", 1, true), thrownComparison)
print("CompareDPS checks passed")
