#NoEnv
#SingleInstance Force
BatchLine_Default := A_BatchLines
SetBatchLines, -1
EnvGet, LocalAppData, LOCALAPPDATA
SetWorkingDir %A_ScriptDir%
CoordMode, Mouse, Screen
CoordMode, Pixel, Screen
iconFilePath := A_ScriptDir "\img\icon.ico"
fishSolSettingsFilePath := A_ScriptDir "\settings.ini"
fishSolAuraFilePath := A_ScriptDir "\AuraList.ini"
if (FileExist(iconFilePath)) {
    Menu, Tray, Icon, %iconFilePath%
}

AuraListOrder := []
AuraListTransOrder := []
AuraListEventGlobalOrder := []
AuraListEventTransOrder := []
AuraList := {}
AuraListTrans := {}
AuraListEventGlobal := {}
AuraListEventTrans := {}
EnabledAuras := {}
auraLastUpdated := ""

LoadAuraLists(resetEnabled := false) {
    global fishSolAuraFilePath, fishSolSettingsFilePath
    global AuraListOrder, AuraListTransOrder, AuraListEventGlobalOrder, AuraListEventTransOrder
    global AuraList, AuraListTrans, AuraListEventGlobal, AuraListEventTrans, EnabledAuras, auraLastUpdated

    auraLastUpdated := ""
    if (FileExist(fishSolAuraFilePath)) {
        Loop, Read, %fishSolAuraFilePath%
        {
            line := Trim(A_LoopReadLine)
            if (line = "")
                continue
            if (SubStr(line, 1, 1) = "[")
                break
            if InStr(line, "Last Updated:") {
                auraLastUpdated := line
                break
            }
        }
    }

    IniRead, AuraListOrderRaw, %fishSolAuraFilePath%, AuraListOrder, Order, %A_Space%
    IniRead, AuraListTransOrderRaw, %fishSolAuraFilePath%, AuraListTransOrder, Order, %A_Space%
    IniRead, AuraListEventGlobalOrderRaw, %fishSolAuraFilePath%, AuraListEventGlobalOrder, Order, %A_Space%
    IniRead, AuraListEventTransOrderRaw, %fishSolAuraFilePath%, AuraListEventTransOrder, Order, %A_Space%

    AuraListOrder := ParseCsvOrder(AuraListOrderRaw)
    AuraListTransOrder := ParseCsvOrder(AuraListTransOrderRaw)
    AuraListEventGlobalOrder := ParseCsvOrder(AuraListEventGlobalOrderRaw)
    AuraListEventTransOrder := ParseCsvOrder(AuraListEventTransOrderRaw)

    AuraList := {}
    for i, aura in AuraListOrder
        AuraList[aura] := 1

    AuraListTrans := {}
    for i, aura in AuraListTransOrder
        AuraListTrans[aura] := 1

    AuraListEventGlobal := {}
    for i, aura in AuraListEventGlobalOrder
        AuraListEventGlobal[aura] := 1

    AuraListEventTrans := {}
    for i, aura in AuraListEventTransOrder
        AuraListEventTrans[aura] := 1

    if (resetEnabled)
        EnabledAuras := {}

    for i, aura in AuraListOrder {
        if (resetEnabled) {
            EnabledAuras[aura] := 1
        } else if (FileExist(fishSolSettingsFilePath)) {
            IniRead, savedVal, %fishSolSettingsFilePath%, EnabledAuras, %aura%, 1
            EnabledAuras[aura] := savedVal
        } else {
            EnabledAuras[aura] := 1
        }
    }

    for i, aura in AuraListTransOrder {
        if (resetEnabled) {
            EnabledAuras[aura] := 1
        } else if (FileExist(fishSolSettingsFilePath)) {
            IniRead, savedVal, %fishSolSettingsFilePath%, EnabledAuras, %aura%, 1
            EnabledAuras[aura] := savedVal
        } else {
            EnabledAuras[aura] := 1
        }
    }

    for i, aura in AuraListEventGlobalOrder {
        if (resetEnabled) {
            EnabledAuras[aura] := 1
        } else if (FileExist(fishSolSettingsFilePath)) {
            IniRead, savedVal, %fishSolSettingsFilePath%, EnabledAuras, %aura%, 1
            EnabledAuras[aura] := savedVal
        } else {
            EnabledAuras[aura] := 1
        }
    }

    for i, aura in AuraListEventTransOrder {
        if (resetEnabled) {
            EnabledAuras[aura] := 1
        } else if (FileExist(fishSolSettingsFilePath)) {
            IniRead, savedVal, %fishSolSettingsFilePath%, EnabledAuras, %aura%, 1
            EnabledAuras[aura] := savedVal
        } else {
            EnabledAuras[aura] := 1
        }
    }
}

ParseCsvOrder(rawStr) {
    arr := []
    if (rawStr = "" || rawStr = "ERROR")
        return arr
    for idx, item in StrSplit(rawStr, ",") {
        trimmed := Trim(item)
        if (trimmed != "")
            arr.Push(trimmed)
    }
    return arr
}

LoadAuraLists(false)

if (biomeData = "") {
    biomeData := {}
    biomeData["NORMAL"]       := {color: 0,         thumbnail: "https://cdn.solsstattracker.com/biomes/NORMAL.png"}
    biomeData["WINDY"]        := {color: 10150399,  thumbnail: "https://cdn.solsstattracker.com/biomes/WINDY.png"}
    biomeData["RAINY"]        := {color: 163773,    thumbnail: "https://cdn.solsstattracker.com/biomes/RAINY.png"}
    biomeData["SNOWY"]        := {color: 14479353,  thumbnail: "https://cdn.solsstattracker.com/biomes/SNOWY.png"}
    biomeData["SAND STORM"]   := {color: 9401431,   thumbnail: "https://cdn.solsstattracker.com/biomes/SAND%20STORM.png"}
    biomeData["HELL"]         := {color: 16730905,  thumbnail: "https://cdn.solsstattracker.com/biomes/HELL.png"}
    biomeData["STARFALL"]     := {color: 72375,     thumbnail: "https://cdn.solsstattracker.com/biomes/STARFALL.png"}
    biomeData["CORRUPTION"]   := {color: 7155368,   thumbnail: "https://cdn.solsstattracker.com/biomes/CORRUPTION.png"}
    biomeData["NULL"]         := {color: 8618883,   thumbnail: "https://cdn.solsstattracker.com/biomes/NULL.png"}
    biomeData["GLITCHED"]     := {color: 12582656,  thumbnail: "https://cdn.solsstattracker.com/biomes/GLITCHED.png"}
    biomeData["DREAMSPACE"]   := {color: 15376858,  thumbnail: "https://cdn.solsstattracker.com/biomes/DREAMSPACE.png"}
    biomeData["HEAVEN"]       := {color: 16769184,  thumbnail: "https://cdn.solsstattracker.com/biomes/HEAVEN.png"}
    biomeData["CYBERSPACE"]   := {color: 663101,    thumbnail: "https://cdn.solsstattracker.com/biomes/CYBERSPACE.png"}
    biomeData["SINGULARITY"]  := {color: 13582371,  thumbnail: "https://cdn.solsstattracker.com/biomes/SINGULARITY.png"}
    biomeData["BLAZING SUN"]  := {color: 16106050,  thumbnail: "https://cdn.solsstattracker.com/biomes/BLAZING%20SUN.png"}
    biomeData["AURORA"]       := {color: 9065205,   thumbnail: "https://cdn.solsstattracker.com/biomes/AURORA.png"}
    biomeData["GRAVEYARD"]    := {color: 8421504,   thumbnail: "https://cdn.solsstattracker.com/biomes/GRAVEYARD.png"}
    biomeData["PUMPKIN MOON"] := {color: 14912571,  thumbnail: "https://cdn.solsstattracker.com/biomes/PUMPKIN%20MOON.png"}
    biomeData["BLOOD RAIN"]   := {color: 12847366,  thumbnail: "https://cdn.solsstattracker.com/biomes/BLOOD%20RAIN.png"}
    biomeData["INCINERATOR"]  := {color: 10373176,  thumbnail: "https://cdn.solsstattracker.com/biomes/INCINERATOR.png"}
    biomeData["LOST FOREST"]  := {color : 671781,   thumbnail: "https://cdn.solsstattracker.com/biomes/LOST%20FOREST.png"}
    biomeData["THE RADIANT FOREST"] := {color: 9122490, thumbnail: "https://cdn.solsstattracker.com/biomes/THE%20RADIANT%20FOREST.png"}
}

if (auraData = "") {
    auraData := {}
    auraData["NYCTOPHOBIA"]   := {color: 0,        msg: "**[1 in 1,011,111,010 from Limbo!]** \n**Aura detected:  "}
    auraData["Pixelation"]    := {color: 3348986,  msg: "**[1 in 1,073,741,824!]** \n**Aura detected: "}
    auraData["Luminosity"]    := {color: 11393254, msg: "**[1 in 1,200,000,000!]** \n**Aura detected: "}
    auraData["LEVIATHAN"]     := {color: 5600,     msg: "****[1 in 1,730,000,000 from Rainy!]** \n**Aura detected: "}
    auraData["ASTRAIOS"]      := {color: 3920232,  msg: "**[1 in 1,750,000,000 from Singularity!]** \n**Aura detected: "}
    auraData["BREAKTHROUGH"]  := {color: 3289154,  msg: "**[1 in 1,999,999,999!]** \n**Aura detected: "}
    auraData["Dream Catcher"] := {color: 12476663, msg: "**[1 in 2,222,222,222 from Nighttime!]**  \n**Aura detected: "}
    auraData["EQUINOX"]       := {color: 16777215, msg: "**[1 in 2,500,000,000!]** \n**Aura detected: "}
    auraData["HELLBORN"]      := {color: 10373176, msg: "**[1 in 2,644,600,640]** \n**Aura detected: "}
    auraData["TREE HOUSE"]    := {color: 671781,   msg: "**[3,800,000,000]** \n**Aura detected: "}
    auraData["meta"]          := {color: 736657,   msg: "**[1 in 10,000 from Cyberspace!]** \n**Aura detected: "}
    auraData["illusionary"]   := {color: 736657,   msg: "**THE PERFECT PUPPET**\n**[1 in 10,000,000 from Cyberspace!]** \n**Aura detected: "}
    auraData["MONARCH"]       := {color: 4330383, msg: "**[1 in 3,000,000,000 from Corruption!]**\n **Aura detected: ", monarch: true}
}

ROBLOX_LOGS := LocalAppData "\Roblox\logs\*.log"

; Main
res := "1080p"
maxLoopCount := 30
fishingLoopCount := 15
advancedFishingDetection := false
advancedFishingThreshold := 25
fishingFailsafeTime := 31
azertyPathing := false
privateServerLink := ""

; Biome/biome item stuff
biomeDetect := false
prevBiome := "None"
currentBiome := "None"
strangeController := false
strangeControllerTime := 0
strangeControllerInterval := 1260000
strangeControllerLastRun := 0
biomeRandomizer := false
biomeRandomizerTime := 300000
biomeRandomizerInterval := 2160000
biomeRandomizerLastRun := 0
biomeSelector := false
selectedBiome := "Windy"
biomeSelectorTime := 1000
biomeSelectorInterval := 3660000
biomeSelectorLastRun := 0
autoWarp := false
displayRuntime := false

; Failsafes & timers
elapsed := 0
globalFailsafeTimer := 0
failsafeTime := 0
restartMacroFailsafe := false
restartMacroFailsafeTriggers := 0
triggerDelayGlobal := 10000
triggerDelayTrans := 20000
restartMacroFailsafeTime := 5
autoRejoin := false
disconnected := false
lastDisconnectLine := ""

; Auras
prevState := "None"
auraDetection := false
detectGlobal := false
detectTrans := false
autoUnequip := false
auraFilter := false
decideAuraClip := false
unequipAura := "Common"

; Webhook stuff
webhookURL := ""
webhookID := ""
clipWebhook := false
clipWebhookPing := false
activationMessage := false
biomeItemMessage := false
failsafeMessage := false
failsafeMessagePing := false
restartMacroFailsafePing := false
sentstoragefull := false
globalTranscendentPing  := false

; Auto craft
selectedItem := "Heavenly Potion"
useCelestial := false
useExotic := false
useBounded := false
useSpecialAura := false

; Misc
ClipType := "Nvidia: Alt + F10"
SkipType := "Warp Potion"
CloseCollectionType := "Click"
autoClicker := false

if (FileExist(fishSolSettingsFilePath)) {
    IniRead, tempMaxLoop, %fishSolSettingsFilePath%, Macro, maxLoopCount
    if (tempMaxLoop != "ERROR" && tempMaxLoop > 0)
    {
        maxLoopCount := tempMaxLoop
    }
    IniRead, tempFishingLoop, %fishSolSettingsFilePath%, Macro, fishingLoopCount
    if (tempFishingLoop != "ERROR" && tempFishingLoop > 0)
    {
        fishingLoopCount := tempFishingLoop
    }
    IniRead, tempAzerty, %fishSolSettingsFilePath%, Macro, azertyPathing
    if (tempAzerty != "ERROR")
    {
        azertyPathing := (tempAzerty = "true" || tempAzerty = "1")
    }
    IniRead, tempPrivateServer, %fishSolSettingsFilePath%, Macro, privateServerLink
    if (tempPrivateServer != "ERROR")
    {
        privateServerLink := tempPrivateServer
    }
    IniRead, tempAdvancedDetection, %fishSolSettingsFilePath%, Macro, advancedFishingDetection, "1"
    if (tempAdvancedDetection != "ERROR")
    {
        advancedFishingDetection := (tempAdvancedDetection = "true" || tempAdvancedDetection = "1")
    }
    IniRead, tempAutoUnequip, %fishSolSettingsFilePath%, Macro, autoUnequip
    if (tempAutoUnequip != "ERROR")
    {
        autoUnequip := (tempAutoUnequip = "true" || tempAutoUnequip = "1")
    }
    IniRead, tempAzerty, %fishSolSettingsFilePath%, Macro, azertyPathing
    if (tempAzerty != "ERROR")
    {
        azertyPathing := (tempAzerty = "true" || tempAzerty = "1")
    }
    IniRead, tempAdvancedThreshold, %fishSolSettingsFilePath%, Macro, advancedFishingThreshold
    if (tempAdvancedThreshold != "ERROR" && tempAdvancedThreshold >= 0 && tempAdvancedThreshold <= 40)
    {
        advancedFishingThreshold := tempAdvancedThreshold
    }
    IniRead, tempStrangeController, %fishSolSettingsFilePath%, Macro, strangeController
    if (tempStrangeController != "ERROR")
    {
        strangeController := (tempStrangeController = "true" || tempStrangeController = "1")
    }
    IniRead, tempBiomeRandomizer, %fishSolSettingsFilePath%, Macro, biomeRandomizer
    if (tempBiomeRandomizer != "ERROR")
    {
        biomeRandomizer := (tempBiomeRandomizer = "true" || tempBiomeRandomizer = "1")
    }
    IniRead, tempBiomeSelector, %fishSolSettingsFilePath%, Macro, biomeSelector
    if (tempBiomeSelector != "ERROR")
    {
        biomeSelector := (tempBiomeSelector = "true" || tempBiomeSelector = "1")
    }
    IniRead, tempSelectedBiome, %fishSolSettingsFilePath%, Macro, selectedBiome
    if (tempSelectedBiome != "ERROR")
    {
        selectedBiome := tempSelectedBiome
    }
    IniRead, tempWebhook, %fishSolSettingsFilePath%, Macro, webhookURL
    if (tempWebhook != "ERROR")
    {
        webhookURL := tempWebhook
    }
    IniRead, tempAuraDetection, %fishSolSettingsFilePath%, Macro, auraDetection
    if (tempAuraDetection != "ERROR")
        auraDetection := (tempAuraDetection = "true" || tempAuraDetection = "1")

    IniRead, tempGlobalTranscendentPing, %fishSolSettingsFilePath%, Macro, globalTranscendentPing
    if (tempGlobalTranscendentPing != "ERROR")
        globalTranscendentPing := (tempGlobalTranscendentPing = "true" || tempGlobalTranscendentPing = "1")

    IniRead, tempUseCelestial, %fishSolSettingsFilePath%, Macro, useCelestial
    if (tempUseCelestial != "ERROR")
        useCelestial := (tempUseCelestial = "true" || tempUseCelestial = "1")

    IniRead, tempUseExotic, %fishSolSettingsFilePath%, Macro, useExotic
    if (tempUseExotic != "ERROR")
        useExotic := (tempUseExotic = "true" || tempUseExotic = "1")

    IniRead, tempUseBounded, %fishSolSettingsFilePath%, Macro, useBounded
    if (tempUseBounded != "ERROR")
        useBounded := (tempUseBounded = "true" || tempUseBounded = "1")

    IniRead, tempAuraFilter, %fishSolSettingsFilePath%, Macro, auraFilter
    if (tempAuraFilter != "ERROR")
        auraFilter := (tempAuraFilter = "true" || tempAuraFilter = "1")

    IniRead, tempBiomeDetect, %fishSolSettingsFilePath%, Macro, biomeDetect
    if (tempBiomeDetect != "ERROR")
        biomeDetect := (tempBiomeDetect = "true" || tempBiomeDetect = "1")

    IniRead, tempRestartMacroFailsafe, %fishSolSettingsFilePath%, Macro, restartMacroFailsafe
    if (tempRestartMacroFailsafe != "ERROR")
        restartMacroFailsafe := (tempRestartMacroFailsafe = "true" || tempRestartMacroFailsafe = "1")

    IniRead, tempUseSpecialAura, %fishSolSettingsFilePath%, Macro, useSpecialAura
    if (tempUseSpecialAura != "ERROR")
        useSpecialAura := (tempUseSpecialAura = "true" || tempUseSpecialAura = "1")

    IniRead, tempAutoWarp, %fishSolSettingsFilePath%, Macro, autoWarp
    if (tempAutoWarp != "ERROR")
        autoWarp := (tempAutoWarp = "true" || tempAutoWarp = "1")

    IniRead, tempWebhookID, %fishSolSettingsFilePath%, Macro, webhookID
    if (tempWebhookID != "ERROR")
        webhookID := tempWebhookID

    IniRead, tempSelectedItem, %fishSolSettingsFilePath%, Macro, selectedItem
    if (tempSelectedItem != "ERROR")
        selectedItem := tempSelectedItem

    IniRead, tempAutoClicker, %fishSolSettingsFilePath%, Macro, autoClicker
    if (tempAutoClicker != "ERROR")
        autoClicker := (tempAutoClicker = "true" || tempAutoClicker = "1")

    IniRead, tempActivationMessage, %fishSolSettingsFilePath%, Macro, activationMessage
    if (tempActivationMessage != "ERROR")
        activationMessage := (tempActivationMessage = "true" || tempActivationMessage = "1")

    IniRead, tempBiomeItemMessage, %fishSolSettingsFilePath%, Macro, biomeItemMessage
    if (tempBiomeItemMessage != "ERROR")
        biomeItemMessage := (tempBiomeItemMessage = "true" || tempBiomeItemMessage = "1")

    IniRead, tempSkipType, %fishSolSettingsFilePath%, Macro, SkipType
    if (tempSkipType != "ERROR")
        SkipType := tempSkipType

    IniRead, tempClipType, %fishSolSettingsFilePath%, Macro, ClipType
    if (tempClipType != "ERROR")
        ClipType := tempClipType

    IniRead, tempCloseCollectionType, %fishSolSettingsFilePath%, Macro, CloseCollectionType
    if (tempCloseCollectionType != "ERROR")
        CloseCollectionType := tempCloseCollectionType

    IniRead, tempfailsafeMessage, %fishSolSettingsFilePath%, Macro, failsafeMessage
    if (tempfailsafeMessage != "ERROR")
        failsafeMessage := (tempfailsafeMessage = "true" || tempfailsafeMessage = "1")

    IniRead, tempfailsafeMessagePing, %fishSolSettingsFilePath%, Macro, failsafeMessagePing
    if (tempfailsafeMessagePing != "ERROR")
        failsafeMessagePing := (tempfailsafeMessagePing = "true" || tempfailsafeMessagePing = "1")

    IniRead, temprestartMacroFailsafePing, %fishSolSettingsFilePath%, Macro, restartMacroFailsafePing
    if (temprestartMacroFailsafePing != "ERROR")
        restartMacroFailsafePing := (temprestartMacroFailsafePing = "true" || temprestartMacroFailsafePing = "1")

    IniRead, tempDisplayRuntime, %fishSolSettingsFilePath%, Macro, displayRuntime
    if (tempDisplayRuntime != "ERROR")
        displayRuntime := (tempDisplayRuntime = "true" || tempDisplayRuntime = "1")

    IniRead, tempRejoinMacroFailsafe, %fishSolSettingsFilePath%, Macro, rejoinMacroFailsafe
    if (tempRejoinMacroFailsafe != "ERROR")
        tempRejoinMacroFailsafe := (tempRejoinMacroFailsafe = "true" || tempRejoinMacroFailsafe = "1")

    IniRead, tempRestartMacroFailsafeTime, %fishSolSettingsFilePath%, Macro, restartMacroFailsafeTime
    if (tempRestartMacroFailsafeTime != "ERROR" && tempRestartMacroFailsafeTime > 0)
        restartMacroFailsafeTime := tempRestartMacroFailsafeTime

    IniRead, tempAutoRejoin, %fishSolSettingsFilePath%, Macro, autoRejoin
    if (tempAutoRejoin != "ERROR")
        autoRejoin := (tempAutoRejoin = "true" || tempAutoRejoin = "1")

    IniRead, tempUnequipAura, %fishSolSettingsFilePath%, Macro, unequipAura
    if (tempUnequipAura != "ERROR")
    {
        unequipAura := tempUnequipAura
    }

    for i, aura in AuraListOrder {
        IniRead, savedVal, %fishSolSettingsFilePath%, EnabledAuras, %aura%, 1
        EnabledAuras[aura] := savedVal
    }
    for i, aura in AuraListTransOrder {
        IniRead, savedVal, %fishSolSettingsFilePath%, EnabledAuras, %aura%, 1
        EnabledAuras[aura] := savedVal
    }
}

ifReplayPlugin := FileExist(A_ScriptDir "\plugins\AuraReplay.ahk")

if (FileExist(fishSolSettingsFilePath) && (ifReplayPlugin)) {
    IniRead, tempDetectGlobal, %fishSolSettingsFilePath%, Macro, detectGlobal
    if (tempDetectGlobal != "ERROR")
        detectGlobal := (tempDetectGlobal = "true" || tempDetectGlobal = "1")

    IniRead, tempDetectTrans, %fishSolSettingsFilePath%, Macro, detectTrans
    if (tempDetectTrans != "ERROR")
        detectTrans := (tempDetectTrans = "true" || tempDetectTrans = "1")

    IniRead, tempClipWebhook, %fishSolSettingsFilePath%, Macro, clipWebhook
    if (tempClipWebhook != "ERROR")
        clipWebhook := (tempClipWebhook = "true" || tempClipWebhook = "1")

    IniRead, tempClipWebhookPing, %fishSolSettingsFilePath%, Macro, clipWebhookPing
    if (tempClipWebhookPing != "ERROR")
        clipWebhookPing := (tempClipWebhookPing = "true" || tempClipWebhookPing = "1")
}


Devs := [{dev_name:"ivelchampion249"
         , dev_role:"Original Creator"
         , dev_discord:"Youtube"
         , dev_img: A_ScriptDir . "\img\Ivel.png"
         , dev_link:"https://www.youtube.com/@ivelchampion"}
       ,{dev_name:"cresqnt"
         , dev_role:"Frontend Developer"
         , dev_discord:"Website"
         , dev_img: A_ScriptDir . "\img\cresqnt.png"
         , dev_link:"https://cresqnt.com"
         , dev_website:"https://cresqnt.com"}
       ,{dev_name:"Nadir Rift"
         , dev_role:"General Programmer"
         , dev_discord:"Twitch"
         , dev_img: A_ScriptDir . "\img\nadir.png"
         , dev_link:"https://www.twitch.tv/nadirrift"
         , dev_egg:"Bonk"}
       ,{dev_name:"Maxstellar/purestellenium"
        , dev_role:"Lead Developer"
        , dev_discord:"Github"
        , dev_img: A_ScriptDir . "\img\maxstellar.png"
        , dev_link:"https://github.com/purestellenium"
        , dev_website:""}
       ,{dev_name:"aery"
        , dev_role:"Editor"
        , dev_discord:""
        , dev_img: A_ScriptDir . "\img\aery.png"
        , dev_link:""
        , dev_website:""}]

Randomised_DevOrder := "1|2|3|4|5"
Sort, Randomised_DevOrder, Random D|

Randomised_DevOrder := StrSplit(Randomised_DevOrder, "|")
loop % Devs.Length()
{
    dev%A_Index%_name         := Devs[Randomised_DevOrder[A_INDEX]].dev_name
    dev%A_Index%_role         := Devs[Randomised_DevOrder[A_INDEX]].dev_role
    dev%A_Index%_discord      := Devs[Randomised_DevOrder[A_INDEX]].dev_discord
    dev%A_Index%_img          := Devs[Randomised_DevOrder[A_INDEX]].dev_img
    dev%A_Index%_link         := Devs[Randomised_DevOrder[A_INDEX]].dev_link
    dev%A_Index%_egg_label    := ""
    dev%A_Index%_egg_variable := ""
    dev%A_Index%_website      := ""
    if Devs[Randomised_DevOrder[A_INDEX]].dev_website != ""
        dev%A_Index%_website    := Devs[Randomised_DevOrder[A_INDEX]].dev_website
    if Devs[Randomised_DevOrder[A_Index]].dev_egg != ""
    {
        dev%A_Index%_egg_label    := "g"Devs[Randomised_DevOrder[A_INDEX]].dev_egg
        dev%A_Index%_egg_variable := "vIMG_"Devs[Randomised_DevOrder[A_INDEX]].dev_egg
    }
}

Gui, Color, 0B0F1A
Gui, Margin, 0, 0

Gui, Font, s17 cWhite Bold, Segoe UI
Gui, Add, Text, x0 y8 w600 h45 Center BackgroundTrans c0xFFAA00, Aery's fishSol V2-1
Gui, Font, s10 cWhite Normal Bold

tabNames := ["Main", "Misc", "Links", "Auras"]
if (ifReplayPlugin)
    tabNames.Push("Replay")
tabNames.Push("Credits", "Extra")
tabList := ""
for i, n in tabNames
    tabList .= (i > 1 ? "|" : "") . n

;tabW := 560 // tabNames.Length()
tabW := 605 // tabNames.Length()
Loop % tabNames.Length() {
    n := tabNames[A_Index]
    tx := 0 + (A_Index - 1) * tabW
    col := (A_Index = 1) ? "FFAA00" : "8892A6"
    barCol := (A_Index = 1) ? "FFAA00" : "131A2B"
    Gui, Font, s10 c%col% Bold, Segoe UI
    Gui, Add, Text, x%tx% y45 w%tabW% h25 Center +0x200 BackgroundTrans gTabClick vTabBtn_%n%, %n%
    Gui, Add, Progress, x%tx% y80 w%tabW% h2 Background131A2B c%barCol% -Theme Disabled vTabBar_%n%, 100
}


Gui, Add, Tab, -Theme -Border x-500 y44 w10000 h10000 c0B0F1A vMainTabs, %tabList%

Gui, Tab, Main
Gui, Add, Progress, x20 y92 w200 h120 Background131A2B -Theme Disabled
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y101 w170 h20 BackgroundTrans, Control Panel
Gui, Add, Text, x35 y124 w55 h20 BackgroundTrans, Status:
Gui, Font, s10 c0xFF4444 Bold, Segoe UI
Gui, Add, Text, x92 y124 w115 h20 BackgroundTrans vStatusText, Stopped
Gui, Font, s12 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y150 w80 h34 Center +0x200 Background00C26E gStartScript vStartBtn, Start
Gui, Add, Text, x125 y150 w80 h34 Center +0x200 BackgroundB3303A gStopScript vStopBtn, Stop
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x35 y192 w170 h14 BackgroundTrans, Resolution: 1080p

Gui, Add, Progress, x235 y92 w345 h120 Background131A2B -Theme Disabled
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x250 y104 w200 h20 BackgroundTrans, Restart Macro Failsafe
Gui, Add, Text, x495 y100 w70 h26 Center +0x200 Background1B2438 gToggleRestartMacroFailsafe vRestartMacroFailsafeBtn, Toggle
Gui, Font, s10 c0xFF4444 Bold, Segoe UI
Gui, Add, Text, x455 y104 w35 h20 Right BackgroundTrans vRestartMacroFailsafeStatus, OFF
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x250 y132 w315 h60 BackgroundTrans vSpecialMinuteText, (During Macro) Automatically restarts the macro if nothing happens for %restartMacroFailsafeTime% minutes. Before restarting, it skips the remaining fishing loops and sells all your fish.
Gui, Font, s11 cWhite Bold, Segoe UI
Gui, Add, Text, x250 y180 w140 h28 Center +0x200 Background2A4B8D gOpenRestartMacroOptions, Options

Gui, Add, Progress, x20 y220 w560 h130 Background131A2B -Theme Disabled
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y229 w530 h20 BackgroundTrans, Loop Count Settings
Gui, Add, Text, x35 y254 w150 h20 BackgroundTrans, Fishing Loop Count:
Gui, Add, Text, x35 y284 w150 h20 BackgroundTrans, Sell Loop Count:
Gui, Add, Text, x35 y314 w100 h20 BackgroundTrans, Pathing Mode:
Gui, Font, s10 cBlack Bold, Segoe UI
Gui, Add, Edit, x190 y250 w60 h26 -E0x200 +Border BackgroundWhite Number vMaxLoopInput gUpdateLoopCount, %maxLoopCount%
Gui, Add, Edit, x190 y280 w60 h26 -E0x200 +Border BackgroundWhite Number vFishingLoopInput gUpdateLoopCount, %fishingLoopCount%
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x262 y256 w310 h16 BackgroundTrans, (How many times to fish before selling. Default: 30)
Gui, Add, Text, x262 y286 w310 h16 BackgroundTrans, (There are 56 fish in the game. Default: 15)
Gui, Font, s11 cFFAA00 Bold, Segoe UI
Gui, Add, Text, x140 y313 w140 h22 BackgroundTrans, VIP Pathing
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x300 y314 w150 h20 BackgroundTrans, AZERTY Pathing:
Gui, Add, Text, x495 y310 w70 h26 Center +0x200 Background1B2438 gToggleAzertyPathing vAzertyPathingBtn, Toggle
Gui, Font, s10 c0xFF4444 Bold, Segoe UI
Gui, Add, Text, x455 y314 w35 h20 Right BackgroundTrans vAzertyPathingStatus, OFF

Gui, Add, Progress, x20 y360 w210 h130 Background131A2B -Theme Disabled
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y397 w180 h20 BackgroundTrans, Hotkeys
Gui, Font, s9 cFFAA00 Bold, Segoe UI
Gui, Add, Text, x35 y369 w180 h50 BackgroundTrans, Roblox MUST be in fullscreen mode
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x35 y416 w180 h68 BackgroundTrans, F1 = Start Macro`nF2 = Start AutoCraft`nF3 = Stop Macro / AutoCraft`nF4 = Stop Aura Webhook or Clip`nF6 = Join Private Server Link

Gui, Add, Progress, x20 y498 w210 h52 Background131A2B -Theme Disabled
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y507 w180 h20 BackgroundTrans, How to Close Collection
Gui, Font, s10 cBlack Bold, Segoe UI
Gui, Add, DropDownList, x35 y527 w180 vCloseCollectionVersion gCloseCollectionType, \ Key/UI Navigation|Click
GuiControl, ChooseString, CloseCollectionVersion, %closeCollectionType%

Gui, Add, Progress, x240 y360 w340 h190 Background131A2B -Theme Disabled
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x255 y369 w310 h20 BackgroundTrans, Advanced Fishing Detection
Gui, Add, Text, x255 y392 w75 h20 BackgroundTrans, Enabled
Gui, Add, Text, x375 y388 w70 h26 Center +0x200 Background1B2438 gToggleAdvancedFishingDetection vAdvancedFishingDetectionBtn, Toggle
Gui, Font, s10 c0xFF4444 Bold, Segoe UI
Gui, Add, Text, x335 y392 w35 h20 Right BackgroundTrans vAdvancedFishingDetectionStatus, OFF
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x452 y392 w50 h20 BackgroundTrans, Pixels:
Gui, Font, s10 cBlack Bold, Segoe UI
Gui, Add, Edit, x505 y388 w60 h26 -E0x200 +Border BackgroundWhite Number vAdvancedThresholdInput gUpdateAdvancedThreshold, %advancedFishingThreshold%
Gui, Font, s9 cWhite Bold, Segoe UI
Gui, Add, Text, x255 y424 w200 h16 BackgroundTrans, Advanced Detection Threshold
Gui, Font, s9 c0xFF4444 Bold, Segoe UI
Gui, Add, Text, x455 y424 w110 h16 BackgroundTrans, Max: 40 Pixels
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x255 y444 w310 h28 BackgroundTrans, Customize how many pixels are left in the fishing range before clicking.
Gui, Add, Text, x255 y480 w310 h40 BackgroundTrans, Advanced Fishing Detection uses a system that clicks slightly before the bar exits the fish range, making the catch rate higher than ever.
Gui, Font, s9 c00D4FF Bold, Segoe UI
Gui, Add, Text, x255 y526 w310 h16 BackgroundTrans, [ Recommended For Lower End Devices ]

Gui, Tab, Misc

Gui, Add, Progress, x20 y92 w270 h185 Background131A2B -Theme Disabled
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y104 w125 h20 BackgroundTrans, Auto-Unequip
Gui, Add, Text, x205 y100 w70 h26 Center +0x200 Background1B2438 gToggleAutoUnequip vAutoUnequipBtn, Toggle
Gui, Font, s10 c0xFF4444 Bold, Segoe UI
Gui, Add, Text, x165 y104 w35 h20 Right BackgroundTrans vAutoUnequipStatus, OFF
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x35 y132 w240 h48 BackgroundTrans, Automatically unequip rolled auras when an aura is equipped. Prevents lag and possible macro issues.

Gui, Font, s9 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y174 w125 h20 BackgroundTrans, Use Specfic Aura
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x205 y170 w70 h26 Center +0x200 Background1B2438 gToggleUseSpecialAura vUseSpecialAuraBtn, Toggle
Gui, Font, s10 c0xFF4444 Bold, Segoe UI
Gui, Add, Text, x165 y174 w35 h20 Right BackgroundTrans vUseSpecialAuraStatus, OFF
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x35 y200 w240 h50 BackgroundTrans vAuraText, Types "%unequipAura%" into your aura storage to equip and unequip rather than using the first aura in your storage.
Gui, Font, s9 cBlack Bold, Segoe UI
Gui, Add, Edit, x35 y245 w200 h24 -E0x200 +Border BackgroundWhite vUnequipAuraInput gUpdateUnequipAura, %unequipAura%

Gui, Add, Progress, x20 y285 w270 h255 Background131A2B -Theme Disabled
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y294 w240 h20 BackgroundTrans, Biome Devices
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x35 y310 w240 h40 BackgroundTrans, (During Macro) Toggle which biome devices you want the macro to use (Strange Controller, Biome Randomizer, Biome Selector)

Gui, Font, s9 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y362 w125 h20 BackgroundTrans, Strange Controller
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x205 y358 w70 h26 Center +0x200 Background1B2438 gToggleStrangeController vStrangeControllerBtn, Toggle
Gui, Font, s10 c0xFF4444 Bold, Segoe UI
Gui, Add, Text, x165 y362 w35 h20 Right BackgroundTrans vStrangeControllerStatus, OFF
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x35 y376 w240 h14 BackgroundTrans, Uses every 21 minutes

Gui, Font, s9 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y408 w125 h20 BackgroundTrans, Biome Randomizer
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x205 y404 w70 h26 Center +0x200 Background1B2438 gToggleBiomeRandomizer vBiomeRandomizerBtn, Toggle
Gui, Font, s10 c0xFF4444 Bold, Segoe UI
Gui, Add, Text, x165 y408 w35 h20 Right BackgroundTrans vBiomeRandomizerStatus, OFF
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x35 y422 w240 h14 BackgroundTrans, Uses every 36 minutes

Gui, Font, s9 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y454 w125 h20 BackgroundTrans, Biome Selector
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x205 y450 w70 h26 Center +0x200 Background1B2438 gToggleBiomeSelector vBiomeSelectorBtn, Toggle
Gui, Font, s10 c0xFF4444 Bold, Segoe UI
Gui, Add, Text, x165 y454 w35 h20 Right BackgroundTrans vBiomeSelectorStatus, OFF
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x35 y468 w240 h14 BackgroundTrans, Uses every 61 minutes.
Gui, Font, s10 cBlack Bold, Segoe UI
Gui, Add, DropDownList, x35 y488 w120 vSelectedBiome gUpdateSelectedBiome, Windy|Snowy|Rainy|Heaven|Hell|Starfall|Corruption|SandStorm|Null

Gui, Add, Progress, x310 y92 w270 h135 Background131A2B -Theme Disabled
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x325 y104 w125 h20 BackgroundTrans, Auto Use Skips
Gui, Add, Text, x495 y100 w70 h26 Center +0x200 Background1B2438 gToggleAutoWarp vAutoWarpBtn, Toggle
Gui, Font, s10 c0xFF4444 Bold, Segoe UI
Gui, Add, Text, x455 y104 w35 h20 Right BackgroundTrans vAutoWarpStatus, OFF
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x325 y132 w240 h48 BackgroundTrans, (During Macro) Automatically detects if you are in Cyberspace and uses a Transcendent Potion or Warp Potion.
Gui, Font, s9 cWhite Bold, Segoe UI
Gui, Add, Text, x325 y194 w90 h20 BackgroundTrans, Potion Type:
Gui, Font, s10 cBlack Bold, Segoe UI
Gui, Add, DropDownList, x410 y190 w155 vSkipPotionType gskipType, Warp Potion|Transcendent Potion
GuiControl, ChooseString, SkipPotionType, %skipType%

Gui, Tab, Auras

Gui, Add, Progress, x20 y92 w560 h90 Background131A2B -Theme Disabled
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y104 w415 h20 BackgroundTrans, Aura Detection
Gui, Add, Text, x495 y100 w70 h26 Center +0x200 Background1B2438 gToggleAuraDetection vAuraDetectionBtn, Toggle
Gui, Font, s10 c0xFF4444 Bold, Segoe UI
Gui, Add, Text, x455 y104 w35 h20 Right BackgroundTrans vAuraDetectionStatus, OFF
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x35 y132 w530 h40 BackgroundTrans, Detects the most recent aura equipped and sends a webhook (requires a Webhook URL). To enable being pinged for equipping a global/transcendent, enable Aura Detection Ping in Webhook Options.


Gui, Add, Progress, x20 y190 w560 h120 Background131A2B -Theme Disabled
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y202 w415 h20 BackgroundTrans, Aura Filter
Gui, Add, Text, x495 y198 w70 h26 Center +0x200 Background1B2438 gToggleAuraFilter vAuraFilterBtn, Toggle
Gui, Font, s10 c0xFF4444 Bold, Segoe UI
Gui, Add, Text, x455 y202 w35 h20 Right BackgroundTrans vAuraFilterStatus, OFF
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x35 y230 w530 h40 BackgroundTrans, Enables Aura Filter. With Aura Filter enabled, only the globals that are toggled in the Aura Filter will be sent a webhook/clip for. Transcendents or Event Auras are not affected by the Aura Filter.
Gui, Font, s11 cWhite Bold, Segoe UI
Gui, Add, Text, x30 y265 w255 h38 Center +0x200 Background2A4B8D gOpenAuraFilter, Open Aura Filter

Gui, Font, s11 cWhite Bold, Segoe UI
Gui, Add, Progress, x20 y314 w276 h51 Center Background131A2B Disabled
Gui, Add, Text, x30 y321 w255 h38 Center +0x200 Background2A4B8D gDownloadAuras, Download Aura List

Gui, Font, s11 cWhite Bold, Segoe UI
Gui, Add, Progress, x300 y314 w280 h51 Center Background131A2B Disabled
Gui, Add, Text, x310 y321 w255 h38 Center +0x200 Background2A4B8D gOpenAuras, Open Aura List

Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x30 y370 w251 h140 BackgroundTrans, Downloads the aura list from Auralist.ini on the GitHub Page. The auras in the aura list will be considered "globals" or "transcendents"

if (ifReplayPlugin) {
    Gui, Tab, Replay

    Gui, Add, Progress, x20 y92 w560 h56 Background131A2B -Theme Disabled
    Gui, Font, s14 cFFAA00 Bold, Segoe UI
    Gui, Add, Text, x35 y104 w250 h30 BackgroundTrans, Aura Replay
    Gui, Font, s10 cWhite Bold, Segoe UI
    Gui, Add, Text, x330 y110 w90 h20 BackgroundTrans, Clip Type:
    Gui, Font, s10 cBlack Bold, Segoe UI
    Gui, Add, DropDownList, x420 y106 w145 vClipVersion gclipType, Nvidia: Alt + F10|Discord: Alt + C
    GuiControl, ChooseString, ClipVersion, %clipType%

    Gui, Add, Progress, x20 y156 w560 h90 Background131A2B -Theme Disabled
    Gui, Font, s10 cWhite Bold, Segoe UI
    Gui, Add, Text, x35 y168 w415 h20 BackgroundTrans, Clip Globals
    Gui, Add, Text, x495 y164 w70 h26 Center +0x200 Background1B2438 gToggleDetectGlobal vDetectGlobalBtn, Toggle
    Gui, Font, s10 c0xFF4444 Bold, Segoe UI
    Gui, Add, Text, x455 y168 w35 h20 Right BackgroundTrans vDetectGlobalStatus, OFF
    Gui, Font, s8 c8892A6 Normal, Segoe UI
    Gui, Add, Text, x35 y196 w530 h40 BackgroundTrans, Automatically clips with Nvidia's Instant Replay when detecting a Global has been equipped. (Works for Biome Native Globals and Limbo Globals)

    Gui, Add, Progress, x20 y254 w560 h90 Background131A2B -Theme Disabled
    Gui, Font, s10 cWhite Bold, Segoe UI
    Gui, Add, Text, x35 y266 w415 h20 BackgroundTrans, Clip Transcendents
    Gui, Add, Text, x495 y262 w70 h26 Center +0x200 Background1B2438 gToggleDetectTrans vDetectTransBtn, Toggle
    Gui, Font, s10 c0xFF4444 Bold, Segoe UI
    Gui, Add, Text, x455 y266 w35 h20 Right BackgroundTrans vDetectTransStatus, OFF
    Gui, Font, s8 c8892A6 Normal, Segoe UI
    Gui, Add, Text, x35 y294 w530 h40 BackgroundTrans, Automatically clips with Nvidia's Instant Replay when detecting a Transcendent has been equipped. Also gives a special webhook!

    Gui, Font, s11 cWhite Bold, Segoe UI
    Gui, Add, Progress, x180 y350 w241 h49 Center Background131A2B Disabled
    Gui, Add, Text, x190 y356 w220 h38 Center +0x200 Background2A4B8D gOpenNvidiaNotes, Clipping Tutorial
}

Gui, Tab, Links



Gui, Add, Progress, x20 y92 w560 h88 Background131A2B -Theme Disabled
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y100 w300 h20 BackgroundTrans, Private Server Link
Gui, Font, s10 cBlack Bold, Segoe UI
Gui, Add, Edit, x35 y123 w530 h26 -E0x200 +Border BackgroundWhite vPrivateServerInput gUpdatePrivateServer, %privateServerLink%
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x35 y155 w530 h16 BackgroundTrans, Paste your Roblox Private Server link here.

Gui, Add, Progress, x20 y188 w560 h88 Background131A2B -Theme Disabled
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y196 w300 h20 BackgroundTrans, Discord Webhook URL
Gui, Font, s10 cBlack Bold, Segoe UI
Gui, Add, Edit, x35 y219 w530 h26 -E0x200 +Border BackgroundWhite vWebhookInput gUpdateWebhook, %webhookURL%
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x35 y251 w530 h16 BackgroundTrans, Paste your Discord Webhook URL here to be notified of actions happening in real time.
Gui, Font, s8 cWhite Bold, Segoe UI
Gui, Add, Text, x495 y251 w530 h16 BackgroundTrans gTestWebhook, Test Webhook
Gui, Add, Progress, x20 y284 w560 h88 Background131A2B -Theme Disabled
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y292 w300 h20 BackgroundTrans, Discord User ID
Gui, Font, s10 cBlack Bold, Segoe UI
Gui, Add, Edit, x35 y315 w530 h26 -E0x200 +Border Number BackgroundWhite vUserIDInput gUpdateUserID, %webhookID%
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x35 y347 w530 h16 BackgroundTrans, Paste your Discord User ID here to be pinged of actions happening in real time.

Gui, Add, Progress, x20 y380 w560 h80 Background131A2B -Theme Disabled
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y392 w415 h20 BackgroundTrans, Biome Detection
Gui, Add, Text, x495 y388 w70 h26 Center +0x200 Background1B2438 gToggleBiomeDetect vBiomeDetectBtn, Toggle
Gui, Font, s10 c0xFF4444 Bold, Segoe UI
Gui, Add, Text, x455 y392 w35 h20 Right BackgroundTrans vBiomeDetectStatus, OFF
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x35 y420 w530 h32 BackgroundTrans, (During Macro) Detects your current biome and sends a webhook. Mentions everyone when a Glitch, Dreamspace, or Cyberspace is detected. Only detects when you are macroing.

Gui, Font, s11 cWhite Bold, Segoe UI
; background for webhook optios button
Gui, Add, Progress, x20 y464 w276 h51 Center Background131A2B Disabled
Gui, Add, Text, x30 y470 w255 h40 Center +0x200 Background2A4B8D gOpenWebhookList, Webhook Options
; background for clear roblox logs button
Gui, Add, Progress, x300 y465 w279 h51 Center Background131A2B Disabled
Gui, Add, Text, x315 y470 w255 h40 Center +0x200 Background1B2438 gClearLogs, Clear Roblox Logs

Gui, Tab, Credits

Gui, Font, s10 cWhite Normal
Gui, Add, Picture, x50 y100 w50 h50 %dev1_egg_label% %dev1_egg_variable%, %dev1_img%
Gui, Font, s11 cWhite Normal Bold
if (dev1_website != "") {
    Gui, Add, Text, x110 y105 w200 h20 BackgroundTrans c0x0088FF gDev1NameClick, %dev1_name%
} else {
    Gui, Add, Text, x110 y105 w200 h20 BackgroundTrans c0x00DD00, %dev1_name%
}
Gui, Font, s9 c0xCCCCCC Normal
Gui, Add, Text, x110 y125 w200 h15 BackgroundTrans, %dev1_role%
Gui, Font, s9 c0xCCCCCC Normal Underline
Gui, Add, Text, x110 y140 w200 h15 BackgroundTrans c0x0088FF gDev1LinkClick, %dev1_discord%
Gui, Font, s11 cWhite Normal Bold
Gui, Add, Picture, x50 y165 w50 h50 %dev2_egg_label% %dev2_egg_variable%, %dev2_img%
if (dev2_website != "") {
    Gui, Add, Text, x110 y170 w200 h20 BackgroundTrans c0x0088FF gdev2NameClick, %dev2_name%
} else {
    Gui, Add, Text, x110 y170 w200 h20 BackgroundTrans c0x00DD00, %dev2_name%
}
Gui, Font, s9 c0xCCCCCC Normal
Gui, Add, Text, x110 y190 w200 h15 BackgroundTrans, %dev2_role%
Gui, Font, s9 c0xCCCCCC Normal Underline
Gui, Add, Text, x110 y205 w200 h15 BackgroundTrans c0x0088FF gdev2LinkClick, %dev2_discord%
Gui, Add, Picture, x50 y230 w50 h50 %dev3_egg_label% %dev3_egg_variable%, %dev3_img%
Gui, Font, s11 cWhite Normal Bold
if (dev3_website != "") {
    Gui, Add, Text, x110 y235 w200 h20 BackgroundTrans c0x0088FF gDev3NameClick, %dev3_name%
} else {
    Gui, Add, Text, x110 y235 w200 h20 BackgroundTrans c0x00DD00, %dev3_name%
}
Gui, Font, s9 c0xCCCCCC Normal
Gui, Add, Text, x110 y255 w200 h15 BackgroundTrans, %dev3_role%
Gui, Font, s9 c0xCCCCCC Normal Underline
Gui, Add, Text, x110 y270 w200 h15 BackgroundTrans c0x0088FF gDev3LinkClick, %dev3_discord%
Gui, Add, Picture, x490 y230 w50 h50 %dev4_egg_label% %dev4_egg_variable%, %dev4_img%
Gui, Font, s11 cWhite Normal Bold
if (dev4_website != "") {
    Gui, Add, Text, x280 y235 w200 h20 BackgroundTrans c0x0088FF 0x202 gDev4NameClick, %dev4_name%
} else {
    Gui, Add, Text, x280 y235 w200 h20 BackgroundTrans c0x00DD00 0x202, %dev4_name%
}
Gui, Font, s9 c0xCCCCCC Normal
Gui, Add, Text, x280 y255 w200 h15 BackgroundTrans 0x202, %dev4_role%
Gui, Font, s9 c0xCCCCCC Normal Underline
Gui, Add, Text, x280 y270 w200 h15 BackgroundTrans c0x0088FF gDev4LinkClick 0x202, %dev4_discord%
Gui, Font, s8 c0x888888
Gui, Add, Text, x50 y295 w480 h1 0x10 BackgroundTrans
Gui, Font, s8 c0x888888
Gui, Add, Text, x50 y295 w480 h1 0x10 BackgroundTrans
Gui, Font, s11 cWhite Normal Bold
if (dev5_website != "") {
    Gui, Add, Text, x280 y170 w200 h20 BackgroundTrans c0x0088FF 0x202 gDev5NameClick, %dev5_name%
} else {
    Gui, Add, Text, x280 y170 w200 h20 BackgroundTrans c0x00DD00 0x202, %dev5_name%
}
Gui, Font, s9 c0xCCCCCC Normal
Gui, Add, Text, x280 y190 w200 h15 BackgroundTrans 0x202, %dev5_role%
Gui, Font, s9 c0xCCCCCC Normal Underline
Gui, Add, Text, x280 y205 w200 h15 BackgroundTrans c0x0088FF gDev5LinkClick 0x202, %dev5_discord%
Gui, Add, Picture, x490 y170 w50 h50 %dev5_egg_label% %dev5_egg_variable%, %dev5_img%
Gui, Font, s8 c0x888888
Gui, Font, s11 cWhite Normal Bold

ChangelogURL := "https://raw.githubusercontent.com/knowaery/Aery-s-fishSol/main/Changelog.txt"

Http := ComObjCreate("WinHttp.WinHttpRequest.5.1")
try Http.Open("GET", ChangelogURL, false)
try Http.Send()

changelogContent := Http.ResponseText

; change
Gui, Font, s13 cWhite Bold
Gui, Add, Text, x50 y305 w2000 h25 BackgroundTrans, Changelog:
Gui, Font, s9 c0xCCCCCC Normal
Gui, Add, Edit, x50 y340 w480 h135 vChangelogt -Wrap +ReadOnly +VScroll -WantReturn -E0x200 Background0x2D2D2D c0xCCCCCC, %changelogContent%

Gui, Font, s8 c0x888888
Gui, Add, Text, x50 y490 w480 h1 0x10 BackgroundTrans

Gui, Font, s8 c0xCCCCCC Normal
Gui, Add, Text, x50 y492 w500 h15 BackgroundTrans, Happy Holidays!
;Gui, Add, Text, x300 y495 w500 h15 BackgroundTrans, If you need help, message me on discord. (knowaery)
Gui, Add, Text, x50 y505 w505 h15 BackgroundTrans c0x0088FF gReleasesClick +0x200, https://github.com/knowaery/Aery-s-Fishsol

Gui, Tab, Extra

Gui, Add, Progress, x20 y92 w560 h238 Background131A2B -Theme Disabled
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y101 w530 h20 BackgroundTrans, Auto Craft
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x35 y118 w530 h30 BackgroundTrans, Auto Craft, MUST be in Stella's Cauldron's UI. Automatically adds the necessary potions/auras to the potion you want to craft. Toggling the auras below enables the macro to use Add Everything for those potions.
Gui, Font, s10 cBlack Bold, Segoe UI
Gui, Add, DropDownList, x35 y162 w200 vAutoCraft gSelectItem, Heavenly Potion|Bound Potion|Jewelry Potion|Zombie Potion|Rage Potion|Diver Potion
GuiControl, ChooseString, AutoCraft, %selectedItem%
Gui, Font, s12 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y198 w95 h34 Center +0x200 Background00C26E gStartAutoCraft vStartAutoCraftBtn, Start
Gui, Add, Text, x140 y198 w95 h34 Center +0x200 BackgroundB3303A gStopScript vStopAutoCraftBtn, Stop
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x35 y242 w200 h16 BackgroundTrans, F2 = Start  |  F3 = Stop

Gui, Add, Progress, x250 y160 w315 h92 Background1B2438 -Theme Disabled
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x265 y169 w285 h20 BackgroundTrans, Heavenly Potion
Gui, Add, Text, x483 y192 w70 h26 Center +0x200 Background131A2B gToggleUseCelestial vUseCelestialBtn, Toggle
Gui, Add, Text, x483 y222 w70 h26 Center +0x200 Background131A2B gToggleUseExotic vUseExoticBtn, Toggle
Gui, Font, s10 c0xFF4444 Bold, Segoe UI
Gui, Add, Text, x443 y196 w35 h20 Right BackgroundTrans vUseCelestialStatus, OFF
Gui, Add, Text, x443 y226 w35 h20 Right BackgroundTrans vUseExoticStatus, OFF
Gui, Font, s9 cCCCCCC Normal, Segoe UI
Gui, Add, Text, x262 y196 w28 h20 BackgroundTrans, Add
Gui, Add, Text, x262 y226 w28 h20 BackgroundTrans, Add
Gui, Font, s9 c9B8CFF Bold, Trajan Pro
Gui, Add, Text, x290 y196 w120 h20 BackgroundTrans, Celestial:
Gui, Font, s10 cWhite Normal, Trajan Pro
Gui, Add, Text, vExoticText x290 y224.5 w120 h20 BackgroundTrans, Exotic:
SetTimer, RainbowText, 50

Gui, Add, Progress, x250 y258 w315 h64 Background1B2438 -Theme Disabled
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x265 y267 w285 h20 BackgroundTrans, Bound Potion
Gui, Add, Text, x483 y288 w70 h26 Center +0x200 Background131A2B gToggleUseBounded vUseBoundedBtn, Toggle
Gui, Font, s10 c0xFF4444 Bold, Segoe UI
Gui, Add, Text, x443 y292 w35 h20 Right BackgroundTrans vUseBoundedStatus, OFF
Gui, Font, s9 cCCCCCC Normal, Segoe UI
Gui, Add, Text, x262 y292 w28 h20 BackgroundTrans, Add
Gui, Font, s9 c1559C9 Bold, Trajan Pro
Gui, Add, Text, x290 y292 w120 h20 BackgroundTrans, Bounded:

Gui, Add, Progress, x20 y338 w560 h90 Background131A2B -Theme Disabled
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y347 w530 h20 BackgroundTrans, Auto-Clicker
Gui, Font, s8 c8892A6 Normal, Segoe UI
Gui, Add, Text, x35 y362 w400 h16 BackgroundTrans, Automatically clicks after the set amount of seconds.
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x35 y392 w90 h20 BackgroundTrans, Delay (sec):
Gui, Font, s10 cBlack Bold, Segoe UI
Gui, Add, Edit, x125 y391 w60 h23 -E0x200 +Border BackgroundWhite vAutoClickDelay, 60
Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Text, x215 y388 w80 h28 Center +0x200 Background00C26E gStartAutoClicker vAutoClickStart, Start
Gui, Add, Text, x305 y388 w80 h28 Center +0x200 Disabled BackgroundB3303A gStopAutoClicker vAutoClickStop, Stop
Gui, Font, s10 c0xFF4444 Bold, Segoe UI
Gui, Add, Text, x400 y392 w60 h20 BackgroundTrans vAutoClickerStatus, OFF

Gui, Show, w600 h570, Aery's fishSol V2-1

UpdateStatus(initialToggle, convert) {
    GuiControl,, %initialToggle%, % convert ? "ON" : "OFF"
    GuiControl, % (convert ? "+c0x00DD00" : "+c0xFF4444"), %initialToggle%
}

; fishing/macro related
UpdateStatus("AdvancedFishingDetectionStatus", advancedFishingDetection)
UpdateStatus("AzertyPathingStatus", azertyPathing)
UpdateStatus("RestartMacroFailsafeStatus", restartMacroFailsafe)
UpdateStatus("RejoinMacroFailsafeStatus", rejoinMacroFailsafe)
UpdateStatus("AutoRejoinStatus", autoRejoin)

; unequip related
if (autoUnequip && !auraDetection) {
    TrayTip, Please turn on Aura Detection!, Auras Tab -> Aura Detection
    autoUnequip := false
}
UpdateStatus("AutoUnequipStatus", autoUnequip)
if (autoUnequip && !auraDetection) {
    TrayTip, Please turn on Aura Detection!, Auras Tab -> Aura Detection
    autoUnequip := false
} else if (!autoUnequip) {
    TrayTip, Please turn Auto Unequip!
    useSpecialAura := false
}
UpdateStatus("UseSpecialAuraStatus", useSpecialAura)

; biome devices related
UpdateStatus("BiomeRandomizerStatus", biomeRandomizer)
UpdateStatus("StrangeControllerStatus", strangeController)
UpdateStatus("BiomeSelectorStatus", biomeSelector)

; crafting related
UpdateStatus("AutoCraftStatus", autoCraft)
UpdateStatus("UseCelestialStatus", useCelestial)
UpdateStatus("UseExoticStatus", useExotic)
UpdateStatus("UseBoundedStatus", useBounded)


; aura detection related
UpdateStatus("AuraDetectionStatus", auraDetection)
UpdateStatus("AuraFilterStatus", auraFilter)
UpdateStatus("DetectGlobalStatus", detectGlobal)
UpdateStatus("DetectTransStatus", detectTrans)
UpdateStatus("ClipWebhookStatus", clipWebhook)
UpdateStatus("ClipWebhookPingStatus", clipWebhookPing)
UpdateStatus("GlobalTranscendentPingStatus", globalTranscendentPing)

; biome detection related
if (biomeDetect && privateServerLink = "") {
    TrayTip, Please Enter a Private Server Link!, Private Server Tab -> Private Server Link
    biomeDetect := false
}
UpdateStatus("BiomeDetectStatus", biomeDetect)
UpdateStatus("AutoWarpStatus", autoWarp)

; misc related
if (autoClicker) {
    GuiControl, Disable, AutoClickStart
    GuiControl, Enable, AutoClickStop
} else {
    GuiControl, Enable, AutoClickStart
    GuiControl, Disable, AutoClickStop
}
UpdateStatus("AutoClickerStatus", autoClicker)

GuiControl, ChooseString, SelectedBiome, %selectedBiome%
ServerLinkConverter()
SetTimer, AuraBiomeDetect, 1000


AuraCheckChange:
    if (!auraFilterReady)
        return
    Gui, AuraFilter:Submit, NoHide
    for i, aura in AuraListOrder {
        auraName := aura . "_chk"
        StringReplace, auraName, auraName, -, _, All
        StringReplace, auraName, auraName, %A_Space%, _, All
        EnabledAuras[aura] := %auraName%
        IniWrite, % EnabledAuras[aura], %fishSolSettingsFilePath%, EnabledAuras, %aura%
    }
    for i, aura in AuraListTransOrder {
        auraName := aura . "_chk"
        StringReplace, auraName, auraName, -, _, All
        StringReplace, auraName, auraName, %A_Space%, _, All
        EnabledAuras[aura] := %auraName%
        IniWrite, % EnabledAuras[aura], %fishSolSettingsFilePath%, EnabledAuras, %aura%
    }
    for i, aura in AuraListEventGlobalOrder {
        auraName := aura . "_chk"
        StringReplace, auraName, auraName, -, _, All
        StringReplace, auraName, auraName, %A_Space%, _, All
        EnabledAuras[aura] := %auraName%
        IniWrite, % EnabledAuras[aura], %fishSolSettingsFilePath%, EnabledAuras, %aura%
    }
    for i, aura in AuraListEventTransOrder {
        auraName := aura . "_chk"
        StringReplace, auraName, auraName, -, _, All
        StringReplace, auraName, auraName, %A_Space%, _, All
        EnabledAuras[aura] := %auraName%
        IniWrite, % EnabledAuras[aura], %fishSolSettingsFilePath%, EnabledAuras, %aura%
    }
return

SaveAuraFilter:
    Gui, AuraFilter:Submit, NoHide
    for i, aura in AuraListOrder {
        auraName := aura . "_chk"
        StringReplace, auraName, auraName, -, _, All
        StringReplace, auraName, auraName, %A_Space%, _, All
        EnabledAuras[aura] := %auraName%
        IniWrite, % EnabledAuras[aura], %fishSolSettingsFilePath%, EnabledAuras, %aura%
    }
    for i, aura in AuraListTransOrder {
        auraName := aura . "_chk"
        StringReplace, auraName, auraName, -, _, All
        StringReplace, auraName, auraName, %A_Space%, _, All
        EnabledAuras[aura] := %auraName%
        IniWrite, % EnabledAuras[aura], %fishSolSettingsFilePath%, EnabledAuras, %aura%
    }
    for i, aura in AuraListEventGlobalOrder {
        auraName := aura . "_chk"
        StringReplace, auraName, auraName, -, _, All
        StringReplace, auraName, auraName, %A_Space%, _, All
        EnabledAuras[aura] := %auraName%
        IniWrite, % EnabledAuras[aura], %fishSolSettingsFilePath%, EnabledAuras, %aura%
    }
    for i, aura in AuraListEventTransOrder {
        auraName := aura . "_chk"
        StringReplace, auraName, auraName, -, _, All
        StringReplace, auraName, auraName, %A_Space%, _, All
        EnabledAuras[aura] := %auraName%
        IniWrite, % EnabledAuras[aura], %fishSolSettingsFilePath%, EnabledAuras, %aura%
    }
    Gui, AuraFilter:Destroy
return

GuiClose:
    Send, {w up}
    Send, {a up}
    Send, {s up}
    Send, {d up}
    Send, {space up}
    Send, {e up}
    Send, {esc up}
    Send, {r up}
    Send, {f up}
    send, {shift up}
    if (toggle) {
        if (activationMessage) {
            try SendWebhook(":red_circle: Macro Stopped.", "14495300")
        }
    } else if (autocrafting) {
        if (activationMessage) {
            try SendWebhook(":red_circle: Macro Stopped.", "14495300")
        }
    }
    toggle := false
    autocrafting := false
ExitApp

toggle := false
firstLoop := true
startTick := 0
cycleCount := 0

TabChange:
return

GuiControl, ChooseString, SelectedBiome, %selectedBiome%
SetBatchLines, %BatchLine_Default%
return

UpdateLoopCount:
    Gui, Submit, NoHide
    if (MaxLoopInput > 0) {
        maxLoopCount := MaxLoopInput
        IniWrite, %maxLoopCount%, %fishSolSettingsFilePath%, Macro, maxLoopCount
    }
    if (FishingLoopInput > 0) {
        fishingLoopCount := FishingLoopInput
        IniWrite, %fishingLoopCount%, %fishSolSettingsFilePath%, Macro, fishingLoopCount
    }
return

UpdateSelectedBiome:
    Gui, Submit, nohide
    selectedBiome := SelectedBiome
    IniWrite, %selectedBiome%, %fishSolSettingsFilePath%, Macro, selectedBiome
return

ToggleSetting(ByRef Setting, toggleName, iniKey) {
    global fishSolSettingsFilePath
    Setting := !Setting
    UpdateStatus(toggleName, Setting)
    IniWrite, % (Setting ? "true" : "false"), %fishSolSettingsFilePath%, Macro, %iniKey%
    return Setting
}

ToggleAutoUnequip:
    if (ToggleSetting(autoUnequip, "AutoUnequipStatus", "autoUnequip") && !auraDetection) {
        TrayTip, Please turn on Aura Detection!, Auras Tab -> Aura Detection
        ToggleSetting(autoUnequip, "AutoUnequipStatus", "autoUnequip")
    }
return

ToggleUseSpecialAura:
    if (ToggleSetting(useSpecialAura, "UseSpecialAuraStatus", "useSpecialAura") && !autoUnequip) {
        TrayTip, Please turn on Auto Unequip!, Misc Tab -> Auto Unequip
        ToggleSetting(useSpecialAura, "UseSpecialAuraStatus", "useSpecialAura")
    }
return

ToggleAutoClicker:
    autoClicker := ToggleSetting(autoClicker, "AutoClickerStatus", "autoClicker")
    GuiControl, % (autoClicker ? "Disable" : "Enable"), AutoClickStart
    GuiControl, % (autoClicker ? "Enable" : "Disable"), AutoClickStop
return

ToggleBiomeDetect:
    if (ToggleSetting(biomeDetect, "BiomeDetectStatus", "biomeDetect") && privateServerLink = "") {
        TrayTip, Please Enter a Private Server Link!, Private Server Tab -> Private Server Link
        ToggleSetting(biomeDetect, "BiomeDetectStatus", "biomeDetect")
    }
return

ToggleAdvancedFishingDetection:
    ToggleSetting(advancedFishingDetection, "AdvancedFishingDetectionStatus", "advancedFishingDetection")
return

ToggleAzertyPathing:
    ToggleSetting(azertyPathing, "AzertyPathingStatus", "azertyPathing")
return

ToggleClipWebhook:
    ToggleSetting(clipWebhook, "ClipWebhookStatus", "clipWebhook")
return

ToggleClipWebhookPing:
    ToggleSetting(clipWebhookPing, "ClipWebhookPingStatus", "clipWebhookPing")
return

ToggleGlobalTranscendentPing:
    ToggleSetting(globalTranscendentPing, "GlobalTranscendentPingStatus", "globalTranscendentPing")
return

ToggleStrangeController:
    ToggleSetting(strangeController, "StrangeControllerStatus", "strangeController")
return

ToggleBiomeRandomizer:
    ToggleSetting(biomeRandomizer, "BiomeRandomizerStatus", "biomeRandomizer")
return

ToggleUseCelestial:
    ToggleSetting(useCelestial, "UseCelestialStatus", "useCelestial")
return

ToggleUseExotic:
    ToggleSetting(useExotic, "UseExoticStatus", "useExotic")
return

ToggleUseBounded:
    ToggleSetting(useBounded, "UseBoundedStatus", "useBounded")
return

ToggleAuraDetection:
    ToggleSetting(auraDetection, "AuraDetectionStatus", "auraDetection")
return

ToggleDetectGlobal:
    ToggleSetting(detectGlobal, "DetectGlobalStatus", "detectGlobal")
return

ToggleDetectTrans:
    ToggleSetting(detectTrans, "DetectTransStatus", "detectTrans")
return

ToggleAutoWarp:
    ToggleSetting(autoWarp, "AutoWarpStatus", "autoWarp")
return

ToggleAuraFilter:
    ToggleSetting(auraFilter, "AuraFilterStatus", "auraFilter")
return

ToggleRestartMacroFailsafe:
    ToggleSetting(restartMacroFailsafe, "RestartMacroFailsafeStatus", "restartMacroFailsafe")
return

ToggleBiomeSelector:
    ToggleSetting(biomeSelector, "BiomeSelectorStatus", "biomeSelector")
return

ToggleActivationMessage:
    ToggleSetting(activationMessage, "ActivationMessageStatus", "activationMessage")
return

ToggleBiomeItemMessage:
    ToggleSetting(biomeItemMessage, "BiomeItemMessageStatus", "biomeItemMessage")
return

ToggleFailsafeMessage:
    ToggleSetting(failsafeMessage, "FailsafeMessageStatus", "failsafeMessage")
return

ToggleFailsafeMessagePing:
    ToggleSetting(failsafeMessagePing, "FailsafeMessagePingStatus", "failsafeMessagePing")
return

ToggleRestartMacroFailsafePing:
    ToggleSetting(restartMacroFailsafePing, "RestartMacroFailsafePingStatus", "restartMacroFailsafePing")
return

ToggleDisplayRuntime:
    ToggleSetting(displayRuntime, "DisplayRuntimeStatus", "displayRuntime")
return

ToggleRejoinMacroFailsafe:
    ToggleSetting(rejoinMacroFailsafe, "RejoinMacroFailsafeStatus", "rejoinMacroFailsafe")
return

ToggleAutoRejoin:
    if (ToggleSetting(autoRejoin, "AutoRejoinStatus", "autoRejoin") && privateServerLink = "") {
        TrayTip, Please Enter a Private Server Link!, Links Tab -> Private Server Link
        ToggleSetting(autoRejoin, "AutoRejoinStatus", "autoRejoin")
    }
return

UpdatePrivateServer:
    Gui, Submit, NoHide
    privateServerLink := PrivateServerInput
    IniWrite, %privateServerLink%, %fishSolSettingsFilePath%, Macro, privateServerLink
    ServerLinkConverter()
return

UpdateAdvancedThreshold:
Gui, Submit, nohide
if (AdvancedThresholdInput >= 0 && AdvancedThresholdInput <= 40) {
    advancedFishingThreshold := AdvancedThresholdInput
    IniWrite, %advancedFishingThreshold%, %fishSolSettingsFilePath%, Macro, advancedFishingThreshold
}
return

UpdateWebhook:
    Gui, Submit, nohide
    webhookURL := WebhookInput
    IniWrite, %webhookURL%, %fishSolSettingsFilePath%, Macro, webhookURL
return

UpdateUnequipAura:
    Gui, Submit, nohide
    unequipAura := UnequipAuraInput
    IniWrite, %unequipAura%, %fishSolSettingsFilePath%, Macro, unequipAura
    GuiControl, 1:, AuraText, Equips %unequipAura% (customizeable) instead of equipping and unequipping your first aura in your storage.
return

UpdateRestartMacroTime:
    Gui, Submit, NoHide
    if (RestartMacroFailsafeTimeInput > 0) {
        restartMacroFailsafeTime := RestartMacroFailsafeTimeInput
        IniWrite, %restartMacroFailsafeTime%, %fishSolSettingsFilePath%, Macro, restartMacroFailsafeTime
        unit := (restartMacroFailsafeTime = 1) ? "minute" : "minutes"
        GuiControl, 1:, SpecialMinuteText, (During Macro) Automatically restarts the macro if nothing happens for %restartMacroFailsafeTime% %unit%. Before restarting, it skips the remaining fishing loops and sells all your fish.
    }
return


; webhooks!
SendWebhook(text, color := 0) {
    global webhookURL, webhookID

    if (!InStr(webhookURL, "discord"))
        return

    time := A_NowUTC
    timestamp := SubStr(time,1,4) "-" SubStr(time,5,2) "-" SubStr(time,7,2)
              . "T" SubStr(time,9,2) ":" SubStr(time,11,2) ":" SubStr(time,13,2) ".000Z"

    allowedMentions := ""
    content := ""



    json := "{"
    . """content"": """ content ""","
    . allowedMentions
    . """embeds"": [{"
    . """title"": """ text ""","
    . """color"": " color ","
    . """footer"": {"
    . """text"": ""Aery's fishSol | V2-1"","
    . """icon_url"": ""https://github.com/knowaery/Aery-s-fishSol/raw/main/img/aery.png"""
    . "},"
    . """timestamp"": """ timestamp """"
    . "}]"
    . "}"

    http := ComObjCreate("WinHttp.WinHttpRequest.5.1")
    http.Open("POST", webhookURL, false)
    http.SetRequestHeader("Content-Type", "application/json")
    try http.Send(json)
}

SendWebhook2(description, color := 0, imageURL := "") {
    global webhookURL, webhookID, globalTranscendentPing, auraName

    if (!InStr(webhookURL, "discord"))
        return

    time := A_NowUTC
    timestamp := SubStr(time,1,4) "-" SubStr(time,5,2) "-" SubStr(time,7,2) . "T" SubStr(time,9,2) ":" SubStr(time,11,2) ":" SubStr(time,13,2) ".000Z"
    content := ""
    allowedMentions := ""
    text := "Aura Detected!"

    if (globalTranscendentPing && webhookID != "") {
        content := "<@" webhookID ">"
        allowedMentions := """allowed_mentions"": {""users"": [""" webhookID """]},"
    } else if (globalTranscendentPing && webhookID = "") {
        content := ""
    }

    imageBlock := ""
    if (imageURL != "") {
        imageBlock := """image"": {""url"": """ imageURL """},"
    }

    json := "{"
    . """content"": """ content ""","
    . allowedMentions
    . """embeds"": [{"
    . """title"": """ text ""","
    . """description"": """ description ""","
    . """color"": " color ","
    . imageBlock
    . """footer"": {"
    . """text"": ""Aery's fishSol | V2-1"","
    . """icon_url"": ""https://github.com/knowaery/Aery-s-fishSol/raw/main/img/aery.png"""
    . "},"
    . """timestamp"": """ timestamp """"
    . "}]"
    . "}"

    http := ComObjCreate("WinHttp.WinHttpRequest.5.1")
    http.Open("POST", webhookURL, false)
    http.SetRequestHeader("Content-Type", "application/json")
    http.Send(json)
}

SendWebhookForcePing(text, color := 0) {
    global webhookURL, webhookID

    if (!InStr(webhookURL, "discord"))
        return

    time := A_NowUTC
    timestamp := SubStr(time,1,4) "-" SubStr(time,5,2) "-" SubStr(time,7,2)
              . "T" SubStr(time,9,2) ":" SubStr(time,11,2) ":" SubStr(time,13,2) ".000Z"

    allowedMentions := ""
    if (webhookID != "") {
        content := "<@" webhookID ">"
    } else {
        content := ""
    }


    json := "{"
    . """content"": """ content ""","
    . allowedMentions
    . """embeds"": [{"
    . """title"": """ text ""","
    . """color"": " color ","
    . """footer"": {"
    . """text"": ""Aery's fishSol | V2-1"","
    . """icon_url"": ""https://github.com/knowaery/Aery-s-fishSol/raw/main/img/aery.png"""
    . "},"
    . """timestamp"": """ timestamp """"
    . "}]"
    . "}"

    http := ComObjCreate("WinHttp.WinHttpRequest.5.1")
    http.Open("POST", webhookURL, false)
    http.SetRequestHeader("Content-Type", "application/json")
    try http.Send(json)
}

SendWebhook4(text, color := 0, imageURL := "") {
    global webhookURL, webhookID, globalTranscendentPing, auraName

    if (!InStr(webhookURL, "discord"))
        return

    time := A_NowUTC
    timestamp := SubStr(time,1,4) "-" SubStr(time,5,2) "-" SubStr(time,7,2)
              . "T" SubStr(time,9,2) ":" SubStr(time,11,2) ":" SubStr(time,13,2) ".000Z"

    content := ""
    allowedMentions := ""

    if (clipWebhookPing && webhookID != "") {
        content := "<@" webhookID ">"
        allowedMentions := """allowed_mentions"": {""users"": [""" webhookID """]},"
    } else if (clipWebhookPing && webhookID = "") {
        content := ""
    }

    imageBlock := ""
    if (imageURL != "") {
        imageBlock := """image"": {""url"": """ imageURL """},"
    }

    json := "{"
    . """content"": """ content ""","
    . allowedMentions
    . """embeds"": [{"
    . """title"": """ text ""","
    . """color"": " color ","
    . imageBlock
    . """footer"": {"
    . """text"": ""Aery's fishSol V2-1"","
    . """icon_url"": ""https://github.com/knowaery/Aery-s-fishSol/raw/main/img/aery.png"""
    . "},"
    . """timestamp"": """ timestamp """"
    . "}]"
    . "}"

    http := ComObjCreate("WinHttp.WinHttpRequest.5.1")
    http.Open("POST", webhookURL, false)
    http.SetRequestHeader("Content-Type", "application/json")
    try http.Send(json)
}

SendWebhookMonarch(text, color := 0, imageURL := "") {
    global webhookURL, webhookID, globalTranscendentPing, auraName

    if (!InStr(webhookURL, "discord"))
        return

    time := A_NowUTC
    timestamp := SubStr(time,1,4) "-" SubStr(time,5,2) "-" SubStr(time,7,2)
              . "T" SubStr(time,9,2) ":" SubStr(time,11,2) ":" SubStr(time,13,2) ".000Z"

    if (webhookID != "") {
        content := "# All Hail... <@" webhookID ">"
    } else {
        content := ""
    }

    imageBlock := ""
    if (imageURL != "") {
        imageBlock := """image"": {""url"": """ imageURL """},"
    }

    json := "{"
    . """content"": """ content ""","
    . """embeds"": [{"
    . """title"": """ text ""","
    . """color"": " color ","
    . imageBlock
    . """footer"": {"
    . """text"": ""Aery's fishSol | V2-1"","
    . """icon_url"": ""https://github.com/knowaery/Aery-s-fishSol/raw/main/img/aery.png"""
    . "},"
    . """timestamp"": """ timestamp """"
    . "}]"
    . "}"

    http := ComObjCreate("WinHttp.WinHttpRequest.5.1")
    http.Open("POST", webhookURL, false)
    http.SetRequestHeader("Content-Type", "application/json")
    try http.Send(json)
}

TestWebhook:
    global webhookURL, displayRuntime, runTimeTick
    if (!InStr(webhookURL, "discord"))
        return

    endMacroTime := A_NowUTC
    timestamp := SubStr(endMacroTime,1,4) "-" SubStr(endMacroTime,5,2) "-" SubStr(endMacroTime,7,2) "T" SubStr(endMacroTime,9,2) ":" SubStr(endMacroTime,11,2) ":" SubStr(endMacroTime,13,2) ".000Z"
    content := ""
    color := 16027660

    description := ":tools: **This is a test Webhook.**"

    json := "{"
    . """content"": """ content ""","
    . """embeds"": [{"
    . """title"": ""Webhook Test"","
    . """description"": """ description ""","
    . """color"": " color ","
    . """footer"": {"
    . """text"": ""Aery's fishSol | V2-1"","
    . """icon_url"": ""https://github.com/knowaery/Aery-s-fishSol/raw/main/img/aery.png"""
    . "},"
    . """timestamp"": """ timestamp """"
    . "}]"
    . "}"

    http := ComObjCreate("WinHttp.WinHttpRequest.5.1")
    http.Open("POST", webhookURL, false)
    http.SetRequestHeader("Content-Type", "application/json")
    http.Send(json)
return

; Strange Controller toggle
RunStrangeController() {
    global biomeItemMessage
    MouseMove, 45, 521, 3
    sleep 300
    Click, Left
    MouseMove, 1280, 343, 3
    sleep 300
    Click, Left
    MouseMove, 820, 370, 3
    sleep 300
    Click, Left
    Clipboard := "Strange Controller"
    sleep 150
    Send, ^v
    sleep 300
    MouseMove, 850, 485, 3
    sleep 300
    Click, Left            
    MouseMove, 690, 585, 3
    sleep 300
    if (biomeItemMessage) {
        SendWebhook(":joystick: Strange Controller Activated!", 0)
    }
    Click, Left
    sleep 600
    MouseMove, 1414, 300, 3
    sleep 300
    Click, Left
    sleep, 600
}

; Biome Selector Toggle
RunBiomeSelector() {
    global selectedBiome
    global currentBiome
    global res
    global biomeItemMessage
    SetBatchLines, -1
    if (selectedBiome = "") {
        return
    }

    StringUpper, normalizedSelected, % StrReplace(selectedBiome, " ", "")
    StringUpper, normalizedCurrent, % StrReplace(currentBiome, " ", "")


    if (normalizedSelected = normalizedCurrent && currentBiome != "None") {
        return
    }

    tryCount := 0

    Starfall := "0x1C73FF"
    Hell := "0xFF3737"
    Null := "0xFFFFFF"
    Corruption := "0x972EFF"
    SandStorm := "0xFFBC86"
    Snowy := "0x9EECFF"
    Rainy := "0x589BFF"
    Windy := "0x8AFFBD"
    Heaven := "0xFFCE80"

    switch selectedBiome {
        case "Starfall":
            COLOR := Starfall
        case "Hell":
            COLOR := Hell
        case "Null":
            COLOR := Null
        case "Corruption":
            COLOR := Corruption
        case "SandStorm":
            COLOR := SandStorm
        case "Snowy":
            COLOR := Snowy
        case "Rainy":
            COLOR := Rainy
        case "Windy":
            COLOR := Windy
        case "Heaven":
            COLOR := Heaven
    }

        MouseMove, 36, 513, 3
        sleep 200
        MouseClick, Left
        sleep 200
        MouseMove, 1272, 338, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 1104, 368, 3
        sleep 300
        MouseClick, Left
        sleep 150
        Clipboard := "Biome Selector"
        sleep 150
        Send, ^v
        sleep 300
        MouseMove, 848, 479, 3
        sleep 300
        MouseClick, Left
        sleep 500
        Loop 3  {   
            if (CheckItemDescription1080p(10, 0x47c8ff, 0xff5f1f, 0xf8ac73, 0x9580ff)) {
                MouseMove, 685, 580, 3
                sleep 200
                MouseClick, Left
                inController := true
                X_Start  := 612
                X_End    := 614
                Y_Start  := 370
                Y_End    := 710
                DRIVE_HEIGHT   := 31
                X_Button_Center := 880
                ConfirmX := 775
                ConfirmY := 605
                X_Close := 1305
                Y_Close := 350
                break
            } else {
                ; BS failsafe
                MouseMove, 1270, 338, 3
                sleep 300
                MouseClick, Left
                sleep 300
                MouseMove, 1104, 368, 3
                sleep 300
                MouseClick, Left
                sleep 150
                Clipboard := "Biome Selector"
                sleep 150
                Send, ^v
                sleep 300
                MouseMove, 848, 479, 3
                sleep 300
                MouseClick, Left
                sleep 500
            }
        }
        if (!inController) {
            MouseMove, 1305, 350, 3
            sleep 300
            MouseClick, Left
            if (biomeItemMessage) {
                SendWebhook(":joystick: Biome Selector couldn't be Found after retries!", "3225405")
            }
        }

    if (inController){
        MouseMove, %X_Button_Center%, 100, 0
        sleep 3000
        if (selectedBiome = "Heaven")
        {
            MouseMove, % A_ScreenWidth / 2, % A_ScreenHeight / 2, 3
            sleep 300
            Click, WheelDown
            sleep 30
            MouseMove, %X_Button_Center%, 100, 3
            sleep 3000
        }
        loop, 3
        {
            ErrorLevel := 0
            PixelSearch, px, py, %X_Start%, %Y_Start%, %X_End%, %Y_End%, %COLOR%, 0, Fast RGB
            if (ErrorLevel = 0)
            {
                PixelGetColor, out_color, %px%, %py%, RGB
                if (COLOR = out_color)
                {
                    MouseMove, %X_Button_Center%, % py + (DRIVE_HEIGHT / 2), 2
                    sleep 300
                    MouseClick, Left
                    biomeDetected := true
                    break
                }
            } else {
                MouseMove, % A_ScreenWidth / 2, % A_ScreenHeight / 2, 3
                sleep 300
                Click, % A_Index = 1 ? "WheelDown" : "WheelUp"
                sleep 30
                MouseMove, %X_Button_Center%, 100, 3
                sleep 3000
            }
        }

        if (!biomeDetected) {
            MouseMove, %X_Close%, %Y_Close%, 3
            sleep 300
            MouseClick, Left
            SendWebhookForcePing(":joystick: Biome Selector is Missing a Drive!", "3225405")
        } else {
            sleep 1000
            pixelsearch, x, y, % X_Close + 50, % Y_Close + 50, % X_Close - 50, % Y_Close - 50, %Color%, 0, Fast RGB
            if (ErrorLevel != 0)
            {
                MouseMove, %X_Close%, %Y_Close%, 3
                sleep 300
                MouseClick, Left
                if (biomeItemMessage) {
                    try SendWebhook(":joystick: Biome Selector is Recharging!", "3225405")
                }
            } else {
                MouseMove, %ConfirmX%, %ConfirmY%, 3
                sleep 300
                MouseClick, Left
                if (biomeItemMessage) {
                    try SendWebhook(":joystick: Biome Selector was used to select " . selectedBiome . ".", "3225405")
                }
            }
        }
        sleep 3000
    } else {
        if (biomeItemMessage) {
            try SendWebhook(":joystick: Biome Selector couldn't be Found!.", "3225405")
        }
    }
}

; Biome Randomizer Toggle
RunBiomeRandomizer() {
    global biomeItemMessage
    MouseMove, 45, 521, 3
    sleep 300
    Click, Left
    MouseMove, 1280, 343, 3
    sleep 300
    Click, Left
    MouseMove, 820, 370, 3
    sleep 300
    Click, Left
    Clipboard := "Biome Randomizer"
    sleep 150
    Send, ^v
    MouseMove, 850, 485, 3
    sleep 300
    Click, Left            
    MouseMove, 690, 585, 3
    sleep 300
    if (biomeItemMessage) {
        SendWebhook(":joystick: Biome Randomizer Activated!", 0)
    }
    Click, Left
    sleep 300
    MouseMove, 1414, 300, 3
    sleep 300
    Click, Left
    sleep, 600
}

UpdateGUI:
if (toggle) {
    GuiControl,, StatusText, Running
    GuiControl, +c0x00DD00, StatusText
    GuiControl,, ResStatusText, Active - %res%

    elapsed := A_TickCount - startTick
    hours := elapsed // 3600000
    minutes := (elapsed - hours * 3600000) // 60000
    seconds := (elapsed - hours * 3600000 - minutes * 60000) // 1000
    timeStr := Format("{:02d}:{:02d}:{:02d}", hours, minutes, seconds)
    GuiControl,, RuntimeText, %timeStr%
    GuiControl, +c0x00DD00, RuntimeText
    GuiControl,, CyclesText, %cycleCount%
    GuiControl, +c0x00DD00, CyclesText

} else {
    GuiControl,, StatusText, Stopped
    GuiControl, +c0xFF4444, StatusText
    GuiControl,, ResStatusText, Ready
}
return

; misc functions

IsGlobalAura(name) {
    global AuraList, AuraListEventGlobal
    return (AuraList.HasKey(name) || AuraListEventGlobal.HasKey(name))
}

IsTranscendentAura(name) {
    global AuraListTrans, AuraListEventTrans
    return (AuraListTrans.HasKey(name) || AuraListEventTrans.HasKey(name))
}


RainbowText:
    hue += 3
    if (hue > 360)
        hue := 0

    RGB := HSLtoRGB(hue, 1, 0.5)

    Gui, Font, s10 c%RGB% Normal, Trojan Pro
    GuiControl, Font, ExoticText
return

HSLtoRGB(h, s, l) {
    c := (1 - Abs(2*l - 1)) * s
    x := c * (1 - Abs(Mod(h/60, 2) - 1))
    m := l - c/2

    if (h < 60)
        r:=c, g:=x, b:=0
    else if (h < 120)
        r:=x, g:=c, b:=0
    else if (h < 180)
        r:=0, g:=c, b:=x
    else if (h < 240)
        r:=0, g:=x, b:=c
    else if (h < 300)
        r:=x, g:=0, b:=c
    else
        r:=c, g:=0, b:=x

    r := Round((r+m)*255)
    g := Round((g+m)*255)
    b := Round((b+m)*255)

    return Format("{:02X}{:02X}{:02X}", r, g, b)
}

ServerLinkConverter() {
    global privateServerLink, privateServerLinkDeepLink
    RegExMatch(privateServerLink, "code=([^&]+)", codeMatch)
    code := codeMatch1
    privateServerLinkDeepLink := "roblox://navigation/share_links?code=" . code . "&type=Server"
}

RunRejoin() {
    global privateServerLinkDeepLink, closeCollectionType
    maxAttempts := 3

    SendWebhook("Attempting to Rejoin Private Server link...", 0)

    Loop, %maxAttempts% {
        Process, Close, RobloxPlayerBeta.exe
        sleep 5000
        Run, % "powershell -NoProfile -Command ""Start-Process '" . privateServerLinkDeepLink . "'"""
        sleep 45000

        Process, Exist, RobloxPlayerBeta.exe
        if (ErrorLevel)
            break

        if (A_Index < maxAttempts) {
            SendWebhook("Roblox didn't launch, retrying... (" A_Index "/" maxAttempts ")", 0)
        } else {
            SendWebhook("Roblox failed to launch after " maxAttempts " attempts. Macro Closed.", 14495300)
            Gosub, StopScript
            return
        }
    }

    WinActivate, ahk_exe RobloxPlayerBeta.exe
    sleep, 35000
    MouseMove, 251, 997, 3
    Sleep, 300
    Click, Left
    sleep, 5000
    Click, Left
    sleep, 500
    WinActivate, ahk_exe RobloxPlayerBeta.exe
    sleep, 30000
    MouseMove, 251, 997, 3
    Sleep, 300
    Click, Left
    sleep, 5000
    Click, Left
    sleep, 5000
    if (closeCollectionType = "\ Key/UI Navigation") {
        sleep, 1000
        MouseMove, 47, 467, 3
        sleep 220
        Click, Left
        sleep 320
        Send, {\}
        sleep, 400
        Send, {Enter}
        sleep 320
        Send, {\}
        sleep, 350
        Click, WheelUp 80
        sleep 500
        Click, WheelDown 45
        sleep 300
    } else if (closeCollectionType = "Click") {
        sleep, 1000
        MouseMove, 47, 467, 3
        sleep 220
        Click, Left
        sleep 220
        MouseMove, 382, 126, 3
        sleep 220
        Click, Left
        sleep 220
        Click, WheelUp 80
        sleep 500
        Click, WheelDown 45
        sleep 300
    }
    MouseMove, 600, 600, 3
    Click, Left
    sleep 500
    GoSub, ClearLogs
    SendWebhook("Going to fishing spot...", 0)
    FishingSpotSelling()
}

RunRejoin2() {
    global privateServerLinkDeepLink, privateServerLink
    if (privateServerLink != "") {
        SendWebhook("Rejoining Server link...", 0)
        Run, % "powershell -NoProfile -Command ""Start-Process '" . privateServerLinkDeepLink . "'"""
    } else {
        MsgBox, 16, Error, No private server link.
    }
}

FormatRuntime(runTime) {
    h := runTime // 3600
    m := Mod(runTime, 3600) // 60
    s := Mod(runTime, 60)
    out := ""
    if (h > 0)
        out .= h "hr "
    if (h > 0 || m > 0)
        out .= m "m "
    out .= s "s"
    return "Runtime: " out
}

GetRuntime() {
    global startTick
    if (!startTick)
        return 0
    return (A_TickCount - startTick) // 1000
}

; countdown functions

CountdownTooltip(baseText, seconds, x, y, ByRef cancelFlag) {
    Loop % seconds {
        if (cancelFlag)
            return
        remaining := seconds - A_Index + 1
        label := (remaining = 1) ? baseText : baseText " (" remaining ")"
        ToolTip, %label%, %x%, %y%
        Sleep, 1000
    }
    ToolTip
}

ShowClipTextGlobal() {
    global manualResponse
    CountdownTooltip("Clipped with Aery's Fishsol. F4 To Cancel", 10, 900, 10, manualResponse)
}

ShowClipTextTrans() {
    global manualResponse
    CountdownTooltip("Clipped with Aery's Fishsol. F4 To Cancel", 20, 900, 10, manualResponse)
}

ClipCountdown() {
    global manualResponse
    CountdownTooltip("F4 To cancel webhook", 10, 900, 10, manualResponse)
}

; tool functions

ClipMethod:
    if (!ifReplayPlugin)
        return

    if (clipType = "Nvidia: Alt + F10")
        Send, !{F10}
    else if (clipType = "Discord: Alt + C")
        Send, !c

    if (clipWebhook) {
        if (clipType = "Nvidia: Alt + F10") {
            Sleep, 1500
            PixelGetColor, nvidiacolor, 1622, 155, RGB
            if (nvidiacolor = 0x76B900)
                try SendWebhook4(auraName . " has successfully been Clipped!", 0)
            else
                try SendWebhook4(auraName . " has not been Clipped! Nvidia Replay is turned Off!", 0)
        } else if (clipType = "Discord: Alt + C") {
            try SendWebhook4("Clip Hotkey Pressed!", 0)
        }
    }
    ToolTip
return

ClipBiome() {
    if (ifReplayPlugin) {
        if (clipType = "Nvidia: Alt + F10") {
            Send, !{F10}
        } else {
            if (clipType = "Discord: Alt + C") {
                Send, !{C}
            }
        }
    }
}

PopSkips() {
    Sleep, 5000
    Click, 45, 521
    sleep 300
    Click, 1280, 343
    sleep 300
    Click, 820, 370
    sleep 300
    if (skipType = "Transcendent Potion") {
        Send, Transcendent Potion
    } else {
        Send, Warp Potion
    }
    Click, 850, 485
    sleep 300
    Click, 690, 585
    sleep 300
    Click, 1414, 300
    sleep, 600
}

CraftSelected:

    if (selectedItem = "Heavenly Potion") {
        Gosub, CraftHeavenly
    } else if (selectedItem = "Bound Potion") {
        Gosub, CraftBound
    } else if (selectedItem = "Jewelry Potion") {
        Gosub, CraftJewerly
    } else if (selectedItem = "Zombie Potion") {
        Gosub, CraftZombie
    } else if (selectedItem = "Rage Potion") {
        Gosub, CraftRage
    } else if (selectedItem = "Diver Potion") {
        Gosub, CraftDiver
    }
return

DoAutoUnequip() {
    MouseMove, 45, 412, 3
    sleep 150
    Click, Left
    sleep 150
    MouseMove, 830, 441, 3
    sleep 150
    Click, Left
    sleep 150
    MouseMove, 634, 638, 3
    sleep 159
    Click, Left
    sleep 1200
    Click, Left
    sleep 150
    MouseMove, 1425, 303, 3
    sleep 150
    Click, Left
    sleep 150
}

DoUseSpecialAura() {
    MouseMove, 45, 412, 3
    sleep 150
    Click, Left
    sleep 150
    MouseMove, 820, 340, 3
    sleep, 250
    Click, Left
    sleep, 250
    MouseMove, 820, 370, 3
    sleep 250
    Click, Left
    Send, %unequipAura%
    sleep 150
    MouseMove, 830, 441, 3
    sleep 500
    Send, {WheelUp 100}
    Sleep, 750
    Click, Left
    sleep 300
    MouseMove, 634, 638, 3
    sleep 150
    Click, Left
    sleep 700
    Click, Left
    Sleep, 250
    MouseMove, 1425, 303, 3
    sleep 150
    Click, Left
    sleep 150
}

FishingSpotSelling() {
    global keyW, keyA, azertyPathing, res, toggle, maxLoopCount, fishingLoopCount
    global strangeControllerLastRun, biomeRandomizerLastRun
    global startTick, cycleCount, restartingMacro, MaxLoopInput, FishingLoopInput
    keyW := azertyPathing ? "z" : "w"
    keyA := azertyPathing ? "q" : "a"
    Send, {%keyW% Down}
    Send, {%keyA% Down}
    sleep 4150
    Send, {%keyW% Up}
    sleep 600
    Send {%keyA% Up}
    sleep 200
    Send {%keyW% Down}
    sleep 400
    Send {%keyW% Up}
    sleep 300
    Send {d Down}
    sleep 180
    Send {d Up}
    sleep 150
    Send {%keyW% Down}
    sleep 1100
    Send {%keyW% Up}
    sleep 300
    Send {s Down}
    sleep 300
    Send {S Up}
    sleep 300
    Send {Space Down}
    sleep 25
    Send {%keyW% Down}
    sleep 1300
    Send {Space Up}
    sleep 200
    Send {%keyW% Up}
    sleep 300
    Send, {Shift Down}
    Sleep, 300
    Send, {Shift Up}
    Sleep, 300
    Send {e Down}
    sleep 300
    Send {e Up}
    sleep 300
    MouseMove, 956, 803, 3
    sleep 50
    MouseClick, Left
    sleep 50
    MouseClick, Left
    sleep 200
    MouseMove, 956, 938, 3
    sleep 200
    MouseClick, Left
    sleep 800
    loopCount := 0

    while (loopCount < fishingLoopCount) {
        MouseMove, 828, 404, 3
        sleep 200
        MouseClick, Left
        sleep 200
        MouseMove, 680, 804, 3
        sleep 200
        MouseClick, Left
        sleep 300
        MouseMove, 801, 626, 3
        sleep 200
        MouseClick, Left
        sleep 1000
        loopCount++
    }
    MouseMove, 1458, 266, 3
    sleep 200
    MouseClick, Left
    sleep 200
    Send, {%keyA% Down}
    sleep 1200
    Send, {%keyA% Up}
    sleep 75
    Send, {%keyW% Down}
    sleep 2200
    Send, {%keyA% Down}
    sleep 850
    Send, {%keyA% Up}
    sleep 300
    Send, {%keyW% Up}
    loopCount := 0
    if (MaxLoopInput > 0) {
        maxLoopCount := MaxLoopInput
    }
    if (FishingLoopInput > 0) {
        fishingLoopCount := FishingLoopInput
    }
    toggle := true

    if (startTick = "") {
        startTick := A_TickCount
    }
    if (cycleCount = "") {
        cycleCount := 0
    }
    WinActivate, ahk_exe RobloxPlayerBeta.exe
    SetTimer, UpdateGUI, 1000
    SetTimer, DoMouseMove, 100
    try SendWebhook(":green_circle: Macro Restarted!", "7909721")
}

ClearLogs:
    EnvGet, TempDir, TEMP
    robloxCache := TempDir "\roblox"
    Process, Exist, RobloxCrashHandler.exe
    if (ErrorLevel) {
        Process, Close, RobloxCrashHandler.exe
    }
    sleep, 25
    FileDelete, %logDir%\*.log
    FileDelete, %ROBLOX_LOGS%
    if FileExist(robloxCache) {
        FileRemoveDir, %robloxCache%, 1
    }
return


CraftHeavenly:
    ToolTip

    if (IfAdded != "Heavenly") {
        IfAdded := "Heavenly"

        MouseMove, 1500, 275, 3
        Sleep, 200
        Click, Left
        Sleep, 200

        Send, ^a
        Sleep, 100
        Send, Heavenly Potion
        Sleep, 200
        Send {Enter}
        Sleep, 200

        MouseMove, 1500, 367, 3
        Sleep, 500
        Click, Left
        Sleep, 200

        MouseMove, 200, 830, 3
        Sleep, 200
        Click, Left
        Sleep, 200
    }

        if (!useCelestial || !useExotic){
            MouseMove, 1023, 437, 3
            Sleep, 200
            Click, Left
            Sleep, 200
            Send, ^a
            Sleep, 200
            Send, 250
            Sleep, 200
            MouseMove, 1130, 437, 3
            Sleep, 1000
            Click, Left
            Sleep, 1000
        }

        if (useCelestial && !useExotic) {
            MouseMove, 1130, 487, 3
            Sleep, 500
            Click, Left
            Sleep, 500
            Click, Left
            Sleep, 500
        }

        if (useExotic && !useCelestial) {
            MouseMove, 1130, 537, 3
            Sleep, 500
            Click, Left
            Sleep, 500
        }

        if (useExotic && useCelestial) {
            MouseMove, 850, 688, 3
            Sleep, 500
            Click, Left
            Sleep, 500
        }

        MouseMove, 1084, 688, 3
        Sleep, 1000
        Click, Left
        sleep, 350
        if (toggle) {
            PixelGetColor, finishcraftcolor, 870, 920, RGB
            if (finishcraftcolor = 0x040F04) {
                totalCraftedhp++
            }
        }
        Sleep, 2500

return

CraftBound:
    ToolTip

    if (IfAdded != "Bounded") {
        IfAdded := "Bounded"

        MouseMove, 1500, 275, 3
        Sleep, 200
        Click, Left
        Sleep, 200

        Send, ^a
        Sleep, 100
        Send, Potion of Bound
        Sleep, 200
        Send {Enter}
        Sleep, 200

        MouseMove, 1500, 367, 3
        Sleep, 500
        Click, Left
        Sleep, 200

        MouseMove, 200, 832, 3
        Sleep, 200
        Click, Left
        Sleep, 200
    }
    If  (!useBounded) {
        MouseMove, 1023, 597, 3
        Sleep, 200
        Click, Left
        Sleep, 200
        Send, ^a
        Sleep, 200
        Send, 100
        Sleep, 200

        MouseMove, 1130, 597, 3
        Sleep, 200
        Click, Left
        sleep, 200
    }

    if (useBounded) {
        MouseMove, 850, 688, 3
        Sleep, 500
        Click, Left
        Sleep, 500
    }

    MouseMove, 1084, 688, 3
    Sleep, 1000
    Click, Left
    sleep, 50
    if (toggle) {
        PixelGetColor, finishcraftcolor, 873, 917, RGB
        if (finishcraftcolor = 0x40FF40) {
            totalCraftedbp++
        }
    }
    Sleep, 2500
return

CraftJewerly:
    ToolTip

    if (IfAdded != "Jewerly") {
        IfAdded := "Jewerly"

        MouseMove, 1500, 275, 3
        Sleep, 200
        Click, Left
        Sleep, 200

        Send, ^a
        Sleep, 100
        Send, Jewelry Potion
        Sleep, 200
        Send {Enter}
        Sleep, 200

        MouseMove, 1500, 367, 3
        Sleep, 500
        Click, Left
        Sleep, 200

        MouseMove, 200, 832, 3
        Sleep, 200
        Click, Left
        Sleep, 200
    }

    MouseMove, 850, 688, 3
    Sleep, 500
    Click, Left
    Sleep, 2000
    MouseMove, 1084, 688, 3
    Sleep, 1000
    Click, Left
    sleep, 50
    if (toggle) {
        PixelGetColor, finishcraftcolor, 873, 917, RGB
        if (finishcraftcolor = 0x40FF40) {
            totalCraftedjp++
        }
    }
    Sleep, 1000

return

CraftZombie:
    ToolTip

    if (IfAdded != "Zombie") {
        IfAdded := "Zombie"

        MouseMove, 1500, 275, 3
        Sleep, 200
        Click, Left
        Sleep, 200

        Send, ^a
        Sleep, 100
        Send, Zombie Potion
        Sleep, 200
        Send {Enter}
        Sleep, 200

        MouseMove, 1500, 367, 3
        Sleep, 500
        Click, Left
        Sleep, 200

        MouseMove, 200, 832, 3
        Sleep, 200
        Click, Left
        Sleep, 200
    }

    MouseMove, 850, 688, 3
    Sleep, 500
    Click, Left
    Sleep, 2000

    MouseMove, 1084, 688, 3
    Sleep, 1000
    Click, Left
    sleep, 350
    if (toggle) {
        PixelGetColor, finishcraftcolor, 846, 919, RGB
        if (finishcraftcolor = 0x092509) {
            totalCraftedzp++
        }
    }
    Sleep, 1000

return

CraftRage:
    ToolTip

    if (IfAdded != "Rage") {
        IfAdded := "Rage"

        MouseMove, 1500, 275, 3
        Sleep, 200
        Click, Left
        Sleep, 200

        Send, ^a
        Sleep, 100
        Send, Rage Potion
        Sleep, 200
        Send {Enter}
        Sleep, 200

        MouseMove, 1500, 367, 3
        Sleep, 500
        Click, Left
        Sleep, 200

        MouseMove, 200, 832, 3
        Sleep, 200
        Click, Left
        Sleep, 200
    }

    MouseMove, 850, 688, 3
    Sleep, 250
    Click, Left
    Sleep, 750

    MouseMove, 1084, 688, 3
    Sleep, 400
    Click, Left
    sleep, 350
    if (toggle) {
        PixelGetColor, finishcraftcolor, 872, 917, RGB
        if (finishcraftcolor = 0x228822) {
           totalCraftedrp++
        }
    }
    Sleep, 400

return

CraftDiver:
    ToolTip
    if (IfAdded != "Diver") {
        IfAdded := "Diver"

        MouseMove, 1500, 275, 3
        Sleep, 200
        Click, Left
        Sleep, 200
        Send, ^a
        Sleep, 100
        Send, Diver Potion
        Sleep, 200
        Send {Enter}
        Sleep, 200
        MouseMove, 1500, 367, 3
        Sleep, 500
        Click, Left
        Sleep, 200
        MouseMove, 200, 832, 3
        Sleep, 200
        Click, Left
        Sleep, 200
    }

    MouseMove, 850, 688, 3
    Sleep, 250
    Click, Left
    Sleep, 750
    MouseMove, 1084, 688, 3
    Sleep, 400
    Click, Left
    sleep, 350
    if (toggle) {
        PixelGetColor, finishcraftcolor, 873, 917, RGB
        if (finishcraftcolor = 0x40FF40) {
            totalCrafteddip++
        }
    }
    Sleep, 2000

return

; extra updaters

SelectItem:
    Gui, Submit, NoHide
    selectedItem := AutoCraft
return

ClipType:
    Gui, Submit, NoHide
    clipType := ClipVersion
    IniWrite, %clipType%, %fishSolSettingsFilePath%, Macro, clipType
return

SkipType:
    Gui, Submit, NoHide
    skipType := SkipPotionType
    IniWrite, %skipType%, %fishSolSettingsFilePath%, Macro, skipType
return

CloseCollectionType:
    Gui, Submit, NoHide
    CloseCollectionType := CloseCollectionVersion
    IniWrite, %CloseCollectionType%, %fishSolSettingsFilePath%, Macro, closeCollectionType
return

UpdateUserID:
    Gui, Submit, NoHide
    webhookID := UserIDInput
    IniWrite, %webhookID%, %fishSolSettingsFilePath%, Macro, webhookID
return

OpenNvidiaNotes:
    Gui, NvidiaNotes:New, +AlwaysOnTop, Aura Clip Tutorial
    Gui, NvidiaNotes:Color, 0B0F1A
    Gui, Margin, 0, 0

    Gui, NvidiaNotes:Font, s10 cWhite Bold, Segoe UI
    Gui, NvidiaNotes:Add, Text, x10 y10 w530 h180 BackgroundTrans c0xFFAA00, Requirements for Nvidia:
    Gui, NvidiaNotes:Font, s9 c8892A6 Normal, Segoe UI
    Gui, NvidiaNotes:Add, Text, x13 y30 w530 h180 BackgroundTrans, - Nvidia Overlay (requires an Nvidia GPU)
    Gui, NvidiaNotes:Add, Text, x13 y45 w530 h180 BackgroundTrans, - Instant Replay must be enabled, with the keybind set to ALT + F10
    Gui, NvidiaNotes:Add, Text, x13 y60 w530 h180 BackgroundTrans, - Optimal Replay length: 1 - 2 minutes

    Gui, NvidiaNotes:Font, s10 cWhite Bold, Segoe UI
    Gui, NvidiaNotes:Add, Text, x10 y100 w530 h180 BackgroundTrans c0xFFAA00, Requirements for Discord:
    Gui, NvidiaNotes:Font, s9 c8892A6 Normal, Segoe UI
    Gui, NvidiaNotes:Add, Text, x13 y120 w530 h180 BackgroundTrans, - Discord Clips Enabled
    Gui, NvidiaNotes:Add, Text, x13 y135 w530 h180 BackgroundTrans, - Replay length: 30 seconds - 1 minute
    
    Gui, NvidiaNotes:Font, s10 cWhite Bold, Segoe UI
    Gui, NvidiaNotes:Add, Button, x225 y190 w100 h25 gCloseNvidiaNotes, Close
    Gui, NvidiaNotes:Show, w550 h230
return

CloseNvidiaNotes:
    Gui, NvidiaNotes:Destroy
return

OpenAuraFilter:
    Gui, AuraFilter:New, +AlwaysOnTop, Aura Filter
    Gui, AuraFilter:Color, 041024
    Gui, AuraFilter:Font, s10 cWhite Bold, Segoe UI
    Gui, AuraFilter:Add, Text, x-15 y10 w600 h20 Center BackgroundTrans c0x00D4FF,Toggle which aura will have a webhook/clip. (Requires Aura Detection and Aura Filter)
    Gui, AuraFilter:Font, s9 cWhite Bold
    Gui, AuraFilter:Add, Text, x10 y35 w100 h20 BackgroundTrans c0xFFAA00, Globals: 
    Gui, AuraFilter:Font, s9 cWhite Normal

    itemsPerCol := Ceil(AuraListOrder.MaxIndex() / 3)
    for i, aura in AuraListOrder {
        col := (i - 1) // itemsPerCol
        row := Mod(i - 1, itemsPerCol)
        x := 10 + col * 185
        y := 55 + row * 22
        auraName := aura . "_chk"
        StringReplace, auraName, auraName, -, _, All
        StringReplace, auraNauraNameame, auraName, %A_Space%, _, All
        options := "x" x " y" y " w180 h20 BackgroundTrans c0xCCCCCC v" auraName " gAuraCheckChange"
        if (EnabledAuras[aura])
            options .= " Checked"
        Gui, AuraFilter:Add, CheckBox, %options%, %aura%
    }

    yColumns := 55 + itemsPerCol * 22 + 10
    SaveButtonY := yColumns
    Gui, AuraFilter:Font, s10 cWhite Bold, Segoe UI
    Gui, AuraFilter:Add, Button, x190 y%SaveButtonY% w180 h30 gSaveAuraFilter, Save Aura Filter

    WindowHeight := SaveButtonY + 50
    Gui, AuraFilter:Show, w580 h%WindowHeight%, Aura Filter
return

AuraFilterClose:
    Gui, AuraFilter:Destroy
return

OpenWebhookList:
    Gui, WebhookList:New, +AlwaysOnTop, Webhook Options List
    Gui, Color, 0B0F1A
    Gui, Margin, 0, 0

    Gui, Font, s14 cFFAA00 Bold, Segoe UI
    Gui, Add, Text, x20 y10 w540 h28 BackgroundTrans, Webhook Options
    Gui, Font, s8 c8892A6 Normal, Segoe UI
    Gui, Add, Text, x20 y40 w540 h16 BackgroundTrans, Requires a Discord Webhook URL and/or Discord User ID.

    Gui, Add, Progress, x20 y62 w560 h66 Background131A2B -Theme Disabled
    Gui, Font, s10 cWhite Bold, Segoe UI
    Gui, Add, Text, x35 y74 w415 h20 BackgroundTrans, Macro Start/Stop Message
    Gui, Add, Text, x495 y70 w70 h26 Center +0x200 Background1B2438 gToggleActivationMessage vActivationMessageBtn, Toggle
    Gui, Font, s10 c0xFF4444 Bold, Segoe UI
    Gui, Add, Text, x455 y74 w35 h20 Right BackgroundTrans vActivationMessageStatus, OFF
    Gui, Font, s8 c8892A6 Normal, Segoe UI
    Gui, Add, Text, x35 y102 w530 h16 BackgroundTrans, Message when the macro has started/stopped.

    Gui, Add, Progress, x20 y136 w560 h66 Background131A2B -Theme Disabled
    Gui, Font, s10 cWhite Bold, Segoe UI
    Gui, Add, Text, x35 y148 w415 h20 BackgroundTrans, Aura Detection Ping
    Gui, Add, Text, x495 y144 w70 h26 Center +0x200 Background1B2438 gToggleGlobalTranscendentPing vGlobalTranscendentPingBtn, Toggle
    Gui, Font, s10 c0xFF4444 Bold, Segoe UI
    Gui, Add, Text, x455 y148 w35 h20 Right BackgroundTrans vGlobalTranscendentPingStatus, OFF
    Gui, Font, s8 c8892A6 Normal, Segoe UI
    Gui, Add, Text, x35 y176 w530 h16 BackgroundTrans, Ping user if a global/transcendent is detected.

    Gui, Add, Progress, x20 y210 w560 h66 Background131A2B -Theme Disabled
    Gui, Font, s10 cWhite Bold, Segoe UI
    Gui, Add, Text, x35 y220 w415 h20 BackgroundTrans, Biome Runtime
    Gui, Add, Text, x495 y216 w70 h26 Center +0x200 Background1B2438 gToggleDisplayRuntime vDisplayRuntimeBtn, Toggle
    Gui, Font, s10 c0xFF4444 Bold, Segoe UI
    Gui, Add, Text, x455 y220 w35 h20 Right BackgroundTrans vDisplayRuntimeStatus, OFF
    Gui, Font, s8 c8892A6 Normal, Segoe UI
    Gui, Add, Text, x35 y248 w530 h16 BackgroundTrans, Show runtime in biome webhooks.

    Gui, Add, Progress, x20 y282 w560 h66 Background131A2B -Theme Disabled
    Gui, Font, s10 cWhite Bold, Segoe UI
    Gui, Add, Text, x35 y294 w415 h20 BackgroundTrans, Biome Item Message
    Gui, Add, Text, x495 y290 w70 h26 Center +0x200 Background1B2438 gToggleBiomeItemMessage vBiomeItemMessageBtn, Toggle
    Gui, Font, s10 c0xFF4444 Bold, Segoe UI
    Gui, Add, Text, x455 y294 w35 h20 Right BackgroundTrans vBiomeItemMessageStatus, OFF
    Gui, Font, s8 c8892A6 Normal, Segoe UI
    Gui, Add, Text, x35 y322 w530 h16 BackgroundTrans, Message when the macro uses a biome item.

    Gui, Add, Progress, x20 y356 w560 h126 Background131A2B -Theme Disabled
    Gui, Font, s10 cWhite Bold, Segoe UI
    Gui, Add, Text, x35 y365 w530 h20 BackgroundTrans, Failsafe Messages
    Gui, Font, s9 cWhite Bold, Segoe UI
    Gui, Add, Text, x35 y386 w415 h20 BackgroundTrans, Message if macro triggers fishing failsafe
    Gui, Font, s10 cWhite Bold, Segoe UI
    Gui, Add, Text, x495 y382 w70 h26 Center +0x200 Background1B2438 gToggleFailsafeMessage vFailsafeMessageBtn, Toggle
    Gui, Font, s10 c0xFF4444 Bold, Segoe UI
    Gui, Add, Text, x455 y386 w35 h20 Right BackgroundTrans vFailsafeMessageStatus, OFF
    Gui, Font, s9 cWhite Bold, Segoe UI
    Gui, Add, Text, x35 y418 w415 h20 BackgroundTrans, Ping if macro triggers fishing failsafe
    Gui, Font, s10 cWhite Bold, Segoe UI
    Gui, Add, Text, x495 y414 w70 h26 Center +0x200 Background1B2438 gToggleFailsafeMessagePing vFailsafeMessagePingBtn, Toggle
    Gui, Font, s10 c0xFF4444 Bold, Segoe UI
    Gui, Add, Text, x455 y418 w35 h20 Right BackgroundTrans vFailsafeMessagePingStatus, OFF
    Gui, Font, s9 cWhite Bold, Segoe UI
    Gui, Add, Text, x35 y450 w415 h20 BackgroundTrans, Ping if macro triggers restart failsafe
    Gui, Font, s10 cWhite Bold, Segoe UI
    Gui, Add, Text, x495 y446 w70 h26 Center +0x200 Background1B2438 gToggleRestartMacroFailsafePing vRestartMacroFailsafePingBtn, Toggle
    Gui, Font, s10 c0xFF4444 Bold, Segoe UI
    Gui, Add, Text, x455 y450 w35 h20 Right BackgroundTrans vRestartMacroFailsafePingStatus, OFF
    
    if (ifReplayPlugin) {
        Gui, Add, Progress, x20 y490 w560 h100 Background131A2B -Theme Disabled
        Gui, Font, s10 cWhite Bold, Segoe UI
        Gui, Add, Text, x35 y499 w530 h20 BackgroundTrans, Clip Message
        Gui, Font, s9 cWhite Bold, Segoe UI
        Gui, Add, Text, x35 y526 w415 h20 BackgroundTrans, Webhook message if anything has been clipped
        Gui, Font, s10 cWhite Bold, Segoe UI
        Gui, Add, Text, x495 y522 w70 h26 Center +0x200 Background1B2438 gToggleClipWebhook vClipWebhookBtn, Toggle
        Gui, Font, s10 c0xFF4444 Bold, Segoe UI
        Gui, Add, Text, x455 y526 w35 h20 Right BackgroundTrans vClipWebhookStatus, OFF
        Gui, Font, s9 cWhite Bold, Segoe UI
        Gui, Add, Text, x35 y558 w415 h20 BackgroundTrans, Ping user on clip
        Gui, Font, s10 cWhite Bold, Segoe UI
        Gui, Add, Text, x495 y554 w70 h26 Center +0x200 Background1B2438 gToggleClipWebhookPing vClipWebhookPingBtn, Toggle
        Gui, Font, s10 c0xFF4444 Bold, Segoe UI
        Gui, Add, Text, x455 y558 w35 h20 Right BackgroundTrans vClipWebhookPingStatus, OFF
    }


    UpdateStatus("ClipWebhookStatus", clipWebhook)
    UpdateStatus("ClipWebhookPingStatus", clipWebhookPing)
    UpdateStatus("GlobalTranscendentPingStatus", globalTranscendentPing)
    UpdateStatus("ActivationMessageStatus", activationMessage)
    UpdateStatus("BiomeItemMessageStatus", biomeItemMessage)
    UpdateStatus("FailsafeMessageStatus", failsafeMessage)
    UpdateStatus("FailsafeMessagePingStatus", failsafeMessagePing)
    UpdateStatus("RestartMacroFailsafePingStatus", restartMacroFailsafePing)
    UpdateStatus("DisplayRuntimeStatus", displayRuntime)
    if (ifReplayPlugin) {
        Gui, WebhookList:Show, w600 h600, Webhook Options List
    } else {
        Gui, WebhookList:Show, w600 h492, Webhook Options List
    }
return

WebhookListClose:
    Gui, WebhookList:Destroy
return

OpenRestartMacroOptions:
    Gui, RestartMacroOptions:New, +AlwaysOnTop, Restart Macro Failsafe Options
    Gui, Color, 0B0F1A
    Gui, Margin, 0, 0

    Gui, Font, s14 cFFAA00 Bold, Segoe UI
    Gui, Add, Text, x30 y10 w540 h28 BackgroundTrans, Restart Options
    Gui, Font, s8 c8892A6 Normal, Segoe UI
    Gui, Add, Text, x30 y40 w540 h16 BackgroundTrans, Customize what you want the Restart Macro Failsafe to do.

    Gui, Font, s9 cWhite Bold, Segoe UI
    Gui, Add, Text, x31 y70 w350 h20 BackgroundTrans, How long of inactivity before the macro restarts? (Minutes):
    Gui, Font, s10 cBlack Bold, Segoe UI
    Gui, Add, Edit, x31 y88 w60 h22 -E0x200 -Border BackgroundWhite Number vRestartMacroFailsafeTimeInput gUpdateRestartMacroTime, %restartMacroFailsafeTime%

    Gui, Add, Progress, x20 y136 w560 h70 Background131A2B -Theme Disabled
    Gui, Font, s10 cWhite Bold, Segoe UI
    Gui, Add, Text, x31 y150 w350 h20 BackgroundTrans, Auto-Rejoin Private Server
    Gui, Font, s10 cWhite Bold, Segoe UI
    Gui, Add, Text, x481 y150 w70 h26 Center +0x200 Background1B2438 gToggleAutoRejoin vAutoRejoinBtn, Toggle
    Gui, Font, s10 c0xFF4444 Bold, Segoe UI
    Gui, Add, Text, x441 y154 w35 h20 Right BackgroundTrans vAutoRejoinStatus, OFF
    Gui, Font, s8 c8892A6 Normal, Segoe UI
    Gui, Add, Text, x31 y180 w530 h28 BackgroundTrans, Automatically detects if you've disconnected through Roblox's logs and rejoins the private server link.

    UpdateStatus("AutoRejoinStatus", autoRejoin)
    Gui, RestartMacroOptions:Show, w600 h220, Restart Macro Options List
return


OpenRestartMacroOptionsClose:
    Gui, RestartMacroOptions:Destroy
return

DownloadAuras:
    AurasURL := "https://raw.githubusercontent.com/knowaery/Aery-s-fishSol/main/AuraList.ini"
    try {
        UrlDownloadToFile, %AurasURL%, %fishSolAuraFilePath%
    } catch {
        if !FileExist(fishSolAuraFilePath) {
            MsgBox, 16, Error, Failed to get Aura List.
            return
        }
    }

    LoadAuraLists(true)
    MsgBox, 64, Information, Successfully downloaded Aura List to %A_ScriptDir%
return


OpenAuras:
    LoadAuraLists(false)
    Gui, OpenedAuraList:Destroy
    Gui, OpenedAuraList:New, +AlwaysOnTop, Aura List
    Gui, OpenedAuraList:Color, 041024
    Gui, OpenedAuraList:Margin, 10, 10

    updatedLabel := (auraLastUpdated != "") ? auraLastUpdated : "Last Updated: Unknown"
    Gui, OpenedAuraList:Font, s8 c0xFFAA00 Bold, Segoe UI
    Gui, OpenedAuraList:Add, Text, x10 y10 w560 h18 BackgroundTrans vAuraLastUpdatedText, %updatedLabel%

    tabY := 32
    tabW := 560
    maxRows := Max(CalcAuraRows(AuraListOrder, 3), CalcAuraRows(AuraListTransOrder, 3), CalcAuraRows(AuraListEventGlobalOrder, 3), CalcAuraRows(AuraListEventTransOrder, 3))
    if (maxRows < 2)
        maxRows := 2

    contentStartY := tabY + 34
    yColumns := contentStartY + maxRows * 22 + 12
    tabH := yColumns - tabY + 10

    Gui, OpenedAuraList:Font, s9 cWhite Bold, Segoe UI
    Gui, OpenedAuraList:Add, Tab2, x10 y%tabY% w%tabW% h%tabH% vOpenedAuraTabs, Globals|Transcendents|Event Globals|Event Transcendents

    Gui, OpenedAuraList:Tab, Globals
    Gui, OpenedAuraList:Font, s9 cWhite Bold, Segoe UI
    Gui, OpenedAuraList:Add, Text, x20 y%contentStartY% w150 h20 BackgroundTrans c0xFFAA00, Globals:
    RenderAuraTabGrid(AuraListOrder, 20, contentStartY + 22, 3)

    Gui, OpenedAuraList:Tab, Transcendents
    Gui, OpenedAuraList:Font, s9 cWhite Bold, Segoe UI
    Gui, OpenedAuraList:Add, Text, x20 y%contentStartY% w180 h20 BackgroundTrans c0xFFAA00, Transcendents:
    RenderAuraTabGrid(AuraListTransOrder, 20, contentStartY + 22, 3)

    Gui, OpenedAuraList:Tab, Event Globals
    Gui, OpenedAuraList:Font, s9 cWhite Bold, Segoe UI
    Gui, OpenedAuraList:Add, Text, x20 y%contentStartY% w180 h20 BackgroundTrans c0xFFAA00, Event Globals:
    RenderAuraTabGrid(AuraListEventGlobalOrder, 20, contentStartY + 22, 3)

    Gui, OpenedAuraList:Tab, Event Transcendents
    Gui, OpenedAuraList:Font, s9 cWhite Bold, Segoe UI
    Gui, OpenedAuraList:Add, Text, x20 y%contentStartY% w200 h20 BackgroundTrans c0xFFAA00, Event Transcendents:
    RenderAuraTabGrid(AuraListEventTransOrder, 20, contentStartY + 22, 3)

    Gui, OpenedAuraList:Tab

    WindowHeight := tabY + tabH + 14
    Gui, OpenedAuraList:Show, w580 h%WindowHeight%, Aura List
return

CalcAuraRows(auraArr, cols) {
    count := IsObject(auraArr) ? auraArr.Length() : 0
    if (count <= 0)
        return 1
    return Ceil(count / cols)
}

RenderAuraTabGrid(auraArr, startX, startY, cols := 3) {
    count := IsObject(auraArr) ? auraArr.Length() : 0
    if (count <= 0) {
        Gui, OpenedAuraList:Font, s9 c8892A6 Normal, Segoe UI
        Gui, OpenedAuraList:Add, Text, x%startX% y%startY% w300 h20 BackgroundTrans, No auras listed in AuraList.ini yet.
        return
    }

    itemsPerCol := Ceil(count / cols)
    Gui, OpenedAuraList:Font, s9 c8892A6 Normal, Segoe UI
    for i, aura in auraArr {
        col := (i - 1) // itemsPerCol
        row := Mod(i - 1, itemsPerCol)
        x := startX + col * 180
        y := startY + row * 22
        Gui, OpenedAuraList:Add, Text, x%x% y%y% w175 h20 BackgroundTrans, %aura%
    }
}

OpenAurasClose:
    Gui, OpenedAuraList:Destroy
return


StartAutoClicker:
    Gui, Submit, NoHide

    if (autoClicker)
        return

    autoClicker := true

    GuiControl, Disable, AutoClickStart
    GuiControl, Enable, AutoClickStop
    GuiControl,, AutoClickerStatus, ON
    GuiControl, +c0x00DD00, AutoClickerStatus

    autoClickDelayMS := AutoClickDelay * 1000
    SetTimer, AutoClickTick, %autoClickDelayMS%
return

StopAutoClicker:
    autoClicker := false

    SetTimer, AutoClickTick, Off

    GuiControl, Enable, AutoClickStart
    GuiControl, Disable, AutoClickStop
    GuiControl,, AutoClickerStatus, OFF
    GuiControl, +c0xFF4444, AutoClickerStatus
return

AutoClickTick:
    Click
return

AuraBiomeDetect:
global webhookURL, webhookID, clipWebhookPing, prevState, prevBiome, biome, manualResponse, autoRejoin, disconnected, lastDisconnectLine

    logDir := LocalAppData "\Roblox\logs"

    newestTime := 0
    newestFile := ""
    Loop, Files, %logDir%\*.log, F
    {
        if (A_LoopFileTimeModified > newestTime) {
            newestTime := A_LoopFileTimeModified
            newestFile := A_LoopFileFullPath
        }
    }

    if !newestFile
        return

    file := FileOpen(newestFile, "r")
    if !IsObject(file)
        return

    size := file.Length
    chunkSize := 10240
    if (size > chunkSize)
        file.Seek(-chunkSize, 2)
    content := file.Read()
    file.Close()

    lines := StrSplit(content, "`n")
    disconnectPhrase := "Client:Disconnect"
    foundNewDisconnect := false
    Loop % lines.MaxIndex()
    {
        line := Trim(lines[lines.MaxIndex() - A_Index + 1], " `r`n")
        if (line = "")
            continue
        if InStr(line, disconnectPhrase) {
            if (line != lastDisconnectLine) {
                lastDisconnectLine := line
                foundNewDisconnect := true
            }
            break
        }
    }

    if (toggle && foundNewDisconnect && autoRejoin) {
        disconnected := true
    }

    regexLine := """state"":""((?:\\.|[^""])*)"".*?""largeImage"":\{""hoverText"":""((?:\\.|[^""])*)"""
    Loop % lines.MaxIndex()
    {
        line := lines[lines.MaxIndex() - A_Index + 1]
        if InStr(line, "[BloxstrapRPC]")
        {
            if RegExMatch(line, regexLine, m) {
                state := m1
                biome := m2
                break
            }
        }
    }

    if (auraDetection) {
        if (state && state != "In Main Menu" && state != "Equipped _None_" && state != prevState) {
            manualResponse := false
            if (prevState != "None") {
                needle := Chr(92) Chr(34)
                pos1 := InStr(state, needle)
                auraName := (pos1 ? (pos2 := InStr(state, needle, false, pos1 + StrLen(needle))) && pos2>pos1 ? SubStr(state, pos1 + StrLen(needle), pos2 - (pos1 + StrLen(needle))) : state : state)

                time := A_NowUTC
                timestamp := SubStr(time,1,4) "-" SubStr(time,5,2) "-" SubStr(time,7,2) "T" SubStr(time,9,2) ":" SubStr(time,11,2) ":" SubStr(time,13,2) ".000Z"

                auraName := StrReplace(auraName, "\", "\\")
                auraName := StrReplace(auraName, """", "\""")
                
                currentBiomeLabel := (biome != "" ? biome : "None")
                currentBiomeLabel := StrReplace(currentBiomeLabel, "\", "\\")
                currentBiomeLabel := StrReplace(currentBiomeLabel, """", "\""")

                if (!IsTranscendentAura(auraName) && auraName != "Nothing") {
                    auraLine := "**Aura Equipped - " auraName "**\n**Biome - " currentBiomeLabel "**"
                    if (!IsGlobalAura(auraName) && (!auraFilter || !EnabledAuras[auraName])) { ; normal auras
                        SendWebhook2(auraLine)
                    } else if (auraFilter) {
                        if (IsGlobalAura(auraName) && EnabledAuras[auraName] && !manualResponse) {
                            SendWebhook2(auraLine)
                        } else if (IsGlobalAura(auraName) && !EnabledAuras[auraName] && !manualResponse) {
                            SendWebhook2(auraLine)
                        }
                    } else if (!auraFilter) { ; no aura filter, checks global list
                        if (IsGlobalAura(auraName) && !manualResponse) {
                            SendWebhook2(auraLine)
                        }
                    }
                }

                if (auraData.HasKey(auraName)) {
                    data := auraData[auraName]
                    if (!manualResponse) {
                        msg := data.msg auraName "**\n**Biome: " currentBiomeLabel "**"
                        if (data.monarch)
                            SendWebhookMonarch(msg, data.color, "")
                        else
                            SendWebhook2(msg, data.color, "")
                    }
                }

                if (ifReplayPlugin) {
                    if (auraFilter) {
                        if (IsGlobalAura(auraName) && EnabledAuras[auraName] && detectGlobal && !manualResponse) {
                            SetTimer, ClipMethod, -%triggerDelayGlobal%
                            decideAuraClip := true
                            ShowClipTextGlobal()
                        }
                    } else {
                        if (IsGlobalAura(auraName) && detectGlobal && !manualResponse) {
                            SetTimer, ClipMethod, -%triggerDelayGlobal%
                            decideAuraClip := true
                            ShowClipTextGlobal()
                        }
                    }

                    if (IsTranscendentAura(auraName) && detectTrans && !manualResponse) {
                        SetTimer, ClipMethod, -%triggerDelayTrans%
                        decideAuraClip := true
                        ShowClipTextTrans()
                    }
                }

                    if (toggle && autoUnequip && auraName != %unequipAura%) {
                            pendingUnequip := true
                        }
                    }

                    prevState := state
                    decideAuraClip := false
                    }
                }

            
    
        
            if (autoWarp || biomeDetect) {
                if (biome && biome != "" && biome != prevBiome) {
                    if (biomeDetect && toggle) {
                        runTimeDisplay := displayRuntime ? FormatRuntime(GetRuntime()) : ""

                    ; end
                    if ((prevBiome != "" && prevBiome != "Normal") && (biome != prevBiome)) {
                        if (biomeData.HasKey(prevBiome)) {
                            endColor := biomeData[prevBiome].color
                        }

                        endwebhookTime := A_NowUTC
                        endTimestamp := SubStr(endwebhookTime,1,4) "-" SubStr(endwebhookTime,5,2) "-" SubStr(endwebhookTime,7,2) "T" SubStr(endwebhookTime,9,2) ":" SubStr(endwebhookTime,11,2) ":" SubStr(endwebhookTime,13,2) ".000Z"
                        endwebhookUnix := A_NowUTC
                        EnvSub, endwebhookUnix, 19700101000000, Seconds

                        if (displayRuntime) {
                            enddescription := "> ### Biome Ended - " prevBiome "\n> " runTimeDisplay " "
                        } else {
                            enddescription := "> ### Biome Ended - " prevBiome " "
                        }

                        endJson := "{"
                        . """embeds"": ["
                        . "  {"
                        . "    ""title"": ""<t:" endwebhookUnix ":F> (<t:" endwebhookUnix ":R>)"","
                        . "    ""description"": """ enddescription ""","
                        . "    ""color"": " endColor ","
                        . "    ""footer"": {""text"": ""Aery's fishSol V2-1"", ""icon_url"": ""https://github.com/knowaery/Aery-s-fishSol/raw/main/img/aery.png""},"
                        . "    ""timestamp"": """ endTimestamp """"
                        . "  }"
                        . "],"
                        . """content"": """""
                        . "}"

                        endHttp := ComObjCreate("WinHttp.WinHttpRequest.5.1")
                        endHttp.Open("POST", webhookURL, false)
                        endHttp.SetRequestHeader("Content-Type", "application/json")
                        try endHttp.Send(endJson)
                    }

                    
                    ; start
                    if ((biome != "" || biome = "GLITCHED" || biome = "DREAMSPACE" || biome = "CYBERSPACE" || biome = "SINGULARITY") && biome != "NORMAL") {
                        if (biomeData.HasKey(biome)) {
                            biomeColor    := biomeData[biome].color
                            thumbnail_url := biomeData[biome].thumbnail
                        }

                        startwebhookTime := A_NowUTC
                        startTimestamp := SubStr(startwebhookTime,1,4) "-" SubStr(startwebhookTime,5,2) "-" SubStr(startwebhookTime,7,2) "T" SubStr(startwebhookTime,9,2) ":" SubStr(startwebhookTime,11,2) ":" SubStr(startwebhookTime,13,2) ".000Z"
                        startwebhookUnix := A_NowUTC
                        EnvSub, startwebhookUnix, 19700101000000, Seconds


                        if (biome = "GLITCHED" || biome = "DREAMSPACE" || biome = "CYBERSPACE") {
                            content := "@everyone"
                        } else {
                            content := ""
                        }

                        if (displayRuntime) {
                            description := "> ## Biome Started - " biome "\n> ### [Join Server](" privateServerLink ")\n> " runTimeDisplay "  "
                        } else {
                            description := "> ## Biome Started - " biome "\n> ### [Join Server](" privateServerLink ")  "
                        }

                        json := "{"
                        . """embeds"": ["
                        . "  {"
                        . "    ""title"": ""<t:" startwebhookUnix ":F> (<t:" startwebhookUnix ":R>)"","
                        . "    ""description"": """ description ""","
                        . "    ""color"": " biomeColor ","
                        . "    ""thumbnail"": {""url"": """ thumbnail_url """},"
                        . "    ""footer"": {""text"": ""Aery's fishSol V2-1"", ""icon_url"": ""https://github.com/knowaery/Aery-s-fishSol/raw/main/img/aery.png""},"
                        . "    ""timestamp"": """ startTimestamp """"
                        . "  }"
                        . "],"
                        . """content"": """ content """"
                        . "}"

                        http := ComObjCreate("WinHttp.WinHttpRequest.5.1")
                        http.Open("POST", webhookURL, false)
                        http.SetRequestHeader("Content-Type", "application/json")
                        try http.Send(json)
                    }
                }

                if (biome = "CYBERSPACE" && toggle && autoWarp && (prevBiome != "CYBERSPACE" || prevBiome = "")) {
                    pendingSkips := true
                }

                if ((toggle) && (detectGlobal || detectTrans) && (prevBiome = "GLITCHED" || prevBiome = "DREAMSPACE" || prevBiome = "CYBERSPACE") && (biome != prevBiome)) {
                    ClipBiome()
                }

                prevBiome := biome
                cancelRareBiomeWebhook := false
            }
        }

        if (toggle && disconnected && autoRejoin) {
            disconnected := false
            SendWebhook("Disconnect detected through logs...", 0)
            toggle := false
            SetTimer, DoMouseMove, Off
            SetTimer, UpdateGUI, Off
            Send, {w up}
            Send, {a up}
            Send, {s up}
            Send, {d up}
            Send, {space up}
            Send, {e up}
            Send, {esc up}
            Send, {r up}
            sleep, 300
            RunRejoin()
        }
return


F1::
    GoSub, StartScript
return


F2::
    GoSub, StartAutoCraft
return

F3::
    GoSub, StopScript
return

F4::
global manualResponse, auraName

    manualResponse := true

        if ((detectGlobal || detectTrans) && auraDetection) {
            SetTimer, ClipMethod, Off
            SetTimer, AuraBiomeDetect, Off
        if (clipWebhook && IsGlobalAura(auraName) && decideAuraClip) {
                try SendWebhook(auraName " Clip Canceled.",  14495300)
        }
        ToolTip, Detection Restarting in 2 Seconds..., 870, 10
        sleep, 1000
        ToolTip, Detection Restarting in 1 Seconds..., 870, 10
        sleep, 1000
        ToolTip
        SetTimer, AuraBiomeDetect, 1000
    }
return

F6::
    RunRejoin2()
return

F7::
    RunRejoin()
return

DoMouseMove:
if (toggle) {
    global pathingMode
    global privateServerLink
    global globalFailsafeTimer
    global azertyPathing
    global autoUnequip
    global strangeController
    global biomeRandomizer
    global strangeControllerTime
    global biomeRandomizerTime
    global strangeControllerInterval
    global biomeRandomizerInterval
    global strangeControllerLastRun
    global biomeRandomizerLastRun
    global startTick
    global failsafeWebhook
    global pathingWebhook
    loopCount := 0
    keyW := azertyPathing ? "z" : "w"
    keyA := azertyPathing ? "q" : "a"
    restartPathing := false
    Loop {
        if (!toggle) {
            break
        }

        if (autoWarp && pendingSkips) {
            if (skipType = "Transcendent Potion") {
                SendWebhookForcePing("Popping Transcendent Potion", 0)
            } else {
                try SendWebhookForcePing("Popping Warp Potion", 0)
            }
            PopSkips()
            pendingSkips := false
        }

        if (pendingUnequip = true) {
            sleep, 1000
            if (useSpecialAura && autoUnequip) {
            DoUseSpecialAura()
            } else if (autoUnequip && !useSpecialAura) {
                DoAutoUnequip()
            }
            pendingUnequip := false
        }
        ; SC Toggle
        if (strangeController) {
            elapsed := A_TickCount - startTick
            if (strangeControllerLastRun = 0 && elapsed >= strangeControllerTime) {
                RunStrangeController()
                strangeControllerLastRun := elapsed
            } else if (strangeControllerLastRun > 0 && (elapsed - strangeControllerLastRun) >= strangeControllerInterval) {
                RunStrangeController()
                strangeControllerLastRun := elapsed
            }
        }

        ; BR Toggle
        if (biomeRandomizer) {
            elapsed := A_TickCount - startTick
            if (biomeRandomizerLastRun = 0 && elapsed >= biomeRandomizerTime) {
                RunBiomeRandomizer()
                biomeRandomizerLastRun := elapsed
            } else if (biomeRandomizerLastRun > 0 && (elapsed - biomeRandomizerLastRun) >= biomeRandomizerInterval) {
                RunBiomeRandomizer()
                biomeRandomizerLastRun := elapsed
            }
        }

        ; Biome Selector Toggle
        if (biomeSelector) {
            elapsed := A_TickCount - startTick
            if (biomeSelectorLastRun = 0 && elapsed >= biomeSelectorTime) {
                RunBiomeSelector()
                biomeSelectorLastRun := elapsed
            } else if (biomeSelectorLastRun > 0 && (elapsed - biomeSelectorLastRun) >= biomeSelectorInterval) {
                RunBiomeSelector()
                biomeSelectorLastRun := elapsed
            }
        }
        PixelGetColor, deletebutton, 1106, 919, RGB
        if (deletebutton = 0xFF5A5D && !sentstoragefull) {
            try SendWebhookForcePing("Max Storage Detected", 0)
            sentstoragefull := true
        }
    

    loopCount++
    if (loopCount > maxLoopCount) {
            Send, {Esc}
            Sleep, 650
            Send, R
            Sleep, 650
            Send, {Enter}
            sleep 3000
        if (closeCollectionType = "\ Key/UI Navigation") {
            sleep, 1000
            MouseMove, 47, 467, 3
            sleep 220
            Click, Left
            sleep 320
            Send, {\}
            sleep, 400
            Send, {Enter}
            sleep 320
            Send, {\}
            sleep, 350
            Click, WheelUp 80
            sleep 500
            Click, WheelDown 45
            sleep 300
        } else if (closeCollectionType = "Click") {
            sleep, 1000
            MouseMove, 47, 467, 3
            sleep 220
            Click, Left
            sleep 220
            MouseMove, 382, 126, 3
            sleep 220
            Click, Left
            sleep 220
            Click, WheelUp 80
            sleep 500
            Click, WheelDown 45
            sleep 300
        }

            ; VIP Pathing
            Send, {%keyW% Down}
            Send, {%keyA% Down}
            sleep 4150
            Send, {%keyW% Up}
            sleep 600
            Send {%keyA% Up}
            sleep 200
            Send {%keyW% Down}
            sleep 400
            Send {%keyW% Up}
            sleep 300
            Send {d Down}
            sleep 180
            Send {d Up}
            sleep 150
            Send {%keyW% Down}
            sleep 1100
            Send {%keyW% Up}
            sleep 300
            Send {s Down}
            sleep 300
            Send {s Up}
            sleep 300
            Send {Space Down}
            sleep 25
            Send {%keyW% Down}
            sleep 1200
            Send {Space Up}
            sleep 200
            Send {%keyW% Up}
            sleep 300
            Loop 3 {
            PixelSearch, px, py, 920, 658, 999, 679, 0x7bff8e, 3, Fast RGB
            if (ErrorLevel != 1) {
                MouseMove, 960, 670, 3
                sleep 200
                MouseClick, Left
                sleep 200
                MouseMove, 1417, 395, 3
                sleep 200
                MouseClick, Left
                sleep 200
            } else {
                    break
                }
            }
            Send {e Down}
            sleep 300
            Send {e Up}
            sleep 300
            MouseMove, 956, 803, 3
            sleep 50
            MouseClick, Left
            sleep 50
            MouseClick, Left
            sleep 200
            MouseMove, 956, 938, 3
            sleep 200
            MouseClick, Left
            sleep 800
            loopCount := 0

        while (loopCount < fishingLoopCount) {
            MouseMove, 828, 404, 3
            sleep 200
            MouseClick, Left
            sleep 200
            MouseMove, 680, 804, 3
            sleep 200
            MouseClick, Left
            sleep 300
            MouseMove, 801, 626, 3
            sleep 200
            MouseClick, Left
            sleep 1000
            loopCount++
        }

            MouseMove, 1458, 266, 3
            sleep 200
            MouseClick, Left
            sleep 200
            Send, {%keyA% Down}
            sleep 1200
            Send, {%keyA% Up}
            sleep 75
            Send, {%keyW% Down}
            sleep 2200
            Send, {%keyA% Down}
            sleep 850
            Send, {%keyA% Up}
            sleep 300
            Send, {%keyW% Up}
            loopCount := 0
        }

        MouseMove, 862, 843, 3
        Sleep 300
        MouseClick, Left
        sleep 300
        barColor := 0
        otherBarColor := 0

        ; Check for white pixel
        startWhitePixelSearch := A_TickCount
        if (globalFailsafeTimer = 0) {
        globalFailsafeTimer := A_TickCount
        }
        fishingFailsafeRan := false
        failsafeTime := 0
        Loop {
        PixelGetColor, color, 1176, 836, RGB
        if (color = 0xFFFFFF) {
        MouseMove, 950, 880, 3
        ; Get randomized bar color
        Sleep 50
        PixelGetColor, barColor, 955, 767, RGB
        SetTimer, DoMouseMove, Off
        globalFailsafeTimer := 0
        break
        }

        ; Fishing Failsafe
        if (A_TickCount - startWhitePixelSearch > (fishingFailsafeTime * 1000) && !fishingFailsafeRan) {
        MouseMove, 1350, 941, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 1167, 476, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 1113, 342, 3
        sleep 300
        MouseClick, left
        sleep 300
        MouseMove, 851, 832, 3
        sleep 300
        MouseClick, Left
        fishingFailsafeRan := true
        failsafeTime := A_TickCount
        if (failsafeMessage && failsafeMessagePing) {
            try SendWebhookForcePing("Fishing Failsafe Activated", 14495300)
        } else if (failsafeMessage && !failsafeMessagePing) {
            try SendWebhook("Fishing Failsafe Activated", 14495300)
        }
        }

        restartDelayMs := (Max(1, restartMacroFailsafeTime) * 60 - fishingFailsafeTime) * 1000
        if (restartMacroFailsafe && failsafeTime > 0 && A_TickCount - failsafeTime > restartDelayMs) {
        if (restartMacroFailsafePing) {
            try SendWebhookForcePing("Restart Macro Failsafe Activated - Restarting Macro...", 0)
        } else {
            try SendWebhook("Restart Macro Failsafe Activated - Restarting Macro...", 0)
        }

        toggle := false
        SetTimer, DoMouseMove, Off
        SetTimer, UpdateGUI, Off
        Send, {w up}
        Send, {a up}
        Send, {s up}
        Send, {d up}
        Send, {space up}
        Send, {e up}
        Send, {esc up}
        Send, {r up}
        sleep, 300
        Send, {Esc}
        Sleep, 650
        Send, R
        Sleep, 650
        Send, {Enter}
        sleep 5000
        if (closeCollectionType = "\ Key/UI Navigation") {
            sleep, 1000
            MouseMove, 47, 467, 3
            sleep 220
            Click, Left
            sleep 320
            Send, {\}
            sleep, 400
            Send, {Enter}
            sleep 320
            Send, {\}
            sleep, 350
            Click, WheelUp 80
            sleep 500
            Click, WheelDown 45
            sleep 300
        } else if (closeCollectionType = "Click") {
            sleep, 1000
            MouseMove, 47, 467, 3
            sleep 220
            Click, Left
            sleep 220
            MouseMove, 382, 126, 3
            sleep 220
            Click, Left
            sleep 220
            Click, WheelUp 80
            sleep 500
            Click, WheelDown 45
            sleep 300
        }
        FishingSpotSelling()
        return
        }

        if (!toggle) {
        Return
        }
        }


        ; PixelSearch loop
        startTime := A_TickCount
        Loop {
        if (!toggle)
        break
        if (A_TickCount - startTime > 9000)
        break

        ; Advanced detection
        if (advancedFishingDetection) {
            ErrorLevel := 0
            PixelSearch, leftX, leftY, 757, 767, 1161, 767, barColor, 5, Fast RGB
            if (ErrorLevel = 0) {
                rightX := leftX
                Loop {
                    testX := rightX + 1
                    if (testX > 1161)
                        break
                    PixelGetColor, testColor, %testX%, 767, RGB
                    if (Abs((testColor & 0xFF) - (barColor & 0xFF)) <= 10 && Abs(((testColor >> 8) & 0xFF) - ((barColor >> 8) & 0xFF)) <= 10 && Abs(((testColor >> 16) & 0xFF) - ((barColor >> 16) & 0xFF)) <= 10) {
                        rightX := testX
                    } else {
                        break
                    }
                }
                barWidth := rightX - leftX
                if (barWidth < advancedFishingThreshold) {
                    MouseClick, left
                    sleep 25
                }
            } else {
                MouseClick, left
            }
            sleep 10
        } else {
            ; Normal detection
            ErrorLevel := 0
            PixelSearch, FoundX, FoundY, 757, 762, 1161, 782, barColor, 5, Fast RGB
            if (ErrorLevel = 0) {
            } else {
                MouseClick, left
            }
        }
        }
        sleep 300
        MouseMove, 1113, 342, 3
        Sleep 700
        MouseClick, Left
        sleep 300
        firstfishclick := false
        infiniteclickfailsafe := 0
        cycleCount++

        fixinfiniteclick:
        sleep 300
        MouseMove, 1113, 342, 3
        Sleep 700
        MouseClick, Left
        sleep 300
        firstfishclick := false
        infiniteclickfailsafe := 0
        cycleCount++
    }
}
return

StartScript:
    res := "1080p"
    if (!toggle && offsides != true) {
        Gui, Submit, nohide
        if (MaxLoopInput > 0) {
            maxLoopCount := MaxLoopInput
        }
        if (FishingLoopInput > 0) {
            fishingLoopCount := FishingLoopInput
        }
        toggle := true
        strangeControllerLastRun := 0
        biomeRandomizerLastRun := 0

        if (startTick = "") {
            startTick := A_TickCount
        }
        if (cycleCount = "") {
            cycleCount := 0
        }
        strangeControllerLastRun := 0
        biomeRandomizerLastRun := 0
        IniWrite, %selectedItem2%, %fishSolSettingsFilePath%, Macro, selectedItem2
        IniWrite, %maxLoopCount%, %fishSolSettingsFilePath%, Macro, maxLoopCount
        IniWrite, %fishingLoopCount%, %fishSolSettingsFilePath%, Macro, fishingLoopCount
        WinActivate, ahk_exe RobloxPlayerBeta.exe
        SetTimer, UpdateGUI, 1000
        SetTimer, DoMouseMove, 100
        SetTimer, AuraBiomeDetect, 1000
        if (activationMessage) {
            try SendWebhook(":green_circle: Macro Started!", "7909721")
        }
    }
return

StopScript:
    Send, {w up}
    Send, {a up}
    Send, {s up}
    Send, {d up}
    Send, {space up}
    Send, {e up}
    Send, {esc up}
    Send, {r up}
    Send, {f up}
    send, {shift up}
    if ((toggle || autocrafting) && activationMessage)
        try SendWebhook(":red_circle: Macro Stopped.", "14495300")
    toggle := false
    autocrafting := false
    try Reload
    Sleep, 2000
    ExitApp
return

StartAutoCraft:
    Gui, Submit, NoHide

    if (autocrafting || toggle)
        return

    if (selectedItem = "") {
        ToolTip, Please Select Item To Craft!, 900, 10
        Sleep, 2500
        ToolTip
        return
    }

    IniWrite, %selectedItem%, %fishSolSettingsFilePath%, Macro, selectedItem
    autocrafting := true
    WinActivate, ahk_exe RobloxPlayerBeta.exe

    ToolTip, Crafting will start in 5 seconds..., 900, 10
    Sleep, 1000
    ToolTip, Crafting will start in 4 seconds..., 900, 10
    Sleep, 1000
    ToolTip, Crafting will start in 3 seconds..., 900, 10
    Sleep, 1000
    ToolTip, Crafting will start in 2 seconds..., 900, 10
    Sleep, 1000
    ToolTip, Crafting will start in 1 second..., 900, 10
    Sleep, 1000
    ToolTip
    if (activationMessage) {
        try SendWebhook("Crafting Started on " selectedItem ":tools:", 0)
    }

    SetTimer, CraftSelected, 1000
    SetTimer, AuraBiomeDetect, 1000
return

Dev1NameClick:
if (dev1_website) {
    Run, %dev1_website%
}
return

Dev1LinkClick:
    Run, %dev1_link%
return

dev2NameClick:
if (dev2_website) {
    Run, %dev2_website%
}
return

dev2LinkClick:
    Run, %dev2_link%
return

Dev3NameClick:
if (dev3_website) {
    Run, %dev3_website%
}
return

Dev3LinkClick:
    Run, %dev3_link%
return

Dev4NameClick:
if (dev4_website) {
    Run, %dev4_website%
}
Return

Dev4LinkClick:
    Run, %dev4_link%
return

Dev5NameClick:
if (dev5_website) {
    Run, %dev5_website%
}
Return

Dev5LinkClick:
    Run, %dev5_link%
return

Bonk:
    SetTimer, ResetBonkFunc, Off
    GuiControl,, IMG_Bonk , ./img/nadir_bonk.png
    SoundPlay, ./img/bonk.mp3
    while GetKeyState("LButton", "P")
        sleep 1
    GuiControl,, IMG_Bonk , ./img/nadir_unbonk.png
    SetTimer, ResetBonkFunc, -3000
return

ResetBonkFunc:
    GuiControl,, IMG_Bonk , .img/nadir.png
Return

LazyCheckItemDescription(senstivity, list*) {
    global res
    SetBatchLines, -1
    switch res
    {
        case "1080p":
            CheckItemDescription1080p(senstivity, list)
    }
}

CheckItemDescription1080p(senstivity, list*) {
    global _
    SetBatchLines, -1
    for c, list_color in list
    {
        ErrorLevel := 0
        PixelSearch, x, y, 490, 610, 625, 700, %list_color%, %senstivity%, Fast RGB
        if ErrorLevel = 0
            Continue

        ErrorLevel := 0
        PixelSearch, x, y, 625, 610, 760, 700, %list_color%, %senstivity%, Fast RGB
        if ErrorLevel = 0
            Continue

        ErrorLevel := 0
        PixelSearch, x, y, 490, 700, 625, 790, %list_color%, %senstivity%, Fast RGB
        if ErrorLevel = 0
            Continue

        ErrorLevel := 0
        PixelSearch, x, y, 625, 700, 760, 790, %list_color%, %senstivity%, Fast RGB
        if ErrorLevel != 0
            return false
    }
    return true
}

SelectTab(name) {
    global tabNames
    GuiControl, ChooseString, MainTabs, %name%
    for i, n in tabNames {
        active := (n = name)
        GuiControl, % "+c" (active ? "FFAA00" : "8892A6"), TabBtn_%n%
        GuiControl, % "+c" (active ? "FFAA00" : "131A2B"), TabBar_%n%
    }
}

TabClick:
    SelectTab(SubStr(A_GuiControl, 8))
return

ReleasesClick:
    Run, https://github.com/knowaery/Aery-s-fishSol
return
