dofile("../../support/aseutilities.lua")

local site <const> = app.site
local activeSprite <const> = site.sprite
if not activeSprite then return end

local activeFrame <const> = site.frame
if not activeFrame then return end

local selection <const>,
selIsValid <const> = AseUtilities.getSelection(activeSprite)

-- Do not assign a palette to clipboard content. A less than one width
-- error will result  for sprites in indexed color mode.
if selIsValid then
    local image <const>, _ <const>, _ <const> = AseUtilities.selToImage(
        selection, activeSprite, activeFrame)

    if image:isEmpty() then
        app.tip { text = "Selected region contains an empty image." }
        return
    else
        app.clipboard.clear()
        app.clipboard.content = {
            image = image,
            selection = selection,
        }
    end
else
    local activeLayer <const> = site.layer
    if not activeLayer then return end

    local spriteSpec <const> = activeSprite.spec
    local colorMode <const> = spriteSpec.colorMode
    local colorSpace <const> = spriteSpec.colorSpace
    local alphaIndex <const> = spriteSpec.transparentColor

    local imgIsValid <const>, image <const>,
    xtl <const>, ytl <const> = AseUtilities.flatToImage(
        activeLayer, activeFrame,
        colorMode, colorSpace, alphaIndex,
        true, false, true, true)

    if imgIsValid then
        -- A selection is necessary to offset the image's position on paste.
        -- Otherwise, the image will appear in the top left corner.
        local selFromImg <const> = AseUtilities.selectImage(
            image, xtl, ytl, nil, activeSprite.bounds)
        app.clipboard.clear()
        app.clipboard.content = {
            image = image,
            selection = selFromImg,
        }
        -- activeSprite.selection:deselect()
    else
        app.tip { text = "An image could not be made from the active layer." }
        return
    end
end