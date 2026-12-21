--[[
    Informant.wtf - Mobile-friendly example
    Original UI library credits belong to their respective authors.

    NOTE:
    This is a responsive layout adaptation. Actual touch support depends
    on the external UI library and must be tested in your environment.
]]

local UserInputService = game:GetService("UserInputService")
local camera = workspace.CurrentCamera

local function getResponsiveWindowSize()
    camera = workspace.CurrentCamera or camera
    local viewport = camera and camera.ViewportSize

    if not viewport then
        return UDim2.fromOffset(320, 480)
    end

    local isTouchDevice = UserInputService.TouchEnabled
    local widthScale = isTouchDevice and 0.90 or 0.85
    local heightScale = isTouchDevice and 0.78 or 0.85
    local maxWidth = isTouchDevice and 460 or 525
    local maxHeight = isTouchDevice and 620 or 650

    local width = math.min(math.floor(viewport.X * widthScale), maxWidth)
    local height = math.min(math.floor(viewport.Y * heightScale), maxHeight)

    width = math.max(260, math.min(width, viewport.X))
    height = math.max(300, math.min(height, viewport.Y))

    return UDim2.fromOffset(width, height)
end

-- Load the external UI library safely.
local loaded, libraryOrError = pcall(function()
    local source = game:HttpGet(
        "https://raw.githubusercontent.com/drillygzzly/Other/main/1"
    )
    local loader = loadstring(source)

    assert(type(loader) == "function", "UI library did not return a loader")
    return loader()
end)

if not loaded then
    warn("[Informant Mobile] Failed to load UI library: " .. tostring(libraryOrError))
    return
end

local library = libraryOrError

local initialized, initError = pcall(function()
    library:init()
end)

if not initialized then
    warn("[Informant Mobile] Library initialization failed: " .. tostring(initError))
    return
end

local created, windowOrError = pcall(function()
    return library.NewWindow({
        title = "Informant.wtf",
        size = getResponsiveWindowSize(),
    })
end)

if not created or not windowOrError then
    warn("[Informant Mobile] Could not create window: " .. tostring(windowOrError))
    return
end

local Window = windowOrError

-- Use one main section instead of side-by-side sections to fit narrow screens.
local Main = Window:AddTab("Main")
local Section = Main:AddSection("Main", 1)

Section:AddToggle({
    enabled = true,
    text = "Toggle",
    flag = "Mobile_Toggle",
    tooltip = "Example toggle",
    risky = false,
    callback = function(value)
        print("Toggle:", value)
    end,
})

Section:AddButton({
    enabled = true,
    text = "Test Button",
    flag = "Mobile_Test_Button",
    tooltip = "Tap to test the button",
    risky = false,
    confirm = false,
    callback = function()
        print("Button pressed")
    end,
})

Section:AddSlider({
    text = "Slider",
    flag = "Mobile_Slider",
    suffix = "",
    value = 0.5,
    min = 0.1,
    max = 0.999,
    increment = 0.01,
    tooltip = "Example slider",
    risky = false,
    callback = function(value)
        print("Slider value:", value)
    end,
})

Section:AddBind({
    text = "Keyboard Bind (Q)",
    flag = "Mobile_Keybind",
    nomouse = true,
    noindicator = true,
    tooltip = "Keyboard input required",
    mode = "toggle",
    bind = Enum.KeyCode.Q,
    risky = false,
    keycallback = function(value)
        print("Keybind changed:", value)
    end,
})

Section:AddList({
    enabled = true,
    text = "List",
    flag = "Mobile_List",
    multi = false,
    tooltip = "Choose an option",
    risky = false,
    dragging = false,
    focused = false,
    value = "1",
    values = {"1", "2", "3"},
    callback = function(value)
        print("Selected:", value)
    end,
})

Section:AddBox({
    enabled = true,
    focused = false,
    text = "Text Box",
    input = "Type here",
    flag = "Mobile_TextBox",
    risky = false,
    callback = function(value)
        print("Text entered:", value)
    end,
})

Section:AddText({
    enabled = true,
    text = "Mobile UI test",
    flag = "Mobile_Info_Text",
    risky = false,
})

Section:AddColor({
    enabled = true,
    text = "Color Picker",
    flag = "Mobile_Color",
    tooltip = "Choose a color",
    color = Color3.fromRGB(255, 255, 255),
    trans = 0,
    open = false,
    callback = function()
        print("Color changed")
    end,
})

pcall(function()
    library:SendNotification(
        "Informant.wtf",
        4,
        Color3.fromRGB(255, 0, 0)
    )
end)
