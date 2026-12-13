-- The widgets' words, in the language of the game. An addon that wants others sets them after loading:
--   DG.L.APPLY = L["Apply"]
-- A newer copy of the library keeps what is there, and adds the words it did not have.
-- They are here and not on CurseForge's translation page, as its packager fills in no translations in a
-- library that an addon embeds.

local lib = LibStub("LibDataGrid-1.0") --[[@as LibDataGrid]]
if not lib.pending then return end

---@type table<string, string>
local L = lib.L or {}
lib.L = L

local ENGLISH = {
    APPLY = "Apply",
    CANCEL = "Cancel",
    BUILDER = "Builder",
    BUILDER_TITLE = "Filter builder",
    AND = "AND",
    OR = "OR",
    NOT = "NOT",
    RANGE_AND = "and",
    ADD_CONDITION = "+ condition",
    ADD_GROUP = "+ group",
    REMOVE = "x",
}

-- The buttons and titles in the other languages. AND, OR and NOT stay as they are: they are what a player
-- types in the filter box. The builder is the window where a filter is put together with the mouse; its
-- buttons add a condition (Level is 10) or a group of conditions.
---@type table<string, table<string, string>>
local TRANSLATIONS = {
    deDE = {
        APPLY = "Anwenden",
        CANCEL = "Abbrechen",
        BUILDER = "Editor",
        BUILDER_TITLE = "Filter-Editor",
        ADD_CONDITION = "+ Bedingung",
        ADD_GROUP = "+ Gruppe",
    },
    esES = {
        APPLY = "Aplicar",
        CANCEL = "Cancelar",
        BUILDER = "Editor",
        BUILDER_TITLE = "Editor de filtros",
        ADD_CONDITION = "+ condición",
        ADD_GROUP = "+ grupo",
    },
    frFR = {
        APPLY = "Appliquer",
        CANCEL = "Annuler",
        BUILDER = "Éditeur",
        BUILDER_TITLE = "Éditeur de filtre",
        ADD_CONDITION = "+ critère",
        ADD_GROUP = "+ groupe",
    },
    itIT = {
        APPLY = "Applica",
        CANCEL = "Annulla",
        BUILDER = "Editor",
        BUILDER_TITLE = "Editor dei filtri",
        ADD_CONDITION = "+ condizione",
        ADD_GROUP = "+ gruppo",
    },
    koKR = {
        APPLY = "적용",
        CANCEL = "취소",
        BUILDER = "편집기",
        BUILDER_TITLE = "필터 편집기",
        ADD_CONDITION = "+ 조건",
        ADD_GROUP = "+ 그룹",
    },
    ptBR = {
        APPLY = "Aplicar",
        CANCEL = "Cancelar",
        BUILDER = "Editor",
        BUILDER_TITLE = "Editor de filtros",
        ADD_CONDITION = "+ condição",
        ADD_GROUP = "+ grupo",
    },
    ruRU = {
        APPLY = "Применить",
        CANCEL = "Отмена",
        BUILDER = "Редактор",
        BUILDER_TITLE = "Редактор фильтра",
        ADD_CONDITION = "+ условие",
        ADD_GROUP = "+ группа",
    },
    zhCN = {
        APPLY = "应用",
        CANCEL = "取消",
        BUILDER = "编辑器",
        BUILDER_TITLE = "过滤器编辑器",
        ADD_CONDITION = "+ 条件",
        ADD_GROUP = "+ 组",
    },
    zhTW = {
        APPLY = "套用",
        CANCEL = "取消",
        BUILDER = "編輯器",
        BUILDER_TITLE = "篩選編輯器",
        ADD_CONDITION = "+ 條件",
        ADD_GROUP = "+ 群組",
    },
}
TRANSLATIONS.esMX = TRANSLATIONS.esES

local words = TRANSLATIONS[GetLocale()] or ENGLISH
for key, text in pairs(ENGLISH) do
    L[key] = L[key] or words[key] or text
end
