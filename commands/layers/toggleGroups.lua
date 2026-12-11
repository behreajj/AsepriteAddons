dofile("../../support/aseutilities.lua")

local site <const> = app.site
local activeSprite <const> = site.sprite
if not activeSprite then return end

-- Preserve range if frames are selected. However, the
-- range could be from another sprite.
---@type integer[]
local rangeFrIdcs <const> = {}
local range <const> = app.range
local isFramesType <const> = range.type == RangeType.FRAMES
local sameSprite <const> = activeSprite == range.sprite
local isValid <const> = isFramesType and sameSprite
if isValid then
    local rangeFrObjs <const> = range.frames
    local lenRangeFrObjs <const> = #rangeFrObjs
    local i = 0
    while i < lenRangeFrObjs do
        i = i + 1
        rangeFrIdcs[i] = rangeFrObjs[i].frameNumber
    end
end

local groups <const> = AseUtilities.getGroups(activeSprite, true, true)
local lenGroups <const> = #groups

local i = 0
while i < lenGroups do
    i = i + 1
    local group <const> = groups[i]
    group.isExpanded = not group.isExpanded
end

app.layer = app.layer

if isValid then
    app.range.frames = rangeFrIdcs
end