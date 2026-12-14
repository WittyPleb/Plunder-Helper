---@meta

-- RuneScape Client API | LuaLS editor definitions only
-- https://developer.runescape.com/rs/getting-started.html
-- Reference snapshot: 2026-12-14. Named game IDs and resources depend on the client and plugin.

---@param format string
---@param ... any
function log(format, ...) end

---@param command string
function ExecuteConsoleCommand(command) end

---@param format string
---@param ... any
---@return string
function formatStr(format, ...) end

---@overload fun(start: Vector2, final: Vector2, t: number): Vector2
---@overload fun(start: Vector3, final: Vector3, t: number): Vector3
---@overload fun(start: Vector4, final: Vector4, t: number): Vector4
---@overload fun(start: Matrix33, final: Matrix33, t: number): Matrix33
---@param start number
---@param final number
---@param t number
---@return number
function lerp(start, final, t) end

---@overload fun(start: Quaternion, final: Quaternion, t: number): Quaternion
---@param start Vector3
---@param final Vector3
---@param t number
---@return Vector3
function slerp(start, final, t) end

---@param value number
---@param min number
---@param max number
---@return number
function clamp(value, min, max) end

---@param min number
---@param max number
---@return number
function random(min, max) end

-- Global tables

---@class ui
ui = {}

---[API reference](https://developer.runescape.com/rs/audio/index.html)
---@class audio
audio = {}

---@overload fun(builtinResourceID: integer, params?: audio.SoundPlaybackParams): audio.SoundInstance?
---@param resource PluginAudioResource
---@param params? audio.SoundPlaybackParams
---@return audio.SoundInstance?
function audio.Play(resource, params) end

---@param soundInstanceID integer
function audio.Stop(soundInstanceID) end

---@overload fun(builtinResourceID: integer)
---@param resource PluginAudioResource
function audio.StopSoundsUsingResource(resource) end

---@class game
game = {}

---@class Event
Event = {}

---@class id
id = {}

---@class config
config = {}

---@class var
var = {}

---[API reference](https://developer.runescape.com/rs/game/world.html)
---@class World
World = {}

---@return boolean
function World.IsAvailable() end

---@return boolean
function World.IsMembers() end

---@return integer
function World.GetPing() end

---@return integer
function World.GetRebootTimer() end

---@return boolean
function World.IsRegion() end

---@param coord CoordGrid
---@return CoordGrid?
function World.GetRegionSourceForCoordGrid(coord) end

---@return Rect?
function World.GetMapSquareBounds() end

---@param level integer
---@param x integer
---@param z integer
---@param heightOffsetType? HeightOffsetType
---@return integer
---@return boolean
function World.GetGroundHeight(level, x, z, heightOffsetType) end

-- Audio

---[API reference](https://developer.runescape.com/rs/audio/index.html)
---@class audio.SoundInstance
---@field isPlaying boolean
---@field isPaused boolean
---@field id integer
local audio_SoundInstance = {}

---@param ticksDelay? integer
function audio_SoundInstance:Start(ticksDelay) end

function audio_SoundInstance:Stop() end

function audio_SoundInstance:Pause() end

function audio_SoundInstance:Resume() end

---[API reference](https://developer.runescape.com/rs/audio/index.html)
---@class audio.SoundPlaybackParams
---@field type audio.SoundType
---@field numLoops integer
---@field volume number
---@field audioBus audio.AudioBus
---@field emitterShape audio.EmitterShape
---@field minDistance number
---@field maxDistance number
---@field origin Vector3
---@field level integer
---@field samplingRate integer
---@field delayTick integer
audio.SoundPlaybackParams = {}

---@return audio.SoundPlaybackParams
function audio.SoundPlaybackParams.new() end

-- Client options

---[API reference](https://developer.runescape.com/rs/core/clientoptions.html)
---@class ClientOption
---@field hasLabels boolean
---@field isToggle boolean
---@field isModifiable boolean
---@field setting integer
---@field min integer
---@field max integer
---@field minMaxRange [integer, integer]
local ClientOption = {}

---@param setting integer
---@return boolean
function ClientOption:Set(setting) end

---@param setting integer
---@return boolean
function ClientOption:CheckIsValidSetting(setting) end

---@param setting integer
---@return string?
function ClientOption:GetLabel(setting) end

-- Event payloads

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class LogicEvent
---@field logicTick integer

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class DrawEvent
---@field timeDeltaSecs number

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class OptionalDependencyChangedEvent
---@field pluginIdentifier string
---@field enabled boolean

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class OptionalPermissionChangedEvent
---@field permissionName string
---@field enabled boolean

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class KeyUpEvent
---@field gameKey GameKey
---@field systemKey SystemKey
---@field modifiers integer
---@field timestamp integer

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class KeyDownEvent
---@field isRepeat boolean
---@field gameKey GameKey
---@field systemKey SystemKey
---@field modifiers integer
---@field timestamp integer

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class KeyTypedEvent
---@field char integer
---@field modifiers integer
---@field timestamp integer

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class VarTransmitEvent
---@field var VarType
---@field oldValue integer|string
---@field newValue integer|string

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class ChatMessageEvent
---@field chatMessage string
---@field senderNameUnfiltered string
---@field senderNameFiltered string
---@field senderNameSimple string
---@field chatType ChatType
---@field timestamp integer

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class PlayerEntityAddedEvent
---@field playerEntity PlayerEntity
---@field entityType EntityType

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class PlayerEntityRemovedEvent
---@field playerEntity PlayerEntity
---@field entityType EntityType

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class NPCEntityAddedEvent
---@field npcEntity NPCEntity
---@field entityType EntityType

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class NPCEntityRemovedEvent
---@field npcEntity NPCEntity
---@field entityType EntityType

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class ObjStackEntityAddedEvent
---@field objStackEntity ObjStackEntity
---@field entityType EntityType
---@field objType ObjType
---@field count integer
---@field isOwner boolean

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class ObjStackEntityRemovedEvent
---@field objStackEntity ObjStackEntity
---@field entityType EntityType
---@field objType ObjType
---@field count integer
---@field isOwner boolean

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class ObjStackEntityChangedEvent
---@field objStackEntity ObjStackEntity
---@field entityType EntityType
---@field objType ObjType
---@field oldCount integer
---@field newCount integer
---@field isOwner boolean

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class WindowFocusChangedEvent
---@field hasFocus boolean

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class GameStateChangedEvent
---@field oldState GameState
---@field newState GameState

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class EntityDrawEvent
---@field entityType EntityType
---Only the field matching entityType is populated.
---@field npcEntity? NPCEntity
---@field playerEntity? PlayerEntity
---@field objStackEntity? ObjStackEntity

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class WindowSizeChangedEvent
---@field oldWidth integer
---@field oldHeight integer
---@field newWidth integer
---@field newHeight integer

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class SkillTransmitEvent
---@field skill SkillType
---@field oldXP integer
---@field newXP integer
---@field oldGameplayLevel integer
---@field newGameplayLevel integer

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class RunEnergyTransmitEvent
---@field oldRunEnergy integer
---@field newRunEnergy integer

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class RunWeightTransmitEvent
---@field oldRunWeight integer
---@field newRunWeight integer

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class MiniMenuOpenedEvent
---@field miniMenu MiniMenu

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class MiniMenuClosedEvent
---@field miniMenu MiniMenu

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class MiniMenuReadyEvent
---@field miniMenu MiniMenu

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class MiniMenuEntryAddedEvent
---@field entry MiniMenuEntry

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class MiniMenuEntrySelectedEvent
---@field entry MiniMenuEntry

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class LocAddedEvent
---@field config LocType
---@field shapeType LocShapeType
---@field rotationType RotationType
---@field coordGrid CoordGrid
---@field overrideTransform boolean
---@field transformTranslate Vector3
---@field transformRotation Vector3
---@field transformScale Vector3

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class LocRemovedEvent
---@field shapeType LocShapeType
---@field rotationType RotationType
---@field coordGrid CoordGrid

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class LocCustomisedEvent
---@field config LocType
---@field shapeType LocShapeType
---@field rotationType RotationType
---@field coordGrid CoordGrid
---@field customModels integer[]
---@field customColours integer[]
---@field customMaterials integer[]

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class LocAnimationEvent
---@field shapeType LocShapeType
---@field rotationType RotationType
---@field coordGrid CoordGrid
---@field animation SeqType?
---@field animationDelay integer

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class InventoryAddedEvent
---@field inv InvType

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class InventoryUpdatedEvent
---@field inv InvType
---@field slotsUpdated integer[]

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class InventoryRemovedEvent
---@field inv InvType

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class GrandExchangeOfferUpdatedEvent
---@field slot integer
---@field listing GrandExchangeOffer

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class WorldCreatedEvent
---@field mapSquareMinX integer
---@field mapSquareMinZ integer
---@field mapSquareMaxX integer
---@field mapSquareMaxZ integer

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class RegionCreatedEvent
---@field mapSquareMinX integer
---@field mapSquareMinZ integer
---@field mapSquareMaxX integer
---@field mapSquareMaxZ integer
---@field regionGridCorner CoordGrid
---@field regionGridWidth integer
---@field regionGridLength integer

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class SettingsLayerReadyEvent
---@field component ui.Layer

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@class ContentLayerReadyEvent
---@field component ui.Layer

-- Core services

---[API reference](https://developer.runescape.com/rs/core/http.html)
---@class HTTPRequest
---@field data string
---@field header string
---@field cancelled boolean
---@field finished boolean
---@field successful boolean
---@field failed boolean
---@field timedOut boolean
---@field responseCode integer
---@field errorCode integer
---@field errorInfo string
---@field progress number?
---@field url string
---@field downloadedBytes integer
---@field downloadTotalBytes integer
HTTPRequest = {}

---@param baseURL PluginURL
---@param path? string
---@return HTTPRequest
function HTTPRequest.new(baseURL, path) end

---@param completionCallback? fun(self: HTTPRequest)
---@param progressCallback? fun(self: HTTPRequest)
function HTTPRequest:Get(completionCallback, progressCallback) end

---@param data string
---@param completionCallback? fun(self: HTTPRequest)
---@param progressCallback? fun(self: HTTPRequest)
function HTTPRequest:Post(data, completionCallback, progressCallback) end

function HTTPRequest:Cancel() end

---@param key string
---@param value string
function HTTPRequest:AddHeader(key, value) end

---[API reference](https://developer.runescape.com/rs/core/keyboard.html)
---@class Keyboard
Keyboard = {}

---@return boolean
function Keyboard.IsAvailable() end

---@return boolean
function Keyboard.IsBlocked() end

---@return boolean
function Keyboard.IsShiftDown() end

---@return boolean
function Keyboard.IsControlDown() end

---@return boolean
function Keyboard.IsAltDown() end

---@return boolean
function Keyboard.IsMetaDown() end

---@param key GameKey
---@return boolean
function Keyboard.IsGameKeyDown(key) end

---@return GameKey[]
function Keyboard.GetGameKeysDown() end

---[API reference](https://developer.runescape.com/rs/core/mouse.html)
---@class Mouse
Mouse = {}

---@return boolean
function Mouse.IsAvailable() end

---@return Vector2?
function Mouse.GetPosition() end

---@return integer?
function Mouse.GetX() end

---@return integer?
function Mouse.GetY() end

---[API reference](https://developer.runescape.com/rs/core/persistentdb.html)
---@class PersistentDB
PersistentDB = {}

---@param key string
---@return boolean|integer|number|string|table?
function PersistentDB:Get(key) end

---@param key string
---@return boolean?
function PersistentDB:GetBool(key) end

---@param key string
---@return integer?
function PersistentDB:GetInt(key) end

---@param key string
---@return number?
function PersistentDB:GetFloat(key) end

---@param key string
---@return string?
function PersistentDB:GetString(key) end

---@param key string
---@return table?
function PersistentDB:GetStructuredData(key) end

---@param key string
---@param value boolean|integer|number|string|table
---@return boolean
function PersistentDB:Set(key, value) end

---@param key string
---@param value boolean
---@return boolean
function PersistentDB:SetBool(key, value) end

---@param key string
---@param value integer
---@return boolean
function PersistentDB:SetInt(key, value) end

---@param key string
---@param value number
---@return boolean
function PersistentDB:SetFloat(key, value) end

---@param key string
---@param value string
---@return boolean
function PersistentDB:SetString(key, value) end

---@param key string
---@param value table
---@return boolean
function PersistentDB:SetStructuredData(key, value) end

---@param key string
---@return boolean
function PersistentDB:CheckExists(key) end

---@param key string
---@param type PersistentDBType
---@return boolean
function PersistentDB:CheckExistsTyped(key, type) end

---@param callback fun(key: string, value: boolean|integer|number|string|table): boolean
---@return integer
function PersistentDB:IterateEntries(callback) end

---@param key string
---@return boolean
function PersistentDB:Delete(key) end

---@return boolean
function PersistentDB:Clear() end

---[API reference](https://developer.runescape.com/rs/core/plugin.html)
---@class PluginResource
---@field path string
---@field loaded boolean
---@field inUse boolean
local PluginResource = {}

---@return PluginResourceLoadResult
function PluginResource:Load() end

function PluginResource:Unload() end

---[API reference](https://developer.runescape.com/rs/core/plugin.html)
---@class Plugin
---@field urls table<string, PluginURL>
---@field resources table<string, any>
Plugin = {}

---@param permission PluginPermissions
---@return boolean
function Plugin.HasPermission(permission) end

-- Game data

---[API reference](https://developer.runescape.com/rs/game/camera.html)
---@class Camera
Camera = {}

---@return boolean
function Camera.IsAvailable() end

---@return Vector3
function Camera.GetPosition() end

---@return Vector3
function Camera.GetFocusPosition() end

-- Game configurations

---[API reference](https://developer.runescape.com/rs/game/config/achievementtype.html)
---@class AchievementTestSkill
---@field group integer
---@field skillTypes SkillType[]
---@field totalLevels integer
---@field description string
---@field isComplete boolean

---[API reference](https://developer.runescape.com/rs/game/config/achievementtype.html)
---@class AchievementTestQuest
---@field group integer
---@field quest QuestType
---@field description string
---@field isComplete boolean

---[API reference](https://developer.runescape.com/rs/game/config/achievementtype.html)
---@class AchievementTestAchievement
---@field group integer
---@field achievement AchievementType
---@field description string
---@field isComplete boolean

---[API reference](https://developer.runescape.com/rs/game/config/achievementtype.html)
---@class AchievementTestVarTotal
---@field group integer
---@field vars VarType[]
---@field totalValue integer
---@field description string
---@field isComplete boolean

---[API reference](https://developer.runescape.com/rs/game/config/achievementtype.html)
---@class AchievementTestVarTestBit
---@field group integer
---@field var VarType
---@field bitIndex integer
---@field bitValue integer
---@field description string
---@field isComplete boolean

---[API reference](https://developer.runescape.com/rs/game/config/achievementtype.html)
---@class AchievementDescription
---@field type AchievementDescriptionType
---@field text string

---@class AchievementTests
---@field skills AchievementTestSkill[]
---@field quests AchievementTestQuest[]
---@field achievements AchievementTestAchievement[]
---@field varTotals AchievementTestVarTotal[]
---@field varTestBits AchievementTestVarTestBit[]

---[API reference](https://developer.runescape.com/rs/game/config/achievementtype.html)
---@class AchievementType
---@field id integer
---@field configName string
---@field typeName string
---@field name string
---@field reward string
---@field isMembers boolean
---@field category integer
---@field subCategory integer
---@field spriteID integer
---@field runeScore integer
---@field hiddenType AchievementHiddenType
---@field graceExpiryRunedate integer
---@field hasRequirementDescriptions boolean
---@field totalPrereqCount integer
---@field totalRequirementCount integer
---@field dbRowConfig DBRowType?
---@field tallyTarget integer
---@field tallyProgress integer
---@field descriptions AchievementDescription[]
---@field prereqs AchievementTests
---@field achievements AchievementTests
---@field progress integer
---@field prereqsComplete boolean
---@field prereqGroupCount integer
---@field completionCountForPrereqGroups integer
---@field requirementGroupCount integer
---@field completionCountForRequirementGroups integer
local AchievementType = {}

---@param group integer
---@return boolean
function AchievementType:GetPrereqGroupComplete(group) end

---@param group integer
---@return integer
function AchievementType:GetSubItemCompletionCountForPrereqGroup(group) end

---@param group integer
---@return integer
function AchievementType:GetSubItemCompletionCountForRequirementGroup(group) end

---[API reference](https://developer.runescape.com/rs/game/config/baseanimsettype.html)
---@class BaseAnimSetType
---@field id integer
---@field configName string
---@field typeName string
---@field overlayHeight integer

---[API reference](https://developer.runescape.com/rs/game/config/cursortype.html)
---@class CursorType
---@field id integer
---@field configName string
---@field typeName string
---@field hotspotX integer
---@field hotspotY integer
---@field spriteID integer

---[API reference](https://developer.runescape.com/rs/game/config/dbrowtype.html)
---@class DBRowType
---@field id integer
---@field configName string
---@field typeName string
---@field columnCount integer
---@field ownerDBTable DBTableType
local DBRowType = {}

---@param columnIndex integer
---@return integer
function DBRowType:GetColumnValueCount(columnIndex) end

---@param columnIndex integer
---@return ValueType[]
function DBRowType:GetColumnValueTypes(columnIndex) end

---@param columnIndex integer
---@return any[]
function DBRowType:GetColumnValues(columnIndex) end

---[API reference](https://developer.runescape.com/rs/game/config/dbtabletype.html)
---@class DBTableType
---@field id integer
---@field configName string
---@field typeName string
---@field columnCount integer
local DBTableType = {}

---@param columnIndex integer
---@return integer
function DBTableType:GetColumnValueCount(columnIndex) end

---@param columnIndex integer
---@return ValueType[]
function DBTableType:GetColumnValueTypes(columnIndex) end

---@param columnIndex integer
---@return boolean
function DBTableType:GetColumnHasDefaultValues(columnIndex) end

---@param columnIndex integer
---@return any[]
function DBTableType:GetColumnDefaultValues(columnIndex) end

---[API reference](https://developer.runescape.com/rs/game/config/enumtype.html)
---@class EnumType
---@field id integer
---@field configName string
---@field typeName string
---@field valueCount integer
---@field values any[][]
---@field inputValueType ValueType
---@field outputValueType ValueType
local EnumType = {}

---@param inputValue any
---@return any
function EnumType:GetOutputValue(inputValue) end

---@param outputValue any
---@return boolean
function EnumType:HasOutputValue(outputValue) end

---@param outputValue any
---@return any[]
function EnumType:GetInputValues(outputValue) end

---[API reference](https://developer.runescape.com/rs/game/config/fonttype.html)
---@class FontType
---@field id integer
---@field configName string
---@field typeName string
---@field baseline integer
---@field upperCaseAscent integer
---@field lowerCaseAscent integer
---@field maxAscent integer
---@field maxDescent integer
local FontType = {}

---@param text string
---@param ignoreTags? boolean
---@return integer
function FontType:GetStringWidth(text, ignoreTags) end

---@param text string
---@param wrapWidth integer
---@param ignoreTags? boolean
---@param noWordWrapping? boolean
---@param noTrimEdges? boolean
---@return integer
function FontType:GetStringWidthMultiline(text, wrapWidth, ignoreTags, noWordWrapping, noTrimEdges) end

---@param text string
---@param wrapWidth integer
---@param ignoreTags? boolean
---@param noWordWrapping? boolean
---@param noTrimEdges? boolean
---@return integer
function FontType:GetStringLineCount(text, wrapWidth, ignoreTags, noWordWrapping, noTrimEdges) end

---@param text string
---@param wrapWidth integer
---@param lineSpacing integer
---@param ignoreTags? boolean
---@param noWordWrapping? boolean
---@param noTrimEdges? boolean
---@return integer
---@return integer
function FontType:GetStringHeightAndLineCount(text, wrapWidth, lineSpacing, ignoreTags, noWordWrapping, noTrimEdges) end

---@param text string
---@param wrapWidth integer
---@param ignoreTags? boolean
---@param noWordWrapping? boolean
---@param noTrimEdges? boolean
---@return string[]
function FontType:SplitString(text, wrapWidth, ignoreTags, noWordWrapping, noTrimEdges) end

---@param text string
---@param lineIndex integer
---@param wrapWidth integer
---@param ignoreTags? boolean
---@param noWordWrapping? boolean
---@param noTrimEdges? boolean
---@return string
function FontType:GetSplitStringLine(text, lineIndex, wrapWidth, ignoreTags, noWordWrapping, noTrimEdges) end

---[API reference](https://developer.runescape.com/rs/game/config/headbartype.html)
---@class HeadbarType
---@field id integer
---@field configName string
---@field typeName string
---@field displayOrder integer

---[API reference](https://developer.runescape.com/rs/game/config/hitmarktype.html)
---@class HitmarkType
---@field id integer
---@field configName string
---@field typeName string
---@field duration integer

---[API reference](https://developer.runescape.com/rs/game/config/invtype.html)
---@class InvType
---@field id integer
---@field configName string
---@field typeName string
---@field size integer
---@field stockCount integer

---[API reference](https://developer.runescape.com/rs/game/config/loctype.html)
---@class LocType
---@field id integer
---@field configName string
---@field typeName string
---@field name string
---@field fastPicking boolean
---@field width integer
---@field length integer
---@field modelOffset Vector3
---@field modelScale Vector3
---@field modelPostOffset Vector3
---@field groundDecorOffset integer
---@field hasCustomBounding boolean
---@field customBounding AABB?
---@field IsActive boolean
---@field isExamineOnly boolean
---@field opNames string[]
---@field blockWalk boolean
---@field quests QuestType[]
---@field mapElement MapElementType?
---@field useRandomAnimationFrame boolean
---@field animations SeqType[]
---@field defaultAnimation SeqType?
---@field isMultiLoc boolean
---@field multiVar VarType
---@field locShapeTypes LocShapeType[]
---@field params ParamType[]
local LocType = {}

---@param opIndex integer
---@return CursorType?
function LocType:GetOpCursor(opIndex) end

---@param locShapeType LocShapeType
---@return integer[]
function LocType:GetModelIDs(locShapeType) end

---@param param ParamType
---@return any
function LocType:GetParamValue(param) end

---@param param ParamType
---@return boolean
function LocType:HasParam(param) end

---[API reference](https://developer.runescape.com/rs/game/config/mapelementtype.html)
---@class MapElementType
---@field id integer
---@field configName string
---@field typeName string
---@field listable boolean
---@field spriteID integer
---@field spriteMouseOverID integer
---@field text string
---@field textColour Vector4
---@field textRGBA integer
---@field textMouseOverColour Vector4
---@field textMouseOverRGBA integer
---@field textSize MapElementTextSize
---@field textOffsetX integer
---@field textOffsetZ integer
---@field textBGFillColour Vector4
---@field textBGFillRGBA integer
---@field textBGOutlineColour Vector4
---@field textBGOutlineRGBA integer
---@field showOnMiniMap boolean
---@field category integer
---@field subjectText string
---@field minimapIconScale integer
---@field alignHorizontal MapElementHorizontalAlign
---@field alignVertical MapElementVerticalAlign
---@field isMultiMapElement boolean
local MapElementType = {}

---@param param ParamType
---@return any
function MapElementType:GetParamValue(param) end

---@param param ParamType
---@return boolean
function MapElementType:HasParam(param) end

---[API reference](https://developer.runescape.com/rs/game/config/npctype.html)
---@class NPCType
---@field id integer
---@field configName string
---@field typeName string
---@field name string
---@field attackOpPriority boolean
---@field visibleCombatLevel integer
---@field castsShadows boolean
---@field overlayHeight integer
---@field walkSmoothing boolean
---@field isExamineOnly boolean
---@field attackOpIndex integer
---@field examineOpIndex integer
---@field firstUniqueOpIndex integer
---@field opNames string[]
---@field bas BaseAnimSetType?
---@field fastPicking boolean
---@field roughBounding integer
---@field resize Vector3
---@field gridSize integer
---@field turnSpeed integer
---@field wanderRange integer
---@field maxRange integer
---@field isActive boolean
---@field isFamiliar boolean
---@field isAlwaysOnTop boolean
---@field isAlwaysOnBottom boolean
---@field priorityOffset integer
---@field isOnMiniMap boolean
---@field mapElement MapElementType?
---@field quests QuestType[]
---@field isMultiNPC boolean
---@field multiVar VarType
---@field hasCustomBounding boolean
---@field customBounding AABB?
---@field hasBackgroundSound boolean
---@field backgroundSoundReady integer
---@field backgroundSoundCrawl integer
---@field backgroundSoundWalk integer
---@field backgroundSoundRun integer
---@field backgroundSoundRange integer
---@field backgroundSoundDropoffRange integer
---@field backgroundSoundVolume integer
---@field params ParamType[]
local NPCType = {}

---@param opIndex integer
---@return CursorType?
function NPCType:GetOpCursor(opIndex) end

---@param param ParamType
---@return any
function NPCType:GetParamValue(param) end

---@param param ParamType
---@return boolean
function NPCType:HasParam(param) end

---[API reference](https://developer.runescape.com/rs/game/config/objtype.html)
---@class ObjType
---@field id integer
---@field configName string
---@field typeName string
---@field name string
---@field isMembers boolean
---@field category integer
---@field teamID integer
---@field cost integer
---@field stackType ObjStackType
---@field isStockmarket boolean
---@field stockmarketBuyLimit integer
---@field isTradeable boolean
---@field quests QuestType[]
---@field groundOpNames string[]
---@field interfaceOpNames string[]
---@field stackCountAltObjs [integer, ObjType][]
---@field params ParamType[]
local ObjType = {}

---@param opIndex integer
---@return CursorType?
function ObjType:GetGroundOpCursor(opIndex) end

---@param opIndex integer
---@return CursorType?
function ObjType:GetInterfaceOpCursor(opIndex) end

---@param param ParamType
---@return any
function ObjType:GetParamValue(param) end

---@param param ParamType
---@return boolean
function ObjType:HasParam(param) end

---[API reference](https://developer.runescape.com/rs/game/config/paramtype.html)
---@class ParamType
---@field id integer
---@field configName string
---@field typeName string
---@field valueType ValueType
---@field defaultValue any

---[API reference](https://developer.runescape.com/rs/game/config/questtype.html)
---@class MasterQuestVarPlayer
---@field varPlayer VarType
---@field startState integer
---@field endState integer

---[API reference](https://developer.runescape.com/rs/game/config/questtype.html)
---@class QuestPreReqSkill
---@field skillType SkillType
---@field minimumLevel integer

---[API reference](https://developer.runescape.com/rs/game/config/questtype.html)
---@class QuestType
---@field id integer
---@field configName string
---@field typeName string
---@field deprecated boolean
---@field name string
---@field sortName string
---@field isMembers boolean
---@field questPoints integer
---@field type QuestKind
---@field difficulty QuestDifficulty
---@field iconID integer
---@field startCoordGrids CoordGrid[]
---@field viaCoordGrid CoordGrid
---@field preReqQuestPoints integer
---@field preReqQuests QuestType[]
---@field preReqSkills QuestPreReqSkill[]
---@field completedPreReqQuestPoints boolean
---@field completedPreReqQuests boolean[]
---@field completedPreReqSkills boolean[]
---@field canStartQuest boolean
---@field hasStartedQuest boolean
---@field hasFinishedQuest boolean
---@field masterQuestVars MasterQuestVarPlayer[]
---@field params ParamType[]
local QuestConfig = {}

---@param param ParamType
---@return any
function QuestConfig:GetParamValue(param) end

---@param param ParamType
---@return boolean
function QuestConfig:HasParam(param) end

---[API reference](https://developer.runescape.com/rs/game/config/seqtype.html)
---@class SeqType
---@field id integer
---@field configName string
---@field typeName string
---@field preAnimMove PreAnimMove
---@field postAnimMove PostAnimMove
---@field length integer
---@field loop integer
---@field priority integer
---@field replaceHeldLeft ObjType
---@field replaceHeldRight ObjType
---@field maxLoop integer
---@field animDuplicateBehaviour AnimationDuplicateBehaviour
local SeqType = {}

---@param param ParamType
---@return any
function SeqType:GetParamValue(param) end

---@param param ParamType
---@return boolean
function SeqType:HasParam(param) end

---[API reference](https://developer.runescape.com/rs/game/config/spotanimtype.html)
---@class SpotAnimType
---@field id integer
---@field configName string
---@field typeName string
---@field seqID integer

---[API reference](https://developer.runescape.com/rs/game/config/structtype.html)
---@class StructType
---@field paramValues [ParamType, any][]
---@field id integer
---@field configName string
---@field typeName string
---@field params ParamType[]
local StructType = {}

---@param param ParamType
---@return any
function StructType:GetParamValue(param) end

---@param param ParamType
---@return boolean
function StructType:HasParam(param) end

---[API reference](https://developer.runescape.com/rs/game/config/vartype.html)
---@class VarType
---@field id integer
---@field configName string
---@field typeName string
---@field value any
---@field valueType ValueType
---@field isVarBit boolean
---@field baseVar VarType?
---@field varBitMask integer?

-- Coordinates and entities

---[API reference](https://developer.runescape.com/rs/game/coordfine.html)
---@class CoordFine
---@field level integer
---@field x number
---@field y number
---@field z number
---@field position Vector3
---@field mapSquareX integer
---@field mapSquareZ integer
---@field localX integer
---@field localZ integer
CoordFine = {}

---@overload fun(level: integer, x: number, y: number, z: number): CoordFine
---@overload fun(level: integer, position: Vector3): CoordFine
---@overload fun(coordGrid: CoordGrid, fromCentre: boolean): CoordFine
---@overload fun(coordFine: CoordFine): CoordFine
---@param level integer
---@param x number
---@param z number
---@return CoordFine
function CoordFine.new(level, x, z) end

---@param coordGrid CoordGrid
---@param fromCentre boolean
---@return CoordFine
function CoordFine.FromCoordGrid(coordGrid, fromCentre) end

---@return CoordGrid
function CoordFine:ToCoordGrid() end

---[API reference](https://developer.runescape.com/rs/game/coordgrid.html)
---@class CoordGrid
---@field level integer
---@field x integer
---@field z integer
---@field mapSquareX integer
---@field mapSquareZ integer
---@field localX integer
---@field localZ integer
---@field [string] CoordGrid
CoordGrid = {}

---@overload fun(level: integer, mapSquareX: integer, mapSquareZ: integer): CoordGrid
---@overload fun(level: integer, mapSquareX: integer, mapSquareZ: integer, localTileX: integer, localTileZ: integer): CoordGrid
---@overload fun(level: integer, position: Vector3): CoordGrid
---@overload fun(coordFine: CoordFine): CoordGrid
---@overload fun(coordGrid: CoordGrid): CoordGrid
---@param bitPacked integer
---@return CoordGrid
function CoordGrid.new(bitPacked) end

---@param coordFine CoordFine
---@return CoordGrid
function CoordGrid.FromCoordFine(coordFine) end

---@return integer
function CoordGrid:ToPacked() end

---@param fromCentre boolean
---@return CoordFine
function CoordGrid:ToCoordFine(fromCentre) end

---[API reference](https://developer.runescape.com/rs/game/entity/locentity.html)
---@class LocEntity
---@field isValid boolean
---@field displayName string
---@field config LocType
---@field parentConfig LocType
---@field configID integer
---@field parentConfigID integer
---@field isMultiLoc boolean
---@field position Vector3
---@field coordGrid CoordGrid
---@field shapeType LocShapeType
---@field rotationType RotationType
---@field width integer
---@field length integer
---@field isHidden boolean
---@field isRoofRemoved boolean
---@field currentAnimation SeqType?

---[API reference](https://developer.runescape.com/rs/game/entity/npcentity.html)
---@class NPCEntity
---@field isValid boolean
---@field uid integer
---@field displayName string
---@field config NPCType
---@field parentConfig NPCType
---@field configID integer
---@field parentConfigID integer
---@field isMultiNPC boolean
---@field position Vector3
---@field coordGrid CoordGrid
---@field aabb AABB
---@field facing integer
---@field facingTarget integer
---@field route CoordGrid[]
---@field routeEnd CoordGrid?

---[API reference](https://developer.runescape.com/rs/game/entity/objstackentity.html)
---@class ObjStackEntity
---@field isValid boolean
---@field position Vector3
---@field coordGrid CoordGrid
---@field aabb AABB
---@field stackSize integer
local ObjStackEntity = {}

---@param index integer
---@return ObjEntry
function ObjStackEntity:GetEntry(index) end

---@param objType ObjType
---@return boolean
function ObjStackEntity:HasObj(objType) end

---@param objTypeID integer
---@return boolean
function ObjStackEntity:HasObjID(objTypeID) end

---[API reference](https://developer.runescape.com/rs/game/entity/objstackentity.html)
---@class ObjEntry
---@field config ObjType
---@field configID integer
---@field count integer

---[API reference](https://developer.runescape.com/rs/game/entity/playerentity.html)
---@class PlayerEntity
---@field isValid boolean
---@field uid integer
---@field displayName string
---@field position Vector3
---@field coordGrid CoordGrid
---@field aabb AABB
---@field facing integer
---@field facingTarget integer
---@field route CoordGrid[]
---@field routeEnd CoordGrid?

---[API reference](https://developer.runescape.com/rs/game/grandexchange.html)
---@class GrandExchangeOffer
---@field stage GrandExchangeOfferStage
---@field type GrandExchangeOfferType
---@field item ObjType
---@field price integer
---@field itemCount integer
---@field soldCount integer
---@field goldFromSale integer

---[API reference](https://developer.runescape.com/rs/game/inventory.html)
---@class Inv
---@field id integer
---@field config InvType
---@field isValid boolean
---@field slotCount integer
---@field usedSlotCount integer
---@field freeSlotCount integer
local Inv = {}

---@param index integer
---@return InvSlot?
function Inv:GetSlot(index) end

---@return InvSlot[]?
function Inv:GetSlots() end

---@overload fun(self: Inv, id: integer): integer
---@param objType ObjType
---@return integer
function Inv:GetTotal(objType) end

---@param category integer
---@return integer
function Inv:GetCategoryTotal(category) end

---[API reference](https://developer.runescape.com/rs/game/inventory.html)
---@class InvSlot
---@field obj ObjType
---@field count integer

---[API reference](https://developer.runescape.com/rs/game/inventory.html)
---@class Inventory
Inventory = {}

---@overload fun(id: integer): Inv
---@param config InvType
---@return Inv
function Inventory.Find(config) end

-- Entity lists

---[API reference](https://developer.runescape.com/rs/game/list/loclist.html)
---@class LocListFilterOptions
---@field name? string
---@field coordGrid? CoordGrid
---@field range? integer
---@field sameLevel? boolean
---@field config? LocType
---@field configID? integer
---@field parentConfig? LocType
---@field parentConfigID? integer
---@field func? fun(entity: LocEntity): boolean

---[API reference](https://developer.runescape.com/rs/game/list/loclist.html)
---@class LocList
LocList = {}

---@return LocEntity[]
function LocList.All() end

---@param name string
---@return LocEntity[]
function LocList.ByName(name) end

---@param coordGrid CoordGrid
---@param range integer
---@param sameLevel boolean
---@return LocEntity[]
function LocList.ByDistance(coordGrid, range, sameLevel) end

---@param locType LocType
---@return LocEntity[]
function LocList.ByConfig(locType) end

---@param locTypeID integer
---@return LocEntity[]
function LocList.ByConfigID(locTypeID) end

---@param locType LocType
---@return LocEntity[]
function LocList.ByParentConfig(locType) end

---@param locTypeID integer
---@return LocEntity[]
function LocList.ByParentConfigID(locTypeID) end

---@param filterSet LocListFilterOptions
---@return LocEntity[]
function LocList.Filter(filterSet) end

---[API reference](https://developer.runescape.com/rs/game/list/npclist.html)
---@class NPCListFilterOptions
---@field uid? integer
---@field name? string
---@field coordGrid? CoordGrid
---@field range? integer
---@field config? NPCType
---@field configID? integer
---@field parentConfig? NPCType
---@field parentConfigID? integer
---@field func? fun(entity: NPCEntity): boolean

---[API reference](https://developer.runescape.com/rs/game/list/npclist.html)
---@class NPCList
NPCList = {}

---@return NPCEntity[]
function NPCList.All() end

---@param uid integer
---@return NPCEntity[]
function NPCList.ByUID(uid) end

---@param name string
---@return NPCEntity[]
function NPCList.ByName(name) end

---@param coordGrid CoordGrid
---@param range integer
---@return NPCEntity[]
function NPCList.ByDistance(coordGrid, range) end

---@param npcType NPCType
---@return NPCEntity[]
function NPCList.ByConfig(npcType) end

---@param npcTypeID integer
---@return NPCEntity[]
function NPCList.ByConfigID(npcTypeID) end

---@param npcType NPCType
---@return NPCEntity[]
function NPCList.ByParentConfig(npcType) end

---@param npcTypeID integer
---@return NPCEntity[]
function NPCList.ByParentConfigID(npcTypeID) end

---@param filterSet NPCListFilterOptions
---@return NPCEntity[]
function NPCList.Filter(filterSet) end

---[API reference](https://developer.runescape.com/rs/game/list/objstacklist.html)
---@class ObjStackListFilterOptions
---@field name? string
---@field coordGrid? CoordGrid
---@field range? integer
---@field config? ObjType
---@field configID? integer
---@field func? fun(entity: ObjStackEntity): boolean

---[API reference](https://developer.runescape.com/rs/game/list/objstacklist.html)
---@class ObjStackList
ObjStackList = {}

---@return ObjStackEntity[]
function ObjStackList.All() end

---@param name string
---@return ObjStackEntity[]
function ObjStackList.ByName(name) end

---@param coordGrid CoordGrid
---@param range integer
---@return ObjStackEntity[]
function ObjStackList.ByDistance(coordGrid, range) end

---@param objType ObjType
---@return ObjStackEntity[]
function ObjStackList.ByConfig(objType) end

---@param objTypeID integer
---@return ObjStackEntity[]
function ObjStackList.ByConfigID(objTypeID) end

---@param filterSet ObjStackListFilterOptions
---@return ObjStackEntity[]
function ObjStackList.Filter(filterSet) end

---[API reference](https://developer.runescape.com/rs/game/list/playerlist.html)
---@class PlayerListFilterOptions
---@field uid? integer
---@field name? string
---@field coordGrid? CoordGrid
---@field range? integer
---@field func? fun(entity: PlayerEntity): boolean

---[API reference](https://developer.runescape.com/rs/game/list/playerlist.html)
---@class PlayerList
PlayerList = {}

---@return PlayerEntity
function PlayerList.Self() end

---@return PlayerEntity[]
function PlayerList.All() end

---@param uid integer
---@return PlayerEntity[]
function PlayerList.ByUID(uid) end

---@param name string
---@return PlayerEntity[]
function PlayerList.ByName(name) end

---@param coordGrid CoordGrid
---@param range integer
---@return PlayerEntity[]
function PlayerList.ByDistance(coordGrid, range) end

---@param filterSet PlayerListFilterOptions
---@return PlayerEntity[]
function PlayerList.Filter(filterSet) end

-- Shapes

---[API reference](https://developer.runescape.com/rs/game/list/shapelist.html)
---@class ShapeData
---@field positions Vector3[]
---@field rgba integer[]
---@field tris integer[]
---@field lines integer[]
ShapeData = {}

---@return ShapeData
function ShapeData.new() end

---@return string[]
function ShapeData.GetAllRegistered() end

---@param name string
---@return boolean
function ShapeData.IsRegistered(name) end

---@param name string
---@param shapeData ShapeData
---@return boolean
function ShapeData.Register(name, shapeData) end

---@param name string
---@return boolean
function ShapeData.Unregister(name) end

---[API reference](https://developer.runescape.com/rs/game/list/shapelist.html)
---@class ShapeListDrawOptions
---@field shapeDataName? string
---@field shapeData? ShapeData
---@field shapePositions? Vector3[]
---@field shapeRGBA? integer[]
---@field shapeTris? integer[]
---@field shapeLines? integer[]
---@field translation? Vector3
---@field rotation? Vector3
---@field scale? Vector3
---@field ignoreDepth? boolean
---@field colour? integer
---@field lineWidth? number
---@field asBillboard? boolean

---[API reference](https://developer.runescape.com/rs/game/list/shapelist.html)
---@class ShapeListDrawLineOptions
---@field positions Vector3[]
---@field translation? Vector3
---@field rotation? Vector3
---@field scale? Vector3
---@field ignoreDepth? boolean
---@field colour? integer
---@field lineWidth? number

---[API reference](https://developer.runescape.com/rs/game/list/shapelist.html)
---@class ShapeInstance
---@field isValid boolean
---@field name string
---@field hasData boolean
---@field translation Vector3
---@field rotation Vector3
---@field scale Vector3
---@field visible boolean
---@field ignoreDepth boolean
---@field colour integer
---@field lineWidth number
---@field asBillboard boolean
local ShapeInstance = {}

---@param shapeData ShapeData
---@return boolean
function ShapeInstance:SetShapeData(shapeData) end

---@param shapeName string
---@return boolean
function ShapeInstance:SetShapeDataName(shapeName) end

---@return boolean
function ShapeInstance:Destroy() end

---[API reference](https://developer.runescape.com/rs/game/list/shapelist.html)
---@class ShapeEntity
---@field isValid boolean
---@field name string
---@field hasData boolean
---@field drawDistances [integer, integer]
---@field coordGrid CoordGrid
---@field coordFine CoordFine
---@field visible boolean
---@field ignoreDepth boolean
---@field colour integer
---@field lineWidth number
---@field alignType ShapeEntityAlignType
---@field heightOffset number
---@field rotation number
---@field rotationSpeed number
---@field asBillboard boolean
local ShapeEntity = {}

---@param shapeData ShapeData
---@return boolean
function ShapeEntity:SetShapeData(shapeData) end

---@param shapeName string
---@return boolean
function ShapeEntity:SetShapeDataName(shapeName) end

---@overload fun(self: ShapeEntity, nearDistance: number, farDistance: number)
---@param distance number
function ShapeEntity:SetDrawDistance(distance) end

---@return boolean
function ShapeEntity:Destroy() end

---[API reference](https://developer.runescape.com/rs/game/list/shapelist.html)
---@class ShapeList
ShapeList = {}

---@param settings ShapeListDrawOptions
function ShapeList.Draw(settings) end

---@param settings ShapeListDrawLineOptions
function ShapeList.DrawLine(settings) end

---@param name string
---@return ShapeInstance?
function ShapeList.CreateInstance(name) end

---@param name string
---@return ShapeInstance?
function ShapeList.GetInstance(name) end

---@return ShapeInstance[]
function ShapeList.GetAllInstances() end

---@overload fun(name: string): boolean
---@param instance ShapeInstance
---@return boolean
function ShapeList.DestroyInstance(instance) end

---@param name string
---@return ShapeEntity?
function ShapeList.CreateEntity(name) end

---@param name string
---@return ShapeEntity?
function ShapeList.GetEntity(name) end

---@return ShapeEntity[]
function ShapeList.GetAllEntities() end

---@overload fun(name: string): boolean
---@param entity ShapeEntity
---@return boolean
function ShapeList.DestroyEntity(entity) end

-- Menus and player data

---[API reference](https://developer.runescape.com/rs/game/minimenu.html)
---@class MiniMenu
---@field isOpen boolean
---@field entryCount integer
---@field entries MiniMenuEntry[]
MiniMenu = {}

---@return boolean
function MiniMenu.IsOpen() end

---@param label string
---@param action function
---@param ... any
function MiniMenu:Add(label, action, ...) end

---@param indexA integer
---@param indexB integer
function MiniMenu:Swap(indexA, indexB) end

---[API reference](https://developer.runescape.com/rs/game/minimenu.html)
---@class MiniMenuEntry
---@field actionType MiniMenuActionType
---@field actionEntryType MiniMenuEntryType
---@field actionVerbType MiniMenuActionVerbType
---@field verbText string
---@field subjectText string
---@field extraText string
---@field fullText string
---@field overrideText string
---@field cursorID integer
---@field iconSpriteIDs integer[]
---@field subjectOnOtherLevel boolean
---@field subjectHash integer
---@field npcData? NPCData
---@field locData? LocData
---@field objData? ObjData
---@field playerData? PlayerData
---@field groundData? GroundData
---@field mapElementData? MapElementData
---@field componentData? ComponentData

---[API reference](https://developer.runescape.com/rs/game/minimenu.html)
---@class NPCData
---@field entity NPCEntity

---[API reference](https://developer.runescape.com/rs/game/minimenu.html)
---@class LocData
---@field coordGridX integer
---@field coordGridZ integer
---@field config LocType

---[API reference](https://developer.runescape.com/rs/game/minimenu.html)
---@class ObjData
---@field entity ObjStackEntity
---@field stackIndex integer
---@field config ObjType

---[API reference](https://developer.runescape.com/rs/game/minimenu.html)
---@class PlayerData
---@field entity PlayerEntity

---[API reference](https://developer.runescape.com/rs/game/minimenu.html)
---@class GroundData
---@field coordGridX integer
---@field coordGridZ integer
---@field fromMiniMap boolean

---[API reference](https://developer.runescape.com/rs/game/minimenu.html)
---@class MapElementData
---@field mapElementID integer
---@field categoryID integer

---[API reference](https://developer.runescape.com/rs/game/minimenu.html)
---@class ComponentData
---@field opIndex integer
---@field objConfig? ObjType
---@field component ui.Component

---[API reference](https://developer.runescape.com/rs/game/player.html)
---@class Player
Player = {}

---@return boolean
function Player.IsAvailable() end

---@return integer?
function Player.GetTrackingID() end

---@param skill SkillType
---@return integer
function Player.GetLevelGameplay(skill) end

---@param skill SkillType
---@return integer
function Player.GetLevelCapped(skill) end

---@param skill SkillType
---@return integer
function Player.GetLevelUncapped(skill) end

---@param skill SkillType
---@return integer
function Player.GetXPCapped(skill) end

---@param skill SkillType
---@return integer
function Player.GetXPUncapped(skill) end

---@return integer
function Player.GetRunEnergy() end

---@return integer
function Player.GetWeight() end

---@return integer
function Player.GetCombatLevel() end

---@return PlayerEntity
function Player.GetEntity() end

---[API reference](https://developer.runescape.com/rs/game/screenconvert.html)
---@class ScreenConvert
ScreenConvert = {}

---@overload fun(position: Vector2, level: integer): CoordGrid?
---@overload fun(x: integer, y: integer): CoordGrid?
---@overload fun(x: integer, y: integer, level: integer): CoordGrid?
---@param position Vector2
---@return CoordGrid?
function ScreenConvert.ScreenToCoordGrid(position) end

---@overload fun(position: Vector2, level: integer): CoordFine?
---@overload fun(x: integer, y: integer): CoordFine?
---@overload fun(x: integer, y: integer, level: integer): CoordFine?
---@param position Vector2
---@return CoordFine?
function ScreenConvert.ScreenToCoordFine(position) end

---@param coordGrid CoordGrid
---@param heightAboveGround integer
---@return Vector2?
function ScreenConvert.CoordGridToScreen(coordGrid, heightAboveGround) end

---@param coordFine CoordFine
---@param heightAboveGround integer
---@return Vector2?
function ScreenConvert.CoordFineToScreen(coordFine, heightAboveGround) end

---@param vec3 Vector3
---@return Vector2?
function ScreenConvert.Vector3ToScreen(vec3) end

---[API reference](https://developer.runescape.com/rs/game/world.html)
---@class World.RemoveRoof
World.RemoveRoof = {}

---@overload fun(name: string, coordRangeMin: CoordGrid, coordRangeMax: CoordGrid)
---@param name string
---@param coord CoordGrid
function World.RemoveRoof.Add(name, coord) end

---@param name string
function World.RemoveRoof.Remove(name) end

function World.RemoveRoof.Clear() end

-- Math

---[API reference](https://developer.runescape.com/rs/math/aabb.html)
---@class AABB
---@field minimum Vector3
---@field maximum Vector3
---@field dimensions Vector3
---@field centre Vector3
---@field minX number
---@field minY number
---@field minZ number
---@field maxX number
---@field maxY number
---@field maxZ number
---@field width number
---@field height number
---@field length number
---@field radiusMinimum number
---@field radiusMinimumSq number
---@field radiusMaximum number
---@field radiusMaximumSq number
AABB = {}

---@param minimum Vector3
---@param maximum Vector3
---@return AABB
function AABB.new(minimum, maximum) end

---@param corner BoxCornerType
---@return Vector3
function AABB:GetCorner(corner) end

---@overload fun(self: AABB, otherAABB: AABB): boolean
---@param position Vector3
---@return boolean
function AABB:IsInside(position) end

---@overload fun(self: AABB, otherAABB: AABB): boolean
---@param fromPosition Vector3
---@param toPosition Vector3
---@return boolean
function AABB:Intersects(fromPosition, toPosition) end

---@param position Vector3
---@return Vector3
function AABB:GetClosestPosition(position) end

---@param position Vector3
---@return Vector3
function AABB:GetFurthestPosition(position) end

---@param position Vector3
---@return number
function AABB:GetDistanceToPosition(position) end

---@param offset Vector3
function AABB:Translate(offset) end

---@param scale Vector3
function AABB:Scale(scale) end

---@param scale Vector3
function AABB:ScaleFromCentre(scale) end

---@param position Vector3
function AABB:AddPosition(position) end

---@param otherAABB AABB
function AABB:AddAABB(otherAABB) end

---[API reference](https://developer.runescape.com/rs/math/matrix.html)
---@class Matrix33
Matrix33 = {}

---@param rotationAmount number
---@return Matrix33
function Matrix33.rotationY(rotationAmount) end

---@param rotation Quaternion
---@return Matrix33
function Matrix33.fromQuaternion(rotation) end

---[API reference](https://developer.runescape.com/rs/math/quaternion.html)
---@class Quaternion
Quaternion = {}

---@param yaw number
---@param pitch number
---@param roll number
---@return Quaternion
function Quaternion.fromYawPitchRoll(yaw, pitch, roll) end

---@param source Matrix33
---@return Quaternion
function Quaternion.fromMatrix(source) end

---@param rotation Quaternion
---@return Quaternion
function Quaternion:rotateBy(rotation) end

---[API reference](https://developer.runescape.com/rs/math/rect.html)
---@class Rect
---@field x number
---@field y number
---@field width number
---@field height number
---@field left number
---@field top number
---@field right number
---@field bottom number
---@field centreX number
---@field centreY number
Rect = {}

---@overload fun(x: number, y: number, width: number, height: number): Rect
---@return Rect
function Rect.new() end

---@param offsetX number
---@param offsetY number
function Rect:Translate(offsetX, offsetY) end

---@param horizontal number
---@param vertical number
function Rect:Grow(horizontal, vertical) end

---@param horizontal number
---@param vertical number
function Rect:Shrink(horizontal, vertical) end

---@param scale number
function Rect:Scale(scale) end

---@overload fun(self: Rect, rect: Rect): boolean
---@param x number
---@param y number
---@return boolean
function Rect:Contains(x, y) end

---@param rect Rect
---@return boolean
function Rect:Intersects(rect) end

---@param rect Rect
---@return Rect?
function Rect:GetIntersection(rect) end

---@overload fun(self: Rect, x: number, y: number): Rect
---@param rect Rect
---@return Rect
function Rect:GetUnion(rect) end

---[API reference](https://developer.runescape.com/rs/math/vector.html)
---@class Vector<T>
---@field isNormal boolean
---@field length number
---@field lengthSq number
---@field invLength number
---@field Abs fun(self: T): T
---@field Ceil fun(self: T): T
---@field Floor fun(self: T): T
---@field Dot fun(self: T, other: T): number
---@field Max fun(self: T, other: T): T
---@field Min fun(self: T, other: T): T
---@field Normalise (fun(self: T))|(fun(self: T, fallback: T): T)

---[API reference](https://developer.runescape.com/rs/math/vector.html)
---@class Vector2 : Vector<Vector2>
---@field x number
---@field y number
---@field u number
---@field v number
---@operator add(Vector2): Vector2
---@operator sub(Vector2): Vector2
---@operator mul(Vector2): Vector2
Vector2 = {}

---@overload fun(v: number): Vector2
---@overload fun(x: number, y: number): Vector2
---@return Vector2
function Vector2.new() end

---[API reference](https://developer.runescape.com/rs/math/vector.html)
---@class Vector3 : Vector<Vector3>
---@field x number
---@field y number
---@field z number
---@field r number
---@field g number
---@field b number
---@operator add(Vector3): Vector3
---@operator sub(Vector3): Vector3
---@operator mul(Vector3): Vector3
Vector3 = {}

---@overload fun(v: number): Vector3
---@overload fun(x: number, y: number, z: number): Vector3
---@return Vector3
function Vector3.new() end

---@param other Vector3
---@return Vector3
function Vector3:Cross(other) end

---@param rotation Quaternion
---@return Vector3
function Vector3:Rotate(rotation) end

---[API reference](https://developer.runescape.com/rs/math/vector.html)
---@class Vector4 : Vector<Vector4>
---@field x number
---@field y number
---@field z number
---@field w number
---@field xyz Vector3
---@field xy Vector2
---@field zw Vector2
---@field r number
---@field g number
---@field b number
---@field a number
---@field rgb Vector3
---@operator add(Vector4): Vector4
---@operator sub(Vector4): Vector4
---@operator mul(Vector4): Vector4
Vector4 = {}

---@overload fun(v: number): Vector4
---@overload fun(x: number, y: number, z: number, w: number): Vector4
---@overload fun(xy: Vector2, zw: Vector2): Vector4
---@return Vector4
function Vector4.new() end

-- UI types and components

---[API reference](https://developer.runescape.com/rs/ui/common_types.html)
---@class ui.Pos
---@field x integer
---@field y integer
---@field xParentPc number
---@field yParentPc number
---@field xSelfPc number
---@field ySelfPc number
ui.Pos = {}

---@overload fun(other: ui.Pos): ui.Pos
---@overload fun(x: integer, y: integer): ui.Pos
---@overload fun(x: integer, y: integer, xParentPc: number, yParentPc: number): ui.Pos
---@overload fun(x: integer, y: integer, xParentPc: number, yParentPc: number, xSelfPc: number, ySelfPc: number): ui.Pos
---@return ui.Pos
function ui.Pos.new() end

---[API reference](https://developer.runescape.com/rs/ui/common_types.html)
---@class ui.Size
---@field width integer
---@field height integer
---@field widthParentPc number
---@field heightParentPc number
ui.Size = {}

---@overload fun(other: ui.Size): ui.Size
---@overload fun(width: integer, height: integer): ui.Size
---@overload fun(width: integer, height: integer, widthParentPc: number, heightParentPc: number): ui.Size
---@return ui.Size
function ui.Size.new() end

---[API reference](https://developer.runescape.com/rs/ui/common_types.html)
---@class ui.TextData
---@field content string
---@field font integer
---@field lineSpacing integer
---@field alignHorizontal ui.AlignMode
---@field alignVertical ui.AlignMode
---@field maxLines integer
---@field alpha number
---@field colour Vector4
---@field rgba integer
---@field shadowColour Vector4
---@field shadowRGBA integer
---@field isShadowed boolean
local ui_TextData = {}

---@overload fun(self: ui.TextData, horizontalAlignment: ui.AlignMode, verticalAlignment: ui.AlignMode)
---@param alignment ui.AlignMode
function ui_TextData:AlignTo(alignment) end

---@param config ui.TextDataConfig
function ui_TextData:SetConfig(config) end

---@return ui.TextDataConfig
function ui_TextData:GetConfigCopy() end

---[API reference](https://developer.runescape.com/rs/ui/common_types.html)
---@class ui.SpriteData
---@field sprite integer|RuntimeSprite|PluginImageResource
---@field spriteID integer
---@field runtimeSprite RuntimeSprite?
---@field visualMargins ui.Margin
---@field outlineWidth integer
---@field rotationRadians number
---@field rotationDegrees number
---@field alpha number
---@field colour Vector4
---@field rgba integer
---@field shadowColour Vector4
---@field shadowRGBA integer
---@field isFlippedHorizontally boolean
---@field isFlippedVertical boolean
---@field isTiling boolean
local ui_SpriteData = {}

---@param config ui.SpriteDataConfig
function ui_SpriteData:SetConfig(config) end

---@return ui.SpriteDataConfig
function ui_SpriteData:GetConfigCopy() end

---[API reference](https://developer.runescape.com/rs/ui/common_types.html)
---@class ui.Margin
---@field left integer
---@field top integer
---@field right integer
---@field bottom integer
ui.Margin = {}

---@overload fun(allSides: integer): ui.Margin
---@overload fun(left: integer, top: integer, right: integer, bottom: integer): ui.Margin
---@return ui.Margin
function ui.Margin.new() end

---[API reference](https://developer.runescape.com/rs/ui/common_types.html)
---@class ui.ScrollBar
---@field size integer
---@field visible boolean
---@field autohide boolean
---@field buttonLength integer
---@field backgroundSprite ui.SpriteData
---@field buttonSprite ui.SpriteData
---@field handleSprite ui.SpriteData

---[API reference](https://developer.runescape.com/rs/ui/component.html)
---@class ui.Component
---@field isRestricted boolean
---@field position ui.Pos
---@field size ui.Size
---@field isSafeAreaRelative boolean
---@field x integer
---@field y integer
---@field width integer
---@field height integer
---@field xyLocal Vector2
---@field xyGlobal Vector2
---@field alpha number
---@field rgb integer
---@field rgba integer
---@field colour Vector4
---@field hidden boolean
---@field visible boolean
---@field visibleGlobal boolean
---@field stylesheetID integer
---@field aspectRatioProportion number
---@field aspectRatioWidth integer
---@field aspectRatioHeight integer
---@field aspectRatioMode ui.AspectRatioMode
---@field enabled boolean
---@field clickthrough boolean
---@field isMouseOver boolean
---@field isClicked boolean
---@field opConfig ui.ComponentOpConfig
---@field dragConfig ui.ComponentDragConfig
---@field swipeConfig ui.ComponentSwipeConfig
---@field pinchConfig ui.ComponentPinchConfig
---@field cursorConfig ui.ComponentCursorConfig
---@field paramsConfig ui.ComponentParamsConfig
---@field type ui.ComponentType
---@field parent ui.Component?
---@field parentStatic ui.Component?
---@field parentInterface ui.Interface
---@field interfaceID integer
---@field staticID integer
---@field categoryID integer
---@field dynamicID integer
local ui_Component = {}

---Permanently restrict access to this component.
function ui_Component:FlagRestricted() end

---@param x integer
---@param parentPercentageX? number
---@param selfPercentageX? number
function ui_Component:SetX(x, parentPercentageX, selfPercentageX) end

---@param y integer
---@param parentPercentageY? number
---@param selfPercentageY? number
function ui_Component:SetY(y, parentPercentageY, selfPercentageY) end

---@param x integer
---@param y integer
---@param parentPercentageX? number
---@param parentPercentageY? number
---@param selfPercentageX? number
---@param selfPercentageY? number
function ui_Component:SetPos(x, y, parentPercentageX, parentPercentageY, selfPercentageX, selfPercentageY) end

---@param x integer
---@param parentPercentageX? number
function ui_Component:SetWidth(x, parentPercentageX) end

---@param y integer
---@param parentPercentageY? number
function ui_Component:SetHeight(y, parentPercentageY) end

---@param x integer
---@param y integer
---@param parentPercentageX? number
---@param parentPercentageY? number
function ui_Component:SetSize(x, y, parentPercentageX, parentPercentageY) end

---@param widthRatio integer
---@param heightRatio integer
---@param mode ui.AspectRatioMode
function ui_Component:SetAspectRatio(widthRatio, heightRatio, mode) end

function ui_Component:Destroy() end

function ui_Component:MoveToFront() end

function ui_Component:MoveToBack() end

function ui_Component:UpdateLayout() end

---@overload fun(self: ui.Component, hook: ui.Hook, id: string, callback: fun(...: any): boolean?)
---@param hook ui.Hook
---@param callback fun(...: any): boolean?
function ui_Component:Subscribe(hook, callback) end

---@overload fun(self: ui.Component, hook: ui.Hook, id: string)
---@param hook ui.Hook
function ui_Component:Unsubscribe(hook) end

---@param hook ui.Hook
function ui_Component:UnsubscribeAll(hook) end

---[API reference](https://developer.runescape.com/rs/ui/component_collection.html)
---@class ui.ComponentCollection : ui.Component
---@field scrollable boolean
---@field scrollX number
---@field scrollY number
---@field scrollWidth number
---@field scrollHeight number
local ui_ComponentCollection = {}

---@param callback fun(component: ui.Component, visible: boolean): boolean
function ui_ComponentCollection:IterateStaticComponents(callback) end

---@param callback fun(component: ui.Component, visible: boolean): boolean
function ui_ComponentCollection:IterateDynamicComponents(callback) end

---@overload fun(self: ui.ComponentCollection, categoryID: integer, dynamicID: integer): ui.Component?
---@param staticID integer
---@return ui.Component?
function ui_ComponentCollection:GetChild(staticID) end

---@param categoryID integer
---@param dynamicID integer
---@return boolean
function ui_ComponentCollection:Delete(categoryID, dynamicID) end

function ui_ComponentCollection:DeleteAll() end

---@param x integer
---@param y integer
function ui_ComponentCollection:SetScrollPos(x, y) end

---@param width integer
---@param height integer
function ui_ComponentCollection:SetScrollSize(width, height) end

---[API reference](https://developer.runescape.com/rs/ui/component_configs.html)
---@class ui.OpNameFilter
---@field filterString string
---@field exactMatch boolean
---@field invertFilter boolean
ui.OpNameFilter = {}

---@overload fun(filterString: string, exactMatch: boolean, invertFilter: boolean): ui.OpNameFilter
---@return ui.OpNameFilter
function ui.OpNameFilter.new() end

---@param testString string
---@return boolean
function ui.OpNameFilter:Test(testString) end

---[API reference](https://developer.runescape.com/rs/ui/component_configs.html)
---@class ui.ComponentOpConfig
---@field pauseText string
---@field opWikiText string
---@field numOpNames integer
---@field numOpCursors integer
---@field opNames string[]
---@field opBaseName string
---@field opCursors integer[]
---@field targetOpVerb string
---@field targetOpCursor integer
local ui_ComponentOpConfig = {}

---@param opIndex integer
---@return string
function ui_ComponentOpConfig:GetOpName(opIndex) end

function ui_ComponentOpConfig:ClearOpNames() end

---@param opIndex integer
---@return integer
function ui_ComponentOpConfig:GetOpCursor(opIndex) end

---@param opIndex integer
---@param cursorID integer
function ui_ComponentOpConfig:SetOpCursor(opIndex, cursorID) end

function ui_ComponentOpConfig:ClearOpCursors() end

---@return boolean
function ui_ComponentOpConfig:HasHiddenTests() end

---@param opIndex integer
---@return boolean
function ui_ComponentOpConfig:TestOpIsHidden(opIndex) end

function ui_ComponentOpConfig:ClearHiddenOps() end

---@param opIndex integer
---@param hidden boolean
function ui_ComponentOpConfig:SetOpIDHidden(opIndex, hidden) end

---@param opIndex integer
---@return boolean
function ui_ComponentOpConfig:GetOpIDHidden(opIndex) end

---@param filter ui.OpNameFilter
function ui_ComponentOpConfig:SetOpNameHidden(filter) end

---@return ui.OpNameFilter
function ui_ComponentOpConfig:GetOpNameHidden() end

---@return boolean
function ui_ComponentOpConfig:HasHighPriorityTests() end

---@param opIndex integer
---@return boolean
function ui_ComponentOpConfig:TestOpIsHighPriority(opIndex) end

function ui_ComponentOpConfig:ClearHighPriorityOps() end

---@param opIndex integer
---@param highPriority boolean
function ui_ComponentOpConfig:SetOpIDHighPriority(opIndex, highPriority) end

---@param opIndex integer
---@return boolean
function ui_ComponentOpConfig:GetOpIDHighPriority(opIndex) end

---@param filter ui.OpNameFilter
function ui_ComponentOpConfig:SetOpNameHighPriority(filter) end

---@return ui.OpNameFilter
function ui_ComponentOpConfig:GetOpNameHighPriority() end

---[API reference](https://developer.runescape.com/rs/ui/component_configs.html)
---@class ui.ComponentSwipeConfig
---@field directionMask integer
---@field deadZoneHorizontal integer
---@field deadZoneVertical integer
---@field deceleration integer
---@field stopExponent integer
local ui_ComponentSwipeConfig = {}

---@param horizontal integer
---@param vertical integer
function ui_ComponentSwipeConfig:SetDeadZone(horizontal, vertical) end

---[API reference](https://developer.runescape.com/rs/ui/component_configs.html)
---@class ui.ComponentDragConfig
---@field draggedComponent ui.Component
---@field renderBehaviour ui.DragRenderBehaviour
---@field dragDelayTicks integer
---@field deadZone integer

---[API reference](https://developer.runescape.com/rs/ui/component_configs.html)
---@class ui.ComponentPinchConfig
---@field directionMask integer
---@field threshold integer

---[API reference](https://developer.runescape.com/rs/ui/component_configs.html)
---@class ui.ComponentCursorConfig
---@field mouseOverCursor integer
---@field targetValidCursor integer
---@field targetInvalidCursor integer

---[API reference](https://developer.runescape.com/rs/ui/component_configs.html)
---@class ui.ComponentParamsConfig
---@field valid boolean
local ui_ComponentParamsConfig = {}

---@param paramID integer
---@return integer?|string?
function ui_ComponentParamsConfig:Get(paramID) end

---@param paramID integer
---@return boolean
function ui_ComponentParamsConfig:CheckExists(paramID) end

---[API reference](https://developer.runescape.com/rs/ui/decorative_components/canvas.html)
---@class ui.Canvas : ui.Component
---@field numElements integer
ui.Canvas = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.Canvas
function ui.Canvas.new(parent, categoryID, dynamicID) end

---@overload fun(self: ui.Canvas, x: integer, y: integer, endX: integer, endY: integer, thickness: number, colour: Vector4)
---@param x integer
---@param y integer
---@param endX integer
---@param endY integer
---@param thickness number
---@param colourRGBA integer
function ui.Canvas:AddLine(x, y, endX, endY, thickness, colourRGBA) end

---@overload fun(self: ui.Canvas, x: integer, y: integer, width: integer, height: integer, thickness: number, colour: Vector4)
---@param x integer
---@param y integer
---@param width integer
---@param height integer
---@param thickness number
---@param colourRGBA integer
function ui.Canvas:AddOutline(x, y, width, height, thickness, colourRGBA) end

---@overload fun(self: ui.Canvas, x: integer, y: integer, width: integer, height: integer, colour: Vector4)
---@param x integer
---@param y integer
---@param width integer
---@param height integer
---@param colourRGBA integer
function ui.Canvas:AddRectangle(x, y, width, height, colourRGBA) end

---@overload fun(self: ui.Canvas, x: integer, y: integer, width: integer, height: integer, startColour: Vector4, endColour: Vector4)
---@param x integer
---@param y integer
---@param width integer
---@param height integer
---@param startColourRGBA integer
---@param endColourRGBA integer
function ui.Canvas:AddGradientH(x, y, width, height, startColourRGBA, endColourRGBA) end

---@overload fun(self: ui.Canvas, x: integer, y: integer, width: integer, height: integer, startColour: Vector4, endColour: Vector4)
---@param x integer
---@param y integer
---@param width integer
---@param height integer
---@param startColourRGBA integer
---@param endColourRGBA integer
function ui.Canvas:AddGradientV(x, y, width, height, startColourRGBA, endColourRGBA) end

---@overload fun(self: ui.Canvas, p0X: integer, p0Y: integer, p1X: integer, p1Y: integer, p2X: integer, p2Y: integer, colour: Vector4)
---@param p0X integer
---@param p0Y integer
---@param p1X integer
---@param p1Y integer
---@param p2X integer
---@param p2Y integer
---@param colourRGBA integer
function ui.Canvas:AddTriangle(p0X, p0Y, p1X, p1Y, p2X, p2Y, colourRGBA) end

---@overload fun(self: ui.Canvas, x: integer, y: integer, width: integer, height: integer, spriteID: integer, uvs: Rect, colourRGBA: integer)
---@overload fun(self: ui.Canvas, x: integer, y: integer, width: integer, height: integer, spriteID: integer, uvs: Rect, spriteConfig: ui.SpriteDataConfig)
---@param x integer
---@param y integer
---@param width integer
---@param height integer
---@param spriteID integer
---@param colourRGBA integer
function ui.Canvas:AddSprite(x, y, width, height, spriteID, colourRGBA) end

---@overload fun(self: ui.Canvas, x: integer, y: integer, text: string, fontID: integer, colour: Vector4)
---@overload fun(self: ui.Canvas, x: integer, y: integer, text: string, textConfig: ui.TextDataConfig)
---@overload fun(self: ui.Canvas, x: integer, y: integer, areaWidth: integer, areaHeight: integer, text: string, textConfig: ui.TextDataConfig)
---@param x integer
---@param y integer
---@param text string
---@param fontID integer
---@param colourRGBA integer
function ui.Canvas:AddText(x, y, text, fontID, colourRGBA) end

function ui.Canvas:Clear() end

function ui.Canvas:Undo() end

---[API reference](https://developer.runescape.com/rs/ui/decorative_components/line.html)
---@class ui.Line : ui.Component
---@field invert boolean
---@field width integer
ui.Line = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.Line
function ui.Line.new(parent, categoryID, dynamicID) end

---[API reference](https://developer.runescape.com/rs/ui/decorative_components/model.html)
---@class ui.Model : ui.Component
---@field npcCustomisation ui.NPCCustomisation
---@field environment ui.ModelEnvironment
---@field modelType ui.ModelType
---@field modelID1 integer
---@field modelID2 integer
---@field animID integer
---@field rotation Vector3
---@field viewDistance integer
---@field worldOffset Vector3
---@field screenOffset Vector3
---@field modelWidth integer
---@field modelHeight integer
---@field orthographic boolean
---@field disableZWrite boolean
---@field associatedObjectID integer
---@field associatedObjectQuantity integer
---@field usePlayerModelRecolour boolean
ui.Model = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.Model
function ui.Model.new(parent, categoryID, dynamicID) end

---@param type ui.ModelType
---@param modelID integer
---@param secondaryModelID? integer
function ui.Model:SetModel(type, modelID, secondaryModelID) end

---@param ambient number
---@param contrast number
---@param antiContrast number
---@param sunRGB Vector3
---@param sunDirection Vector3
---@param envMapID integer
function ui.Model:SetLighting(ambient, contrast, antiContrast, sunRGB, sunDirection, envMapID) end

---@param position Vector3
---@param rotationYawPitchRoll Vector3
---@param scale Vector3
---@param durationMs integer
function ui.Model:SetTransform(position, rotationYawPitchRoll, scale, durationMs) end

---@param slot integer
---@param sourceColourHSL integer
---@param replacementColourHSL integer
function ui.Model:SetRecolour(slot, sourceColourHSL, replacementColourHSL) end

---@param slot integer
---@param sourceMaterialID integer
---@param replacementMaterialID integer
function ui.Model:SetRematerial(slot, sourceMaterialID, replacementMaterialID) end

---@param objectID integer
---@param quantity? integer
function ui.Model:SetAssociatedObject(objectID, quantity) end

---@param logicTick integer
function ui.Model:RestartAnimation(logicTick) end

function ui.Model:ResetEnvironment() end

---[API reference](https://developer.runescape.com/rs/ui/decorative_components/model.html)
---@class ui.ModelEnvironment
---@field ambient number
---@field contrast number
---@field anticontrast number
---@field sunRGB Vector3
---@field sunDirection Vector3
---@field shadowBias number
---@field envMapID integer
---@field exposureKey number
---@field minAutoExposure number
---@field maxAutoExposure number
---@field bloomScale number
ui.ModelEnvironment = {}

---@return ui.ModelEnvironment
function ui.ModelEnvironment.new() end

---[API reference](https://developer.runescape.com/rs/ui/decorative_components/model.html)
---@class ui.NPCCustomisation
---@field isPlayerClone boolean
---@field modelList integer[]
---@field modelScaleList number[]
---@field modelRotationList Vector3[]
---@field modelTranslationList Vector3[]
---@field modelRecolourList table<integer, integer[]>
---@field modelRematerialList table<integer, integer[]>
---@field recolourDest integer[]
---@field rematerialDest integer[]
---@field playerIdkColour integer[]
ui.NPCCustomisation = {}

---@overload fun(npcID: integer, customisingBody: boolean): ui.NPCCustomisation
---@param customisingBody boolean
---@return ui.NPCCustomisation
function ui.NPCCustomisation.new(customisingBody) end

---@param modelSlot integer
---@param modelID integer
---@param scale? number
---@param translation? Vector3
---@param rotationYawPitchRoll? Vector3
function ui.NPCCustomisation:SetModelSlot(modelSlot, modelID, scale, translation, rotationYawPitchRoll) end

---@param modelSlot integer
---@param rematerialSlot integer
---@param sourceMaterialID integer
---@param replacementMaterialID integer
function ui.NPCCustomisation:SetModelSlotRematerial(modelSlot, rematerialSlot, sourceMaterialID, replacementMaterialID) end

---@param modelSlot integer
---@param recolourSlot integer
---@param sourceColourHSL integer
---@param replacementColourHSL integer
function ui.NPCCustomisation:SetModelSlotRecolour(modelSlot, recolourSlot, sourceColourHSL, replacementColourHSL) end

---[API reference](https://developer.runescape.com/rs/ui/decorative_components/modelgroup.html)
---@class ui.ModelGroup : ui.ComponentCollection
---@field activeCameraID integer
---@field activeCamera ui.ModelCamera?
ui.ModelGroup = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.ModelGroup
function ui.ModelGroup.new(parent, categoryID, dynamicID) end

---@overload fun(self: ui.ModelGroup, camera: ui.ModelCamera): integer
---@return integer
function ui.ModelGroup:AddCamera() end

---@param cameraIndex integer
function ui.ModelGroup:DeleteCamera(cameraIndex) end

---@param cameraIndex integer
---@param transition ui.ModelCameraTransition
---@param transitionMaskSpriteID integer
---@param transitionDurationMs integer
---@return boolean
function ui.ModelGroup:SwitchCamera(cameraIndex, transition, transitionMaskSpriteID, transitionDurationMs) end

---@param cameraIndex integer
---@return boolean
function ui.ModelGroup:IsValidCameraID(cameraIndex) end

---@return ui.ModelCamera?
function ui.ModelGroup:GetCamera() end

---[API reference](https://developer.runescape.com/rs/ui/decorative_components/modelgroup.html)
---@class ui.ModelCamera
---@field clearColour Vector4
---@field useLookAt boolean
---@field transitionRatio number
---@field transitionType ui.ModelCameraTransition
---@field transitionMaskSprite integer
---@field isTransitionInProgress boolean
---@field isTransitionComplete boolean
---@field sortModelsUsingComponentOrder boolean
---@field fov number
---@field position Vector3
---@field lookAt Vector3
---@field yawPitchRoll Vector3
---@field nearPlane number
---@field farPlane number
ui.ModelCamera = {}

---@return ui.ModelCamera
function ui.ModelCamera.new() end

---@param transition ui.ModelCameraTransition
---@param maskSpriteID integer
---@param durationMs integer
function ui.ModelCamera:StartTransition(transition, maskSpriteID, durationMs) end

function ui.ModelCamera:ClearTransition() end

---@param fov number
---@param durationMs integer
function ui.ModelCamera:SetFOV(fov, durationMs) end

---@param position Vector3
---@param durationMs integer
function ui.ModelCamera:SetPosition(position, durationMs) end

---@param target Vector3
---@param durationMs integer
function ui.ModelCamera:SetLookAt(target, durationMs) end

---@param yawPitchRoll Vector3
---@param durationMs integer
function ui.ModelCamera:SetYawPitchRoll(yawPitchRoll, durationMs) end

---@param near number
---@param far number
function ui.ModelCamera:SetClipPlanes(near, far) end

---[API reference](https://developer.runescape.com/rs/ui/decorative_components/radial_progress_overlay.html)
---@class ui.RadialProgressOverlay : ui.Component
---@field curValue number
---@field initialValue number
---@field endValue number
---@field progress number
---@field maskSprite ui.SpriteData
ui.RadialProgressOverlay = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.RadialProgressOverlay
function ui.RadialProgressOverlay.new(parent, categoryID, dynamicID) end

---@param initialValue number
---@param endValue number
---@param flags integer
function ui.RadialProgressOverlay:Start(initialValue, endValue, flags) end

---[API reference](https://developer.runescape.com/rs/ui/decorative_components/rectangle.html)
---@class ui.Rectangle : ui.Component
---@field fill boolean
---@field outlineThickness integer
ui.Rectangle = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.Rectangle
function ui.Rectangle.new(parent, categoryID, dynamicID) end

---[API reference](https://developer.runescape.com/rs/ui/decorative_components/sprite.html)
---@class ui.Sprite : ui.Component
---@field associatedObjectID integer
---@field associatedObjectQuantity integer
---@field associatedObjectQuantityMode ui.ObjectQuantityDisplayMode
---@field sprite integer|RuntimeSprite|PluginImageResource
---@field spriteID integer
---@field runtimeSprite RuntimeSprite?
---@field visualMargins ui.Margin
---@field outlineWidth integer
---@field rotationDegrees number
---@field rotationRadians number
---@field isFlippedHorizontally boolean
---@field isFlippedVertical boolean
---@field isTiling boolean
---@field shadowColour Vector4
---@field shadowRGBA integer
ui.Sprite = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.Sprite
function ui.Sprite.new(parent, categoryID, dynamicID) end

---@param objectID integer
---@param quantity? integer
function ui.Sprite:SetAssociatedObject(objectID, quantity) end

---@overload fun(self: ui.Sprite, horizontalAlignment: ui.AlignMode, verticalAlignment: ui.AlignMode)
---@param alignment ui.AlignMode
function ui.Sprite:AlignTo(alignment) end

---@param config ui.SpriteDataConfig
function ui.Sprite:SetConfig(config) end

---@return ui.SpriteDataConfig
function ui.Sprite:GetConfigCopy() end

---[API reference](https://developer.runescape.com/rs/ui/decorative_components/text.html)
---@class ui.Text : ui.Component
---@field associatedObjectID integer
---@field associatedObjectQuantity integer
---@field content string
---@field font integer
---@field lineSpacing integer
---@field alignHorizontal ui.AlignMode
---@field alignVertical ui.AlignMode
---@field maxLines integer
---@field shadowColour Vector4
---@field shadowRGBA integer
---@field isShadowed boolean
ui.Text = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.Text
function ui.Text.new(parent, categoryID, dynamicID) end

---@param objectID integer
---@param quantity? integer
function ui.Text:SetAssociatedObject(objectID, quantity) end

---@overload fun(self: ui.Text, horizontalAlignment: ui.AlignMode, verticalAlignment: ui.AlignMode)
---@param alignment ui.AlignMode
function ui.Text:AlignTo(alignment) end

---@param config ui.TextDataConfig
function ui.Text:SetConfig(config) end

---@return ui.TextDataConfig
function ui.Text:GetConfigCopy() end

---[API reference](https://developer.runescape.com/rs/ui/interactive_components/button.html)
---@class ui.Button : ui.Component
---@field label string
---@field isToggled boolean
---@field canToggle boolean
---@field mode ui.TriggerMode
---@field associatedObjectID integer
---@field associatedObjectQuantity integer
---@field showAssociatedObjectText boolean
---@field showAssociatedObjectSprite boolean
---@field contentMargin ui.Margin
---@field text ui.TextData
---@field sprite ui.SpriteData
ui.Button = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.Button
function ui.Button.new(parent, categoryID, dynamicID) end

---@param objectID integer
---@param quantity? integer
function ui.Button:SetAssociatedObject(objectID, quantity) end

---[API reference](https://developer.runescape.com/rs/ui/interactive_components/carousel.html)
---@class ui.Carousel : ui.Component
---@field selectedID integer
---@field buttonWidth integer
---@field buttonHeight integer
---@field buttonOffset integer
---@field contentMargin ui.Margin
---@field entryText ui.TextData
---@field buttonSprite ui.SpriteData
---@field backgroundSprite ui.SpriteData
ui.Carousel = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.Carousel
function ui.Carousel.new(parent, categoryID, dynamicID) end

---@overload fun(self: ui.Carousel, id: integer, iconSpriteID: integer): boolean
---@param id integer
---@param label string
---@return boolean
function ui.Carousel:Add(id, label) end

function ui.Carousel:Clear() end

---@param id integer
---@return boolean
function ui.Carousel:HasEntry(id) end

---@param id integer
---@param enabled boolean
---@return boolean
function ui.Carousel:SetEntryEnabled(id, enabled) end

---@param id integer
---@return boolean
function ui.Carousel:GetEntryEnabled(id) end

---[API reference](https://developer.runescape.com/rs/ui/interactive_components/check.html)
---@class ui.Check : ui.Component
---@field label string
---@field value boolean
---@field alignment ui.CheckAlignMode
---@field buttonSize integer
---@field text ui.TextData
---@field sprite ui.SpriteData
ui.Check = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.Check
function ui.Check.new(parent, categoryID, dynamicID) end

---[API reference](https://developer.runescape.com/rs/ui/interactive_components/combo_field.html)
---@class ui.ComboField : ui.Component
---@field hasSelection boolean
---@field selectedID integer
---@field selectedLabel string
---@field entryHeight integer
---@field dropdownMaxVisibleEntries integer
---@field entries ui.ComboEntry[]
---@field numEntries integer
---@field mouseoverForegroundColour Vector4
---@field mouseoverForegroundRGBA integer
---@field mouseoverBackgroundColour Vector4
---@field mouseoverBackgroundRGBA integer
---@field selectedForegroundColour Vector4
---@field selectedForegroundRGBA integer
---@field selectedBackgroundColour Vector4
---@field selectedBackgroundRGBA integer
---@field disabledForegroundColour Vector4
---@field disabledForegroundRGBA integer
---@field caretColour Vector4
---@field caretRGBA integer
---@field errorCaretColour Vector4
---@field errorCaretRGBA integer
---@field selectionHighlightColour Vector4
---@field selectionHighlightRGBA integer
---@field contentMargin ui.Margin
---@field headerMargin ui.Margin
---@field entryText ui.TextData
---@field entrySprite ui.SpriteData
---@field buttonSprite ui.SpriteData
---@field headerSprite ui.SpriteData
---@field scrollbar ui.ScrollBar
ui.ComboField = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.ComboField
function ui.ComboField.new(parent, categoryID, dynamicID) end

---@param label string
---@param id integer
---@return boolean
function ui.ComboField:Add(label, id) end

---@param id integer
---@return boolean
function ui.ComboField:Remove(id) end

function ui.ComboField:Clear() end

function ui.ComboField:UnselectAll() end

---@param id integer
---@param triggerEvents? boolean
---@return boolean
function ui.ComboField:Select(id, triggerEvents) end

---@param id integer
---@return boolean
function ui.ComboField:HasEntry(id) end

---@overload fun(self: ui.ComboField, entriesMap: table<string, integer>, selectedID?: integer): boolean
---@param entries string[]
---@param selectedID? integer
---@return boolean
function ui.ComboField:SetEntries(entries, selectedID) end

---[API reference](https://developer.runescape.com/rs/ui/interactive_components/combo_field.html)
---@class ui.ComboEntry
---@field text string
---@field id integer
---@field selectable boolean

---[API reference](https://developer.runescape.com/rs/ui/interactive_components/input_field.html)
---@class ui.InputField : ui.Component
---@field content string
---@field contentQuantity integer?
---@field visibility ui.TextContentVisibilityMode
---@field filterMode ui.InputFieldFilterMode
---@field maxLength integer
---@field inputMode ui.InputFieldKeyHandlingMode
---@field emptyText string
---@field caretColour Vector4
---@field caretRGBA integer
---@field errorCaretColour Vector4
---@field errorCaretRGBA integer
---@field selectionHighlightColour Vector4
---@field selectionHighlightRGBA integer
---@field emptyTextColour Vector4
---@field emptyTextRGBA integer
---@field contentMargin ui.Margin
---@field text ui.TextData
---@field containerSprite ui.SpriteData
---@field scrollbar ui.ScrollBar
ui.InputField = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.InputField
function ui.InputField.new(parent, categoryID, dynamicID) end

---@param visibility ui.TextContentVisibilityMode
---@param filter ui.InputFieldFilterMode
---@param maxLength integer
function ui.InputField:Setup(visibility, filter, maxLength) end

---[API reference](https://developer.runescape.com/rs/ui/interactive_components/list.html)
---@class ui.List : ui.Component
---@field numSelectedEntries integer
---@field selectedEntries ui.ListEntry[]
---@field entryHeight integer
---@field entryIconScale integer
---@field dropdownButtonOffset integer
---@field dropdownButtonSize integer
---@field dropdownMaxVisibleEntries integer
---@field isDropdown boolean
---@field maxSelected integer
---@field entries ui.ListEntry[]
---@field contentMargin ui.Margin
---@field headerMargin ui.Margin
---@field scrollbar ui.ScrollBar
---@field entryText ui.TextData
---@field entrySprite ui.SpriteData
---@field buttonSprite ui.SpriteData
---@field headerSprite ui.SpriteData
ui.List = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.List
function ui.List.new(parent, categoryID, dynamicID) end

---@param label string
---@param id integer
---@return boolean
function ui.List:Add(label, id) end

---@overload fun(self: ui.List, entriesMap: table<string, integer>, selectedID?: integer): boolean
---@param entries string[]
---@param selectedID? integer
---@return boolean
function ui.List:SetEntries(entries, selectedID) end

function ui.List:Clear() end

function ui.List:UnselectAll() end

---@param id integer
---@param enabled boolean
---@return boolean
function ui.List:SetEntryEnabled(id, enabled) end

---@param id integer
---@param visible boolean
---@return boolean
function ui.List:SetEntryVisible(id, visible) end

---@param id integer
---@param selected boolean
---@param triggerEvents? boolean
---@return boolean
function ui.List:SetEntrySelected(id, selected, triggerEvents) end

---@param id integer
---@param spriteID integer
---@return boolean
function ui.List:SetEntryIcon(id, spriteID) end

---@param id integer
---@return boolean
function ui.List:GetEntryEnabled(id) end

---@param id integer
---@return boolean
function ui.List:GetEntryVisible(id) end

---@param id integer
---@return boolean
function ui.List:GetEntrySelected(id) end

---@param id integer
---@return boolean
function ui.List:HasEntry(id) end

---[API reference](https://developer.runescape.com/rs/ui/interactive_components/list.html)
---@class ui.ListEntry
---@field text string
---@field id integer
---@field enabled boolean
---@field visible boolean
---@field selected boolean

---[API reference](https://developer.runescape.com/rs/ui/interactive_components/radio_group.html)
---@class ui.RadioGroup : ui.Component
---@field numSelected integer
---@field selectedValues integer[]
---@field selectedLabels string[]
---@field entryMargin ui.Margin
---@field labelsText ui.TextData
---@field buttonSprite ui.SpriteData
ui.RadioGroup = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.RadioGroup
function ui.RadioGroup.new(parent, categoryID, dynamicID) end

---@param id integer
---@param label string
---@return boolean
function ui.RadioGroup:Add(id, label) end

---@param id integer
---@return boolean
function ui.RadioGroup:Remove(id) end

---@param id integer
---@return boolean
function ui.RadioGroup:HasEntry(id) end

---@param entries table<string, integer>
---@return boolean
function ui.RadioGroup:SetEntries(entries) end

---@param selectionIndex integer
---@return integer
function ui.RadioGroup:GetSelectedValue(selectionIndex) end

---@param selectionIndex integer
---@return string
function ui.RadioGroup:GetSelectedLabel(selectionIndex) end

---@param id integer
---@return boolean
function ui.RadioGroup:GetOptionEnabled(id) end

---@param id integer
---@param enabled boolean
---@return boolean
function ui.RadioGroup:SetOptionEnabled(id, enabled) end

---@param id integer
---@param selected boolean
---@param triggerEvents? boolean
---@return boolean
function ui.RadioGroup:SetOptionSelected(id, selected, triggerEvents) end

---@param numColumns integer
---@param spacing integer
---@param buttonSize integer
---@param buttonLabelSpacing integer
function ui.RadioGroup:SetVisualParams(numColumns, spacing, buttonSize, buttonLabelSpacing) end

---@param minSelectedEntries integer
---@param maxSelectedEntries integer
---@return boolean
function ui.RadioGroup:SetSelectionLimits(minSelectedEntries, maxSelectedEntries) end

---[API reference](https://developer.runescape.com/rs/ui/interactive_components/slider.html)
---@class ui.Slider : ui.Component
---@field value integer
---@field valueLabel string
---@field minValue integer
---@field maxValue integer
---@field numValues integer
---@field scale integer
---@field rate integer
---@field labelsText ui.TextData
---@field thumbSprite ui.SpriteData
---@field trackSprite ui.SpriteData
---@field notchSprite ui.SpriteData
ui.Slider = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.Slider
function ui.Slider.new(parent, categoryID, dynamicID) end

---@overload fun(self: ui.Slider, min: integer, max: integer, curValue: integer, valueDisplayDivisor: integer, incrementRate: integer): boolean
---@overload fun(self: ui.Slider, entries: string[], selectedValue?: integer): boolean
---@overload fun(self: ui.Slider, entriesMap: table<string, integer>, selectedValue?: integer): boolean
---@param max integer
---@param curValue integer
---@return boolean
function ui.Slider:Setup(max, curValue) end

---@param value integer
---@param triggerEvents? boolean
---@return boolean
function ui.Slider:SetValue(value, triggerEvents) end

---[API reference](https://developer.runescape.com/rs/ui/interface.html)
---@class ui.Interface
---@field id integer
---@field clientOnly boolean
local ui_Interface = {}

---@overload fun(self: ui.Interface, interfaceID: integer, staticID: integer, categoryID: integer, dynamicID: integer): ui.Component?
---@param interfaceID integer
---@param staticID integer
---@return ui.Component?
function ui_Interface:GetComponent(interfaceID, staticID) end

---[API reference](https://developer.runescape.com/rs/ui/interface.html)
---@class ui.Interfaces
ui.Interfaces = {}

---@param interfaceID integer
---@return ui.Interface?
function ui.Interfaces:GetInterface(interfaceID) end

---@overload fun(self: ui.Interfaces, combinedID: integer, categoryID: integer, dynamicID: integer): ui.Component?
---@overload fun(self: ui.Interfaces, interfaceID: integer, staticID: integer): ui.Component?
---@overload fun(self: ui.Interfaces, interfaceID: integer, staticID: integer, categoryID: integer, dynamicID: integer): ui.Component?
---@param combinedID integer
---@return ui.Component?
function ui.Interfaces:GetComponent(combinedID) end

---@class ui.CutsceneLayer : ui.ComponentCollection

---[API reference](https://developer.runescape.com/rs/ui/layout_components/grid.html)
---@class ui.Grid : ui.ComponentCollection
---@field cellWidth integer
---@field cellHeight integer
---@field columns integer
---@field rows integer
---@field hasFixedCellSizes boolean
---@field spacing integer
ui.Grid = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.Grid
function ui.Grid.new(parent, categoryID, dynamicID) end

---@param columns integer
---@param rows integer
function ui.Grid:SetColumnRows(columns, rows) end

---@param width integer
---@param height integer
function ui.Grid:SetCellSize(width, height) end

---[API reference](https://developer.runescape.com/rs/ui/layout_components/group_box.html)
---@class ui.LabelData

---@class ui.GroupBox : ui.ComponentCollection
---@field headerWidth integer
---@field headerHeight integer
---@field headerOffsetX integer
---@field headerOffsetY integer
---@field headerAlignment ui.GroupBoxHeaderAlignMode
---@field headerText ui.LabelData
---@field contentBackgroundSprite ui.SpriteData
---@field headerBackgroundSprite ui.SpriteData
---@field contentMargin ui.Margin
ui.GroupBox = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.GroupBox
function ui.GroupBox.new(parent, categoryID, dynamicID) end

---@param width integer
---@param height integer
---@param offsetX integer
---@param offsetY integer
---@param alignment ui.GroupBoxHeaderAlignMode
function ui.GroupBox:SetHeaderLayout(width, height, offsetX, offsetY, alignment) end

---[API reference](https://developer.runescape.com/rs/ui/layout_components/layer.html)
---@class ui.Layer : ui.ComponentCollection
ui.Layer = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.Layer
function ui.Layer.new(parent, categoryID, dynamicID) end

---[API reference](https://developer.runescape.com/rs/ui/layout_components/paged_carousel.html)
---@class ui.PagedCarousel : ui.ComponentCollection
---@field isSinglePageDisplay boolean
---@field numFullyVisiblePages integer
---@field isSwitchingPages boolean
---@field pageSpacing integer
---@field inactivePageVisibility number
---@field inactivePageScale number
---@field inactivePageReceiveInput boolean
---@field inactivePageFadeRegionSize integer
---@field buttonWidth integer
---@field buttonHeight integer
---@field buttonDisplayMode ui.CarouselButtonDisplayMode
---@field buttonSprite ui.SpriteData
---@field pageBackgroundSprite ui.SpriteData
---@field pageContentMargin ui.Margin
ui.PagedCarousel = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.PagedCarousel
function ui.PagedCarousel.new(parent, categoryID, dynamicID) end

---[API reference](https://developer.runescape.com/rs/ui/layout_components/paged_layer.html)
---@class ui.PagedLayer : ui.ComponentCollection
---@field activePage integer
---@field numPages integer
---@field numBuiltinPages integer
---@field contentMargin ui.Margin
---@field backgroundSprite ui.SpriteData
ui.PagedLayer = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.PagedLayer
function ui.PagedLayer.new(parent, categoryID, dynamicID) end

---@param pageIndex integer
---@param enabled boolean
function ui.PagedLayer:SetPageEnabled(pageIndex, enabled) end

---@param pageIndex integer
---@return boolean
function ui.PagedLayer:GetPageEnabled(pageIndex) end

---@param pageIndex integer
---@param label string
function ui.PagedLayer:SetPageLabel(pageIndex, label) end

---@param pageIndex integer
---@return string
function ui.PagedLayer:GetPageLabel(pageIndex) end

---@param pageIndex integer
---@param iconSpriteID integer
function ui.PagedLayer:SetPageIcon(pageIndex, iconSpriteID) end

---@param pageIndex integer
---@return integer
function ui.PagedLayer:GetPageIcon(pageIndex) end

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.PagedLayerHeader
function ui.PagedLayer:AddHeader(parent, categoryID, dynamicID) end

---[API reference](https://developer.runescape.com/rs/ui/layout_components/paged_layer.html)
---@class ui.PagedLayerHeader
---@field target ui.PagedLayer
---@field isHorizontal boolean
---@field contentMargin ui.Margin
---@field pageHeaderMargin ui.Margin
---@field entryText ui.TextData
---@field backgroundSprite ui.SpriteData
---@field disabledPageIcon ui.SpriteData
---@field pageHeaderSprite ui.SpriteData

---[API reference](https://developer.runescape.com/rs/ui/layout_components/panel.html)
---@class ui.Panel : ui.ComponentCollection
---@field isVertical boolean
---@field spacing integer
ui.Panel = {}

---@param parent ui.ComponentCollection
---@param categoryID? integer
---@param dynamicID? integer
---@return ui.Panel
function ui.Panel.new(parent, categoryID, dynamicID) end

---[API reference](https://developer.runescape.com/rs/ui/stylesheets.html)
---@class ui.StyleValue
---@field [string] table<string, any>
ui.StyleValue = {}

---[API reference](https://developer.runescape.com/rs/ui/stylesheets.html)
---@class ui.StyleSheet
---@field id integer
---@field parent ui.StyleSheet
---@field parentID integer
---@field [integer] integer
local ui_StyleSheet = {}

---@param property integer
---@return integer?
function ui_StyleSheet:GetValue(property) end

---@param property integer
---@param value integer
function ui_StyleSheet:SetValue(property, value) end

---@param property integer
---@return boolean
function ui_StyleSheet:HasValue(property) end

---[API reference](https://developer.runescape.com/rs/ui/stylesheets.html)
---@class ui.StyleSheets
---@field [integer] ui.StyleSheet
ui.StyleSheets = {}

---@param styleSheetID integer
---@return ui.StyleSheet?
function ui.StyleSheets:Find(styleSheetID) end

---@param styleSheetID integer
---@return boolean
function ui.StyleSheets:Contains(styleSheetID) end

---@class game.options
---@field AmbientOcclusion ClientOption
---@field AnimationQuality ClientOption
---@field AnisotropicFiltering ClientOption
---@field AntialiasingMode ClientOption
---@field AntialiasingQuality ClientOption
---@field Bloom ClientOption
---@field CanopyCutout ClientOption
---@field CustomPlayerModelCount ClientOption
---@field DOF ClientOption
---@field DrawDistance ClientOption
---@field EntityHighlights ClientOption
---@field GameRenderScale ClientOption
---@field GroundBlending ClientOption
---@field GroundDecor ClientOption
---@field LightingQuality ClientOption
---@field ParticleQuality ClientOption
---@field Reflections ClientOption
---@field ShadowQuality ClientOption
---@field Shadows ClientOption
---@field SmoothClipFade ClientOption
---@field Texturing ClientOption
---@field MaxBackgroundFps ClientOption
---@field MaxForegroundFps ClientOption
---@field VolumetricLighting ClientOption
---@field VSync ClientOption
---@field VolumeBackgroundEffects ClientOption
---@field VolumeLoginMusic ClientOption
---@field VolumeMainEffects ClientOption
---@field VolumeMainMusic ClientOption
---@field VolumeMaster ClientOption
---@field VolumeSpeech ClientOption
---@field RemoveRoof ClientOption
---@field CursorScale ClientOption
---@field CutsceneSubtitles ClientOption
---@field Language ClientOption
---@field InterfaceScale ClientOption
---@field Brightness ClientOption
---@field ConsoleKey ClientOption
---@field CustomCursors ClientOption
---@field DeviceCapOverrides ClientOption
---@field Diagnostics ClientOption
---@field RichPresence ClientOption
---@field HapticFeedback ClientOption
game.options = {}

---@class Chat
Chat = {}

---@param message string
function Chat.AddMessage(message) end

---@class GrandExchange
GrandExchange = {}

---@param slot integer
---@return GrandExchangeOffer?
function GrandExchange.GetOffer(slot) end

---@return integer
function GrandExchange.MaxOffers() end

---@class ui.TextDataConfig
---@field font integer
---@field lineSpacing integer
---@field alignHorizontal ui.AlignMode
---@field alignVertical ui.AlignMode
---@field maxLines integer
---@field alpha number
---@field colour Vector4
---@field rgba integer
---@field shadowColour Vector4
---@field shadowRGBA integer
---@field isShadowed boolean
ui.TextDataConfig = {}

---@return ui.TextDataConfig
function ui.TextDataConfig.new() end

---@class ui.SpriteDataConfig
---@field visualMargins ui.Margin
---@field outlineWidth integer
---@field rotationRadians number
---@field rotationDegrees number
---@field alpha number
---@field colour Vector4
---@field rgba integer
---@field shadowColour Vector4
---@field shadowRGBA integer
---@field isFlippedHorizontally boolean
---@field isFlippedVertical boolean
---@field isTiling boolean
ui.SpriteDataConfig = {}

---@return ui.SpriteDataConfig
function ui.SpriteDataConfig.new() end

---@class PluginURL

---@class RuntimeSprite

---@class PluginImageResource : PluginResource

---@class PluginAudioResource : PluginResource

-- Event subscriptions

---@class Event.Logic
---@field Subscribe fun(reference: string, callback: fun(event: LogicEvent))
---@field Unsubscribe fun(reference: string)
Event.Logic = {}

---@class Event.ServerLogic
---@field Subscribe fun(reference: string, callback: fun())
---@field Unsubscribe fun(reference: string)
Event.ServerLogic = {}

---@class Event.Draw
---@field Subscribe fun(reference: string, callback: fun(event: DrawEvent))
---@field Unsubscribe fun(reference: string)
Event.Draw = {}

---@class Event.OptionalDependencyChanged
---@field Subscribe fun(reference: string, callback: fun(event: OptionalDependencyChangedEvent))
---@field Unsubscribe fun(reference: string)
Event.OptionalDependencyChanged = {}

---@class Event.OptionalPermissionChanged
---@field Subscribe fun(reference: string, callback: fun(event: OptionalPermissionChangedEvent))
---@field Unsubscribe fun(reference: string)
Event.OptionalPermissionChanged = {}

---@class Event.KeyUp
---@field Subscribe fun(reference: string, callback: fun(event: KeyUpEvent))
---@field Unsubscribe fun(reference: string)
Event.KeyUp = {}

---@class Event.KeyDown
---@field Subscribe fun(reference: string, callback: fun(event: KeyDownEvent))
---@field Unsubscribe fun(reference: string)
Event.KeyDown = {}

---@class Event.KeyTyped
---@field Subscribe fun(reference: string, callback: fun(event: KeyTypedEvent))
---@field Unsubscribe fun(reference: string)
Event.KeyTyped = {}

---@class Event.VarTransmit
---@field Subscribe fun(reference: string, callback: fun(event: VarTransmitEvent))
---@field Unsubscribe fun(reference: string)
Event.VarTransmit = {}

---@class Event.ChatMessage
---@field Subscribe fun(reference: string, callback: fun(event: ChatMessageEvent))
---@field Unsubscribe fun(reference: string)
Event.ChatMessage = {}

---@class Event.PlayerEntityAdded
---@field Subscribe fun(reference: string, callback: fun(event: PlayerEntityAddedEvent))
---@field Unsubscribe fun(reference: string)
Event.PlayerEntityAdded = {}

---@class Event.PlayerEntityRemoved
---@field Subscribe fun(reference: string, callback: fun(event: PlayerEntityRemovedEvent))
---@field Unsubscribe fun(reference: string)
Event.PlayerEntityRemoved = {}

---@class Event.NPCEntityAdded
---@field Subscribe fun(reference: string, callback: fun(event: NPCEntityAddedEvent))
---@field Unsubscribe fun(reference: string)
Event.NPCEntityAdded = {}

---@class Event.NPCEntityRemoved
---@field Subscribe fun(reference: string, callback: fun(event: NPCEntityRemovedEvent))
---@field Unsubscribe fun(reference: string)
Event.NPCEntityRemoved = {}

---@class Event.ObjStackEntityAdded
---@field Subscribe fun(reference: string, callback: fun(event: ObjStackEntityAddedEvent))
---@field Unsubscribe fun(reference: string)
Event.ObjStackEntityAdded = {}

---@class Event.ObjStackEntityRemoved
---@field Subscribe fun(reference: string, callback: fun(event: ObjStackEntityRemovedEvent))
---@field Unsubscribe fun(reference: string)
Event.ObjStackEntityRemoved = {}

---@class Event.ObjStackEntityChanged
---@field Subscribe fun(reference: string, callback: fun(event: ObjStackEntityChangedEvent))
---@field Unsubscribe fun(reference: string)
Event.ObjStackEntityChanged = {}

---@class Event.WindowFocusChanged
---@field Subscribe fun(reference: string, callback: fun(event: WindowFocusChangedEvent))
---@field Unsubscribe fun(reference: string)
Event.WindowFocusChanged = {}

---@class Event.GameStateChanged
---@field Subscribe fun(reference: string, callback: fun(event: GameStateChangedEvent))
---@field Unsubscribe fun(reference: string)
Event.GameStateChanged = {}

---@class Event.EntityDraw
---Return false from the callback to skip drawing this entity.
---@field Subscribe fun(reference: string, callback: fun(event: EntityDrawEvent): boolean)
---@field Unsubscribe fun(reference: string)
Event.EntityDraw = {}

---@class Event.WindowSizeChanged
---@field Subscribe fun(reference: string, callback: fun(event: WindowSizeChangedEvent))
---@field Unsubscribe fun(reference: string)
Event.WindowSizeChanged = {}

---@class Event.SkillTransmit
---@field Subscribe fun(reference: string, callback: fun(event: SkillTransmitEvent))
---@field Unsubscribe fun(reference: string)
Event.SkillTransmit = {}

---@class Event.RunEnergyTransmit
---@field Subscribe fun(reference: string, callback: fun(event: RunEnergyTransmitEvent))
---@field Unsubscribe fun(reference: string)
Event.RunEnergyTransmit = {}

---@class Event.RunWeightTransmit
---@field Subscribe fun(reference: string, callback: fun(event: RunWeightTransmitEvent))
---@field Unsubscribe fun(reference: string)
Event.RunWeightTransmit = {}

---@class Event.MiniMenuOpened
---@field Subscribe fun(reference: string, callback: fun(event: MiniMenuOpenedEvent))
---@field Unsubscribe fun(reference: string)
Event.MiniMenuOpened = {}

---@class Event.MiniMenuClosed
---@field Subscribe fun(reference: string, callback: fun(event: MiniMenuClosedEvent))
---@field Unsubscribe fun(reference: string)
Event.MiniMenuClosed = {}

---@class Event.MiniMenuReady
---@field Subscribe fun(reference: string, callback: fun(event: MiniMenuReadyEvent))
---@field Unsubscribe fun(reference: string)
Event.MiniMenuReady = {}

---@class Event.MiniMenuEntryAdded
---@field Subscribe fun(reference: string, callback: fun(event: MiniMenuEntryAddedEvent))
---@field Unsubscribe fun(reference: string)
Event.MiniMenuEntryAdded = {}

---@class Event.MiniMenuEntrySelected
---@field Subscribe fun(reference: string, callback: fun(event: MiniMenuEntrySelectedEvent))
---@field Unsubscribe fun(reference: string)
Event.MiniMenuEntrySelected = {}

---@class Event.LocAdded
---@field Subscribe fun(reference: string, callback: fun(event: LocAddedEvent))
---@field Unsubscribe fun(reference: string)
Event.LocAdded = {}

---@class Event.LocRemoved
---@field Subscribe fun(reference: string, callback: fun(event: LocRemovedEvent))
---@field Unsubscribe fun(reference: string)
Event.LocRemoved = {}

---@class Event.LocCustomised
---@field Subscribe fun(reference: string, callback: fun(event: LocCustomisedEvent))
---@field Unsubscribe fun(reference: string)
Event.LocCustomised = {}

---@class Event.LocAnimation
---@field Subscribe fun(reference: string, callback: fun(event: LocAnimationEvent))
---@field Unsubscribe fun(reference: string)
Event.LocAnimation = {}

---@class Event.InventoryAdded
---@field Subscribe fun(reference: string, callback: fun(event: InventoryAddedEvent))
---@field Unsubscribe fun(reference: string)
Event.InventoryAdded = {}

---@class Event.InventoryUpdated
---@field Subscribe fun(reference: string, callback: fun(event: InventoryUpdatedEvent))
---@field Unsubscribe fun(reference: string)
Event.InventoryUpdated = {}

---@class Event.InventoryRemoved
---@field Subscribe fun(reference: string, callback: fun(event: InventoryRemovedEvent))
---@field Unsubscribe fun(reference: string)
Event.InventoryRemoved = {}

---@class Event.GrandExchangeOfferUpdated
---@field Subscribe fun(reference: string, callback: fun(event: GrandExchangeOfferUpdatedEvent))
---@field Unsubscribe fun(reference: string)
Event.GrandExchangeOfferUpdated = {}

---@class Event.WorldCreated
---@field Subscribe fun(reference: string, callback: fun(event: WorldCreatedEvent))
---@field Unsubscribe fun(reference: string)
Event.WorldCreated = {}

---@class Event.WorldUpdated
---@field Subscribe fun(reference: string, callback: fun())
---@field Unsubscribe fun(reference: string)
Event.WorldUpdated = {}

---@class Event.RegionCreated
---@field Subscribe fun(reference: string, callback: fun(event: RegionCreatedEvent))
---@field Unsubscribe fun(reference: string)
Event.RegionCreated = {}

---@class Event.RegionUpdated
---@field Subscribe fun(reference: string, callback: fun())
---@field Unsubscribe fun(reference: string)
Event.RegionUpdated = {}

---@class Event.SettingsLayerReady
---@field Subscribe fun(reference: string, callback: fun(event: SettingsLayerReadyEvent))
---@field Unsubscribe fun(reference: string)
Event.SettingsLayerReady = {}

---@class Event.ContentLayerReady
---@field Subscribe fun(reference: string, callback: fun(event: ContentLayerReadyEvent))
---@field Unsubscribe fun(reference: string)
Event.ContentLayerReady = {}

-- Configuration lookups

---@class config.Achievement
---@field FromID fun(id: integer): AchievementType
---@field [string] AchievementType
config.Achievement = {}

---@class config.BaseAnimSet
---@field FromID fun(id: integer): BaseAnimSetType
---@field [string] BaseAnimSetType
config.BaseAnimSet = {}

---@class config.Cursor
---@field FromID fun(id: integer): CursorType
---@field [string] CursorType
config.Cursor = {}

---@class config.DBRow
---@field FromID fun(id: integer): DBRowType
---@field [string] DBRowType
config.DBRow = {}

---@class config.DBTable
---@field FromID fun(id: integer): DBTableType
---@field [string] DBTableType
config.DBTable = {}

---@class config.Enum
---@field FromID fun(id: integer): EnumType
---@field [string] EnumType
config.Enum = {}

---@class config.Font
---@field FromID fun(id: integer): FontType
---@field [string] FontType
config.Font = {}

---@class config.Headbar
---@field FromID fun(id: integer): HeadbarType
---@field [string] HeadbarType
config.Headbar = {}

---@class config.Hitmark
---@field FromID fun(id: integer): HitmarkType
---@field [string] HitmarkType
config.Hitmark = {}

---@class config.Inv
---@field FromID fun(id: integer): InvType
---@field [string] InvType
config.Inv = {}

---@class config.Loc
---@field FromID fun(id: integer): LocType
---@field [string] LocType
config.Loc = {}

---@class config.MapElement
---@field FromID fun(id: integer): MapElementType
---@field [string] MapElementType
config.MapElement = {}

---@class config.NPC
---@field FromID fun(id: integer): NPCType
---@field [string] NPCType
config.NPC = {}

---@class config.Obj
---@field FromID fun(id: integer): ObjType
---@field [string] ObjType
config.Obj = {}

---@class config.Param
---@field FromID fun(id: integer): ParamType
---@field [string] ParamType
config.Param = {}

---@class config.Quest
---@field FromID fun(id: integer): QuestType
---@field [string] QuestType
config.Quest = {}

---@class config.Seq
---@field FromID fun(id: integer): SeqType
---@field [string] SeqType
config.Seq = {}

---@class config.SpotAnim
---@field FromID fun(id: integer): SpotAnimType
---@field [string] SpotAnimType
config.SpotAnim = {}

---@class config.Struct
---@field FromID fun(id: integer): StructType
---@field [string] StructType
config.Struct = {}

---@class var.VarClient
---@field FromID fun(id: integer): VarType
---@field [string] VarType
var.VarClient = {}

---@class var.VarPlayer
---@field FromID fun(id: integer): VarType
---@field [string] VarType
var.VarPlayer = {}

-- Game IDs

---@class id.Achievement
---@field [string] integer
id.Achievement = {}

---@class id.BaseAnimSet
---@field [string] integer
id.BaseAnimSet = {}

---@class id.Category
---@field FromID fun(id: integer): string
---@field [string] integer
id.Category = {}

---@class id.Component
---@field [string] integer
id.Component = {}

---@class id.Cursor
---@field [string] integer
id.Cursor = {}

---@class id.DBRow
---@field [string] integer
id.DBRow = {}

---@class id.DBTable
---@field [string] integer
id.DBTable = {}

---@class id.Enum
---@field [string] integer
id.Enum = {}

---@class id.Font
---@field [string] integer
id.Font = {}

---@class id.Headbar
---@field [string] integer
id.Headbar = {}

---@class id.Hitmark
---@field [string] integer
id.Hitmark = {}

---@class id.Interface
---@field [string] integer
id.Interface = {}

---@class id.Inv
---@field [string] integer
id.Inv = {}

---@class id.Loc
---@field [string] integer
id.Loc = {}

---@class id.MapElement
---@field [string] integer
id.MapElement = {}

---@class id.Material
---@field FromID fun(id: integer): string
---@field [string] integer
id.Material = {}

---@class id.Model
---@field FromID fun(id: integer): string
---@field [string] integer
id.Model = {}

---@class id.Music
---@field [string] integer
id.Music = {}

---@class id.NPC
---@field [string] integer
id.NPC = {}

---@class id.Obj
---@field [string] integer
id.Obj = {}

---@class id.Param
---@field [string] integer
id.Param = {}

---@class id.Quest
---@field [string] integer
id.Quest = {}

---@class id.Seq
---@field [string] integer
id.Seq = {}

---@class id.Sound
---@field [string] integer
id.Sound = {}

---@class id.SpotAnim
---@field [string] integer
id.SpotAnim = {}

---@class id.Sprite
---@field FromID fun(id: integer): string
---@field [string] integer
id.Sprite = {}

---@class id.Struct
---@field [string] integer
id.Struct = {}

---@class id.StyleSheet
---@field [string] integer
id.StyleSheet = {}

---@class id.VarClient
---@field [string] integer
id.VarClient = {}

---@class id.VarPlayer
---@field [string] integer
id.VarPlayer = {}

-- Enumerations

---[API reference](https://developer.runescape.com/rs/audio/index.html)
---@enum audio.SoundType
audio.SoundType = {
    INVALID = 255,
    ENTITY = 0,
    LOCATION = 1,
    LOCATION_RANDOM = 2,
    GENERAL_ANIMATION = 3,
    LOCATION_ANIMATION = 4,
    ENTITY_ANIMATION = 5,
    SPOT_ANIMATION = 6,
    SCRIPT = 7,
    SERVER_TRIGGERED = 8,
    MUSIC = 9,
    JINGLE = 10,
    ENTITY_MOVEMENT = 11,
    INTERFACE_ANIMATION = 12,
}

---[API reference](https://developer.runescape.com/rs/audio/index.html)
---@enum audio.AudioBus
audio.AudioBus = {
    MASTER = 0,
    SFX = 1,
    MUSIC = 2,
    MUSIC_LOGIN = 3,
    AMBIENT = 4,
    VOICEOVER = 5,
    SFX_SUB = 6,
    MUSIC_SUB = 7,
    DIALOG_SUB = 8,
    PLAYER_ANIMATION_SUB = 9,
    NPC_ANIMATION_SUB = 10,
    LOCATION_ANIMATION_SUB = 11,
    GENERAL_ANIMATION_SUB = 12,
    LOCATIONS_SUB = 13,
    LOCATION_RANDOM_SUB = 14,
    LOCATION_GENERIC_SUB = 15,
}

---[API reference](https://developer.runescape.com/rs/audio/index.html)
---@enum audio.EmitterShape
audio.EmitterShape = {
    SPHERE = 0,
    BOX = 1,
    SPHERE_NO_PANNING = 2,
    BOX_NO_PANNING = 3,
    NONE = 4,
}

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@enum EntityType
EntityType = {
    LOCATION = 0,
    NPC = 1,
    PLAYER = 2,
    OBJSTACK = 3,
    COMBINED_LOCATION_SECTION = 12,
}

---[API reference](https://developer.runescape.com/rs/core/events.html)
---@alias GameState integer
---@class GameStateConstants
---@field FromID fun(id: integer): string
GameState = {
    BOOT = 0,
    INIT = 1,
    LOGINSCREEN = 10,
    LOBBY = 20,
    ACCOUNT_CREATE = 23,
    GAME = 30,
    RECONNECTING = 35,
    RECONNECTING_FULL = 36,
    SWITCH_WORLD = 37,
    LOADING = 40,
}


---[API reference](https://developer.runescape.com/rs/core/keyboard.html)
---@enum ModifierKey
ModifierKey = {
    SHIFT = 1,
    CONTROL = 2,
    ALT = 4,
    META = 8,
    ANY = 7,
    ANY_INC_META = 15,
}

---[API reference](https://developer.runescape.com/rs/core/keyboard.html)
---@alias GameKey integer
---@class GameKeyConstants
---@field FromID fun(id: integer): string
GameKey = {
    F1 = 1,
    F2 = 2,
    F3 = 3,
    F4 = 4,
    F5 = 5,
    F6 = 6,
    F7 = 7,
    F8 = 8,
    F9 = 9,
    F10 = 10,
    F11 = 11,
    F12 = 12,
    ESCAPE = 13,
    _1 = 16,
    _2 = 17,
    _3 = 18,
    _4 = 19,
    _5 = 20,
    _6 = 21,
    _7 = 22,
    _8 = 23,
    _9 = 24,
    _0 = 25,
    MINUS = 26,
    EQUALS = 27,
    CONSOLE = 28,
    Q = 32,
    W = 33,
    E = 34,
    R = 35,
    T = 36,
    Y = 37,
    U = 38,
    I = 39,
    O = 40,
    P = 41,
    LEFT_BRACKET = 42,
    RIGHT_BRACKET = 43,
    A = 48,
    S = 49,
    D = 50,
    F = 51,
    G = 52,
    H = 53,
    J = 54,
    K = 55,
    L = 56,
    SEMICOLON = 57,
    APOSTROPHE = 58,
    HASH = 59,
    Z = 64,
    X = 65,
    C = 66,
    V = 67,
    B = 68,
    N = 69,
    M = 70,
    COMMA = 71,
    FULLSTOP = 72,
    SLASH = 73,
    BACKSLASH = 74,
    TAB = 80,
    SHIFT = 81,
    CONTROL = 82,
    SPACE = 83,
    ENTER = 84,
    BACKSPACE = 85,
    ALT = 86,
    NUMPAD_ADD = 87,
    NUMPAD_SUBTRACT = 88,
    NUMPAD_MULTIPLY = 89,
    NUMPAD_DIVIDE = 90,
    CLEAR = 91,
    LEFT = 96,
    RIGHT = 97,
    UP = 98,
    DOWN = 99,
    INSERT = 100,
    DELETE = 101,
    HOME = 102,
    END = 103,
    PAGE_UP = 104,
    PAGE_DOWN = 105,
}


---[API reference](https://developer.runescape.com/rs/core/keyboard.html)
---@enum SystemKey
SystemKey = {
    BACKSPACE = 8,
    TAB = 9,
    CLEAR = 12,
    RETURN = 13,
    ENTER = 13,
    SHIFT_LEFT = 16,
    CONTROL_LEFT = 17,
    ALT_LEFT = 18,
    ESCAPE = 27,
    SPACE = 32,
    PAGE_UP = 33,
    PAGE_DOWN = 34,
    END = 35,
    HOME = 36,
    LEFT = 37,
    UP = 38,
    RIGHT = 39,
    DOWN = 40,
    INSERT = 45,
    DELETE = 46,
    _0 = 48,
    _1 = 49,
    _2 = 50,
    _3 = 51,
    _4 = 52,
    _5 = 53,
    _6 = 54,
    _7 = 55,
    _8 = 56,
    _9 = 57,
    A = 65,
    B = 66,
    C = 67,
    D = 68,
    E = 69,
    F = 70,
    G = 71,
    H = 72,
    I = 73,
    J = 74,
    K = 75,
    L = 76,
    M = 77,
    N = 78,
    O = 79,
    P = 80,
    Q = 81,
    R = 82,
    S = 83,
    T = 84,
    U = 85,
    V = 86,
    W = 87,
    X = 88,
    Y = 89,
    Z = 90,
    NUMPAD_MULTIPLY = 106,
    NUMPAD_ADD = 107,
    NUMPAD_SUBTRACT = 109,
    NUMPAD_DECIMAL = 110,
    NUMPAD_DIVIDE = 111,
    F1 = 112,
    F2 = 113,
    F3 = 114,
    F4 = 115,
    F5 = 116,
    F6 = 117,
    F7 = 118,
    F8 = 119,
    F9 = 120,
    F10 = 121,
    F11 = 122,
    F12 = 123,
    SEMICOLON = 186,
    EQUALS = 187,
    COMMA = 188,
    MINUS = 189,
    FULLSTOP = 190,
    SLASH = 191,
    APOSTROPHE = 192,
    LEFT_BRACKET = 219,
    BACKSLASH = 220,
    RIGHT_BRACKET = 221,
    HASH = 222,
    CONSOLE = 7331,
}

---[API reference](https://developer.runescape.com/rs/core/persistentdb.html)
---@enum PersistentDBType
PersistentDBType = {
    BOOL = 0,
    INT = 1,
    FLOAT = 2,
    STRING = 3,
    STRUCTURED_DATA = 4,
}

---[API reference](https://developer.runescape.com/rs/core/plugin.html)
---@alias PluginPermissions integer
---@class PluginPermissionsConstants
---@field httpAccess PluginPermissions
---@field chatAccess PluginPermissions
---@field trackingAccess PluginPermissions
PluginPermissions = {}

---[API reference](https://developer.runescape.com/rs/core/plugin.html)
---@alias PluginResourceLoadResult integer
---@class PluginResourceLoadResultConstants
---@field success PluginResourceLoadResult
---@field errorFilesystem PluginResourceLoadResult
---@field errorDecode PluginResourceLoadResult
---@field errorExceedsLimits PluginResourceLoadResult
---@field errorConstruction PluginResourceLoadResult
PluginResourceLoadResult = {}

---[API reference](https://developer.runescape.com/rs/game/chat.html)
---@enum ChatType
ChatType = {
    GENERAL = 0,
    MOD = 1,
    PUBLIC = 2,
    PRIVATE_INCOMING = 3,
    ENGINE = 4,
    LOGIN_LOGOUT = 5,
    PRIVATE_OUTGOING = 6,
    MOD_PRIVATE_INCOMING = 7,
    FRIEND_CHAT = 9,
    FRIEND_CHAT_NOTIFICATION = 11,
    QUICKCHAT_PUBLIC = 17,
    QUICKCHAT_PRIVATE_INCOMING = 18,
    QUICKCHAT_PRIVATE_OUTGOING = 19,
    QUICKCHAT_FRIEND_CHAT = 20,
    GROUP_SAME_TEAM = 22,
    QUICKCHAT_GROUP_SAME_TEAM = 23,
    GROUP_ALL = 24,
    QUICKCHAT_GROUP_ALL = 25,
    SNAPSHOT_FEEDBACK = 26,
    OBJ_EXAMINE = 27,
    NPC_EXAMINE = 28,
    LOC_EXAMINE = 29,
    FRIEND_NOTIFICATION = 30,
    IGNORE_NOTIFICATION = 31,
    PLUGIN = 33,
    CLANCHANNEL_AFFINED_CHAT = 41,
    CLANCHANNEL_AFFINED_QUICKCHAT = 42,
    CLANCHANNEL_AFFINED_NOTIFICATION = 43,
    CLANCHANNEL_GUEST_CHAT = 44,
    CLANCHANNEL_GUEST_QUICKCHAT = 45,
    CLANCHANNEL_GUEST_NOTIFICATION = 46,
    CONSOLE_ERROR = 96,
    CONSOLE_BUFFER_REPLACE = 98,
    CONSOLE = 99,
    TRADE_REQUEST = 100,
    CHALLENGE = 101,
    ASSIST_REQUEST = 102,
    TRADE_NOTIFICATION = 103,
    ASSIST_NOTIFICATION = 104,
    CLAN_CHALLENGE = 107,
    ALLY_REQUEST = 108,
    SPAM = 109,
    DUNGEON_INVITE = 111,
    CONQUEST_REGULAR_CHALLENGE = 113,
    SYSTEM_BROADCAST = 115,
    NPC_CHAT = 116,
    CLAN_JOIN = 117,
    RATED_CLAN_WAR = 118,
    IGNORABLE_TRADE_NOTIFICATION = 119,
    ALL_PANES = 120,
    RAID_HIGH = 122,
    RAID_DND = 123,
    BROADCAST = 125,
    WORLD_EVENT = 126,
    MISC_BROADCAST = 127,
    GROUPCHAT_NOTIFICATION = 128,
    DUEL_ANY_REQUEST = 132,
    TEMPORARY_EVENT = 133,
    HATI_FENRIR = 134,
    LATEST_NEWSPOST = 135,
    MOTD = 136,
    BROADCAST_GLOBAL = 137,
    BROADCAST_WORLD = 138,
    BROADCAST_FRIENDS = 139,
    INTERFACE_OPEN = 140,
    TIMED_EVENT = 142,
    INTERFACE_OPEN_FILTERED = 143,
    GROUP_IRONMAN_NOTIFICATION = 144,
    GENERAL_LINKABLE = 145,
}

---[API reference](https://developer.runescape.com/rs/game/config/achievementtype.html)
---@alias AchievementProgressType integer
---@class AchievementProgressTypeConstants
---@field FromID fun(id: integer): string
AchievementProgressType = {
    READY = 0,
    LOCKED = -1,
    COMPLETE = -2,
    GRACE = -3,
    DEPRECATED = -4,
}


---[API reference](https://developer.runescape.com/rs/game/config/achievementtype.html)
---@enum AchievementDescriptionType
AchievementDescriptionType = {
    DEFAULT = 0,
    IRONMAN = 1,
    GROUP_IRONMAN_SIZE_2 = 2,
    GROUP_IRONMAN_SIZE_3 = 3,
    GROUP_IRONMAN_SIZE_4 = 4,
    GROUP_IRONMAN_SIZE_5 = 5,
}

---[API reference](https://developer.runescape.com/rs/game/config/achievementtype.html)
---@enum AchievementHiddenType
AchievementHiddenType = {
    NEVER = 0,
    IF_LOCKED = 1,
    UNTIL_COMPLETE = 2,
}

---[API reference](https://developer.runescape.com/rs/game/config/loctype.html)
---@enum LocShapeType
LocShapeType = {
    WALL_STRAIGHT = 0,
    WALL_DIAGONALCORNER = 1,
    WALL_L = 2,
    WALL_SQUARECORNER = 3,
    WALLDECOR_STRAIGHT_NOOFFSET = 4,
    WALLDECOR_STRAIGHT_OFFSET = 5,
    WALLDECOR_DIAGONAL_OFFSET = 6,
    WALLDECOR_DIAGONAL_NOOFFSET = 7,
    WALLDECOR_DIAGONAL_BOTH = 8,
    WALL_DIAGONAL = 9,
    CENTREPIECE_STRAIGHT = 10,
    CENTREPIECE_DIAGONAL = 11,
    ROOF_STRAIGHT = 12,
    ROOF_DIAGONAL_WITH_ROOFEDGE = 13,
    ROOF_DIAGONAL = 14,
    ROOF_L_CONCAVE = 15,
    ROOF_L_CONVEX = 16,
    ROOF_FLAT = 17,
    ROOFEDGE_STRAIGHT = 18,
    ROOFEDGE_DIAGONALCORNER = 19,
    ROOFEDGE_L = 20,
    ROOFEDGE_SQUARECORNER = 21,
    GROUNDDECOR = 22,
    WALL_L_ALT = 23,
    WALLDECOR_DIAGONAL_BOTH_ALT = 24,
}

---[API reference](https://developer.runescape.com/rs/game/config/mapelementtype.html)
---@enum MapElementHorizontalAlign
MapElementHorizontalAlign = {
    LEFT = 0,
    CENTRE = 1,
    RIGHT = 2,
}

---[API reference](https://developer.runescape.com/rs/game/config/mapelementtype.html)
---@enum MapElementVerticalAlign
MapElementVerticalAlign = {
    TOP = 0,
    CENTRE = 1,
    BOTTOM = 2,
}

---[API reference](https://developer.runescape.com/rs/game/config/mapelementtype.html)
---@enum MapElementTextSize
MapElementTextSize = {
    SMALL = 0,
    MEDIUM = 1,
    LARGE = 2,
}

---[API reference](https://developer.runescape.com/rs/game/config/objtype.html)
---@enum ObjStackType
ObjStackType = {
    SOMETIMES = 0,
    ALWAYS = 1,
    NEVER = 2,
}

---[API reference](https://developer.runescape.com/rs/game/config/questtype.html)
---@enum QuestKind
QuestType = {
    NORMAL = 0,
    SEASONAL = 1,
    TUTORIAL = 2,
}

---[API reference](https://developer.runescape.com/rs/game/config/questtype.html)
---@enum QuestDifficulty
QuestDifficulty = {
    NOVICE = 0,
    INTERMEDIATE = 1,
    EXPERIENCED = 2,
    MASTER = 3,
    GRANDMASTER = 4,
    MULTIDIFFICULTY = 5,
}

---[API reference](https://developer.runescape.com/rs/game/config/seqtype.html)
---@enum PreAnimMove
PreAnimMove = {
    DELAY_MOVE = 0,
    DELAY_ANIMATION = 1,
    MOVE_MERGE = 2,
    ABORT_ANIMATION = 3,
    DEFAULT = 4,
}

---[API reference](https://developer.runescape.com/rs/game/config/seqtype.html)
---@enum PostAnimMove
PostAnimMove = {
    DELAY_MOVE = 0,
    ABORT_ANIMATION = 1,
    MOVE_MERGE = 2,
    DEFAULT = 3,
}

---[API reference](https://developer.runescape.com/rs/game/config/seqtype.html)
---@enum AnimationDuplicateBehaviour
AnimationDuplicateBehaviour = {
    CONTINUE = 0,
    RESET = 1,
    LOOP_RESET = 2,
}

---[API reference](https://developer.runescape.com/rs/game/config/vartype.html)
---@enum ValueType
ValueType = {
    UNSUPPORTED = -1,
    ACHIEVEMENT = 131,
    AREA = 16,
    BASEANIMSET = 44,
    BOOLEAN = 1,
    CATEGORY = 41,
    CHAR = 42,
    CHATCAT = 29,
    CHATPHRASE = 24,
    COMPONENT = 9,
    COORDGRID = 22,
    CURSOR = 5,
    CUTSCENE2D = 138,
    DBTABLE = 129,
    DBROW = 74,
    ENUM = 26,
    FONT = 25,
    HITMARK = 62,
    IDKIT = 10,
    INTEGER = 0,
    INV = 39,
    LOC = 30,
    LONG = 110,
    MAPELEMENT = 59,
    MATERIAL = 102,
    MODEL = 31,
    NPC = 32,
    NPC_UID = 38,
    OBJ = 33,
    OVERLAYINTERFACE = 99,
    PLAYER_UID = 34,
    QUEST = 3,
    SEQ = 6,
    SPOTANIM = 37,
    SKILL = 17,
    SPRITE = 23,
    STRING = 36,
    STRUCT = 73,
    SYNTH = 14,
    VAR_INT = 209,
    VORBIS = 57,
}

---[API reference](https://developer.runescape.com/rs/game/entity/locentity.html)
---@enum RotationType
RotationType = {
    ZERO = 0,
    NINETY = 1,
    ONEEIGHTY = 2,
    TWOSEVENTY = 3,
}

---[API reference](https://developer.runescape.com/rs/game/grandexchange.html)
---@enum GrandExchangeOfferType
GrandExchangeOfferType = {
    BUY = 0,
    SELL = 1,
}

---[API reference](https://developer.runescape.com/rs/game/grandexchange.html)
---@enum GrandExchangeOfferStage
GrandExchangeOfferStage = {
    EMPTY = 0,
    ADDING = 1,
    ADDED = 2,
    VERIFYING = 3,
    ABORTING = 4,
    FINISHED = 5,
}

---[API reference](https://developer.runescape.com/rs/game/list/shapelist.html)
---@enum ShapeEntityAlignType
ShapeEntityAlignType = {
    NONE = 0,
    OBJECT = 1,
    MODEL = 2,
}

---[API reference](https://developer.runescape.com/rs/game/minimenu.html)
---@enum MiniMenuEntryType
MiniMenuEntryType = {
    NONE = 0,
    INTERFACE = 1,
    OBJ = 2,
    LOC = 3,
    NPC = 4,
    OTHER = 5,
    MINIMENU = 6,
    PLAYER = 7,
    SELF = 8,
    MAP = 9,
    PLUGIN = 10,
}

---[API reference](https://developer.runescape.com/rs/game/minimenu.html)
---@enum MiniMenuActionVerbType
MiniMenuActionVerbType = {
    ATTACK = 0,
    EXAMINE = 1,
    OP = 2,
    UNSPECIFIED = 3,
}

---[API reference](https://developer.runescape.com/rs/game/minimenu.html)
---@enum MiniMenuActionType
MiniMenuActionType = {
    TGT_LOC = 2,
    OP_LOC1 = 3,
    OP_LOC2 = 4,
    OP_LOC3 = 5,
    OP_LOC4 = 6,
    TGT_NPC = 8,
    OP_NPC1 = 9,
    OP_NPC2 = 10,
    OP_NPC3 = 11,
    OP_NPC4 = 12,
    OP_NPC5 = 13,
    TGT_PLAYER = 15,
    TGT_SELF = 16,
    TGT_OBJ = 17,
    OP_OBJ1 = 18,
    OP_OBJ2 = 19,
    OP_OBJ3 = 20,
    OP_OBJ4 = 21,
    OP_OBJ5 = 22,
    WALK = 23,
    TGT_BUTTON = 25,
    PAUSE_BUTTON = 30,
    OP_PLAYER1 = 44,
    OP_PLAYER2 = 45,
    OP_PLAYER3 = 46,
    OP_PLAYER4 = 47,
    OP_PLAYER5 = 48,
    OP_PLAYER6 = 49,
    OP_PLAYER7 = 50,
    OP_PLAYER8 = 51,
    OP_PLAYER9 = 52,
    OP_PLAYER10 = 53,
    IF_BUTTONX1 = 57,
    IF_BUTTONT = 58,
    TGT_GROUND = 59,
    FACE_SQUARE = 60,
    OP_LOC5 = 1001,
    OP_LOC6 = 1002,
    OP_NPC6 = 1003,
    OP_OBJ6 = 1004,
    WIKI = 1005,
    CANCEL = 1006,
    IF_BUTTONX2 = 1007,
    OP_MAPELEMENT1 = 1008,
    OP_MAPELEMENT2 = 1009,
    OP_MAPELEMENT3 = 1010,
    OP_MAPELEMENT4 = 1011,
    OP_MAPELEMENT5 = 1012,
    OP_NPC1_LOWPRIORITY = 2009,
    OP_NPC2_LOWPRIORITY = 2010,
    OP_NPC3_LOWPRIORITY = 2011,
    OP_NPC4_LOWPRIORITY = 2012,
    OP_NPC5_LOWPRIORITY = 2013,
    OP_PLAYER1_LOWPRIORITY = 2044,
    OP_PLAYER2_LOWPRIORITY = 2045,
    OP_PLAYER3_LOWPRIORITY = 2046,
    OP_PLAYER4_LOWPRIORITY = 2047,
    OP_PLAYER5_LOWPRIORITY = 2048,
    OP_PLAYER6_LOWPRIORITY = 2049,
    OP_PLAYER7_LOWPRIORITY = 2050,
    OP_PLAYER8_LOWPRIORITY = 2051,
    OP_PLAYER9_LOWPRIORITY = 2052,
    OP_PLAYER10_LOWPRIORITY = 2053,
    OP_NPC6_LOWPRIORITY = 3003,
}

---[API reference](https://developer.runescape.com/rs/game/player.html)
---@alias SkillType integer
---@class SkillTypeConstants
---@field FromID fun(id: integer): string
SkillType = {
    ATTACK = 0,
    DEFENCE = 1,
    STRENGTH = 2,
    HITPOINTS = 3,
    RANGED = 4,
    PRAYER = 5,
    MAGIC = 6,
    COOKING = 7,
    WOODCUTTING = 8,
    FLETCHING = 9,
    FISHING = 10,
    FIREMAKING = 11,
    CRAFTING = 12,
    SMITHING = 13,
    MINING = 14,
    HERBLORE = 15,
    AGILITY = 16,
    THIEVING = 17,
    SLAYER = 18,
    FARMING = 19,
    RUNECRAFTING = 20,
    HUNTER = 21,
    CONSTRUCTION = 22,
    SUMMONING = 23,
    DUNGEONEERING = 24,
    DIVINATION = 25,
    INVENTION = 26,
    ARCHAEOLOGY = 27,
    NECROMANCY = 28,
}


---[API reference](https://developer.runescape.com/rs/game/world.html)
---@enum HeightOffsetType
HeightOffsetType = {
    NONE = 0,
    GROUND_DECOR = 1,
    LOCATION = 2,
}

---[API reference](https://developer.runescape.com/rs/math/aabb.html)
---@enum BoxCornerType
BoxCornerType = {
    LEFT_TOP_NEAR = 0,
    RIGHT_TOP_NEAR = 1,
    LEFT_BOTTOM_NEAR = 2,
    RIGHT_BOTTOM_NEAR = 3,
    LEFT_TOP_FAR = 4,
    RIGHT_TOP_FAR = 5,
    LEFT_BOTTOM_FAR = 6,
    RIGHT_BOTTOM_FAR = 7,
}

---[API reference](https://developer.runescape.com/rs/ui/common_types.html)
---@alias ui.ComponentType integer
---@class ui.ComponentTypeConstants
---@field LINE ui.ComponentType
---@field RECTANGLE ui.ComponentType
---@field LABEL ui.ComponentType
---@field SPRITE ui.ComponentType
---@field MODEL ui.ComponentType
---@field MODEL_GROUP ui.ComponentType
---@field RADIAL_PROGRESS_OVERLAY ui.ComponentType
---@field CUTSCENE_LAYER ui.ComponentType
---@field CANVAS ui.ComponentType
---@field BUTTON ui.ComponentType
---@field CHECK ui.ComponentType
---@field LIST ui.ComponentType
---@field INPUTFIELD ui.ComponentType
---@field SLIDER ui.ComponentType
---@field COMBO ui.ComponentType
---@field PAGED_LAYER_HEADER ui.ComponentType
---@field CAROUSEL ui.ComponentType
---@field PAGED_CAROUSEL ui.ComponentType
---@field RADIO_GROUP ui.ComponentType
---@field LAYER ui.ComponentType
---@field PANEL ui.ComponentType
---@field GRID ui.ComponentType
---@field PAGED_LAYER ui.ComponentType
---@field GROUP_BOX ui.ComponentType
ui.ComponentType = {}

---[API reference](https://developer.runescape.com/rs/ui/common_types.html)
---@alias ui.AlignMode integer
---@class ui.AlignModeConstants
---@field TOPLEFT ui.AlignMode
---@field CENTRE ui.AlignMode
---@field BOTTOMRIGHT ui.AlignMode
---@field JUSTIFY ui.AlignMode
ui.AlignMode = {}

---[API reference](https://developer.runescape.com/rs/ui/common_types.html)
---@alias ui.AspectRatioMode integer
---@class ui.AspectRatioModeConstants
---@field NO_SCALING ui.AspectRatioMode
---@field SCALE_WIDTH ui.AspectRatioMode
---@field SCALE_HEIGHT ui.AspectRatioMode
ui.AspectRatioMode = {}

---[API reference](https://developer.runescape.com/rs/ui/component.html)
---@alias ui.SelectionChangeEvent integer
---@class ui.SelectionChangeEventConstants
---@field DESELECTED ui.SelectionChangeEvent
---@field SELECTED ui.SelectionChangeEvent
---@field ERROR_MAX_SELECTED ui.SelectionChangeEvent
---@field ERROR_NOT_SELECTABLE ui.SelectionChangeEvent
ui.SelectionChangeEvent = {}

---[API reference](https://developer.runescape.com/rs/ui/component.html)
---@alias ui.Hook integer
---@class ui.HookConstants
---@field ONBUTTONPRESSED ui.Hook
---@field ONCONTENTCHANGED ui.Hook
---@field ONSELECTIONCHANGED ui.Hook
---@field ONCUTSCENEFINISHED ui.Hook
---@field ONCLICK ui.Hook
---@field ONCLICKREPEAT ui.Hook
---@field ONRELEASE ui.Hook
---@field ONHOLD ui.Hook
---@field ONMOUSEOVER ui.Hook
---@field ONMOUSEREPEAT ui.Hook
---@field ONMOUSELEAVE ui.Hook
---@field ONDRAG ui.Hook
---@field ONDRAGCOMPLETE ui.Hook
---@field ONSCROLLWHEEL ui.Hook
---@field ONKEY ui.Hook
---@field ONSWIPEVERTICAL ui.Hook
---@field ONSWIPEHORIZONTAL ui.Hook
---@field ONSWIPECOMPLETE ui.Hook
---@field ONPINCHHORIZONTAL ui.Hook
---@field ONPINCHVERTICAL ui.Hook
---@field ONPINCHCOMPLETE ui.Hook
---@field ONGAMEPADBUTTON ui.Hook
---@field ONGAMEPADBUTTONHELD ui.Hook
---@field ONGAMEPADAXIS ui.Hook
---@field ONGAMEPADTRIGGER ui.Hook
---@field ONOP ui.Hook
---@field ONOPT ui.Hook
---@field ONTARGETENTER ui.Hook
---@field ONTARGETLEAVE ui.Hook
---@field ONVARPTRANSMIT ui.Hook
---@field ONINVTRANSMIT ui.Hook
---@field ONSTATTRANSMIT ui.Hook
---@field ONVARCTRANSMIT ui.Hook
---@field ONVARCSTRTRANSMIT ui.Hook
---@field ONVARCLANTRANSMIT ui.Hook
---@field ONCHATTRANSMIT ui.Hook
---@field ONFRIENDTRANSMIT ui.Hook
---@field ONCLANTRANSMIT ui.Hook
---@field ONCLANSETTINGSTRANSMIT ui.Hook
---@field ONCLANCHANNELTRANSMIT ui.Hook
---@field ONRELATIONSHIPSETTRANSMIT ui.Hook
---@field ONMISCTRANSMIT ui.Hook
---@field ONSTOCKTRANSMIT ui.Hook
---@field ONPLAYERGROUPTRANSMIT ui.Hook
---@field ONPLAYERGROUPVARPTRANSMIT ui.Hook
---@field ONCAMERAUPDATETRANSMIT ui.Hook
---@field ONTIMER ui.Hook
---@field ONDIALOGABORT ui.Hook
---@field ONSUBCHANGE ui.Hook
---@field ONCAMFINISHED ui.Hook
---@field ONRESIZE ui.Hook
ui.Hook = {}

---[API reference](https://developer.runescape.com/rs/ui/component_configs.html)
---@alias ui.DragRenderBehaviour integer
---@class ui.DragRenderBehaviourConstants
---@field TRANSPARENT_OVERLAY ui.DragRenderBehaviour
---@field OPAQUE ui.DragRenderBehaviour
---@field OPAQUE_OVERLAY ui.DragRenderBehaviour
---@field INVISIBLE ui.DragRenderBehaviour
ui.DragRenderBehaviour = {}

---[API reference](https://developer.runescape.com/rs/ui/component_configs.html)
---@alias ui.PlayerOpType integer
---@class ui.PlayerOpTypeConstants
---@field NONE ui.PlayerOpType
---@field FRIEND ui.PlayerOpType
---@field GROUP_MEMBER ui.PlayerOpType
---@field GROUP_BANNED ui.PlayerOpType
---@field CLAN_MEMBER ui.PlayerOpType
---@field CLAN_GUEST ui.PlayerOpType
---@field FRIEND_CHAT ui.PlayerOpType
ui.PlayerOpType = {}

---[API reference](https://developer.runescape.com/rs/ui/component_configs.html)
---@alias ui.PinchAxisBit integer
---@class ui.PinchAxisBitConstants
---@field HORIZONTAL ui.PinchAxisBit
---@field VERTICAL ui.PinchAxisBit
ui.PinchAxisBit = {}

---[API reference](https://developer.runescape.com/rs/ui/component_configs.html)
---@alias ui.SwipeDirectionBit integer
---@class ui.SwipeDirectionBitConstants
---@field LEFT ui.SwipeDirectionBit
---@field RIGHT ui.SwipeDirectionBit
---@field UP ui.SwipeDirectionBit
---@field DOWN ui.SwipeDirectionBit
ui.SwipeDirectionBit = {}

---[API reference](https://developer.runescape.com/rs/ui/decorative_components/model.html)
---@alias ui.ModelType integer
---@class ui.ModelTypeConstants
---@field NONE ui.ModelType
---@field MODEL ui.ModelType
---@field NPC_HEAD ui.ModelType
---@field PLAYER_HEAD ui.ModelType
---@field OBJECT ui.ModelType
---@field PLAYER_MODEL ui.ModelType
---@field NPC_MODEL ui.ModelType
---@field PLAYER_HEAD_NOWORN ui.ModelType
---@field INV_MANWEAR_MODEL ui.ModelType
---@field INV_WOMANWEAR_MODEL ui.ModelType
ui.ModelType = {}

---[API reference](https://developer.runescape.com/rs/ui/decorative_components/modelgroup.html)
---@alias ui.ModelCameraTransition integer
---@class ui.ModelCameraTransitionConstants
---@field NONE ui.ModelCameraTransition
---@field FADE ui.ModelCameraTransition
---@field CROSSFADE ui.ModelCameraTransition
ui.ModelCameraTransition = {}

---[API reference](https://developer.runescape.com/rs/ui/decorative_components/radial_progress_overlay.html)
---@alias ui.RadialProgressOverlayFlag integer
---@class ui.RadialProgressOverlayFlagConstants
---@field AUTOMATIC ui.RadialProgressOverlayFlag
---@field REVERSE ui.RadialProgressOverlayFlag
---@field FLIP_HORIZONTAL ui.RadialProgressOverlayFlag
---@field FLIP_VERTICAL ui.RadialProgressOverlayFlag
ui.RadialProgressOverlayFlag = {}

---[API reference](https://developer.runescape.com/rs/ui/decorative_components/sprite.html)
---@alias ui.ObjectQuantityDisplayMode integer
---@class ui.ObjectQuantityDisplayModeConstants
---@field NEVER ui.ObjectQuantityDisplayMode
---@field ALWAYS ui.ObjectQuantityDisplayMode
---@field MULTIPLE ui.ObjectQuantityDisplayMode
ui.ObjectQuantityDisplayMode = {}

---[API reference](https://developer.runescape.com/rs/ui/interactive_components/button.html)
---@alias ui.TriggerMode integer
---@class ui.TriggerModeConstants
---@field ONPRESS_FINISH ui.TriggerMode
---@field ONPRESS ui.TriggerMode
---@field ONRELEASE ui.TriggerMode
---@field REPEAT ui.TriggerMode
ui.TriggerMode = {}

---[API reference](https://developer.runescape.com/rs/ui/interactive_components/check.html)
---@alias ui.CheckAlignMode integer
---@class ui.CheckAlignModeConstants
---@field INLINE ui.CheckAlignMode
---@field INLINE_INVERTED ui.CheckAlignMode
---@field LEFT ui.CheckAlignMode
---@field RIGHT ui.CheckAlignMode
ui.CheckAlignMode = {}

---[API reference](https://developer.runescape.com/rs/ui/interactive_components/input_field.html)
---@alias ui.InputFieldKeyHandlingMode integer
---@class ui.InputFieldKeyHandlingModeConstants
---@field DEFAULT ui.InputFieldKeyHandlingMode
---@field CHAT ui.InputFieldKeyHandlingMode
ui.InputFieldKeyHandlingMode = {}

---[API reference](https://developer.runescape.com/rs/ui/interactive_components/input_field.html)
---@alias ui.InputFieldFilterMode integer
---@class ui.InputFieldFilterModeConstants
---@field NONE ui.InputFieldFilterMode
---@field ALPHANUMERIC ui.InputFieldFilterMode
---@field NUMERIC ui.InputFieldFilterMode
---@field QUANTITY ui.InputFieldFilterMode
---@field NUMBERS_AS_TEXT ui.InputFieldFilterMode
ui.InputFieldFilterMode = {}

---[API reference](https://developer.runescape.com/rs/ui/interactive_components/input_field.html)
---@alias ui.InputFieldActionResult integer
---@class ui.InputFieldActionResultConstants
---@field NONE ui.InputFieldActionResult
---@field ERROR ui.InputFieldActionResult
---@field CONTENT_CHANGE ui.InputFieldActionResult
---@field SUBMIT ui.InputFieldActionResult
---@field SUBMIT_ON_ESCAPE ui.InputFieldActionResult
---@field SUBMIT_ON_FOCUS_LOSS ui.InputFieldActionResult
ui.InputFieldActionResult = {}

---[API reference](https://developer.runescape.com/rs/ui/interactive_components/input_field.html)
---@alias ui.TextContentVisibilityMode integer
---@class ui.TextContentVisibilityModeConstants
---@field VISIBLE ui.TextContentVisibilityMode
---@field SHOW_LAST ui.TextContentVisibilityMode
---@field HIDDEN ui.TextContentVisibilityMode
ui.TextContentVisibilityMode = {}

---[API reference](https://developer.runescape.com/rs/ui/layout_components/cutscene_layer.html)
---@alias ui.CutscenePlaybackEndReason integer
---@class ui.CutscenePlaybackEndReasonConstants
---@field FINISHED ui.CutscenePlaybackEndReason
---@field CANCELLED ui.CutscenePlaybackEndReason
---@field INTERRUPTED ui.CutscenePlaybackEndReason
---@field INTERFACE_CLOSED ui.CutscenePlaybackEndReason
ui.CutscenePlaybackEndReason = {}

---[API reference](https://developer.runescape.com/rs/ui/layout_components/group_box.html)
---@alias ui.GroupBoxHeaderAlignMode integer
---@class ui.GroupBoxHeaderAlignModeConstants
---@field LEFT ui.GroupBoxHeaderAlignMode
---@field CENTRE ui.GroupBoxHeaderAlignMode
---@field RIGHT ui.GroupBoxHeaderAlignMode
ui.GroupBoxHeaderAlignMode = {}

---[API reference](https://developer.runescape.com/rs/ui/layout_components/paged_carousel.html)
---@alias ui.CarouselButtonDisplayMode integer
---@class ui.CarouselButtonDisplayModeConstants
---@field SIDES ui.CarouselButtonDisplayMode
ui.CarouselButtonDisplayMode = {}
