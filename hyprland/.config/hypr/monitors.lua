---@module 'hl'
-- Setup monitors
hl.monitor({
  output   = "eDP-1",
  mode     = "1920x1080",
  position = "0x0",
  scale    = 1,
})

hl.monitor({
  output   = "desc:LG Electronics LG ULTRAWIDE 0x00005C4E",
  mode     = "3840x1600",
  position = "-3840x0",
  scale    = 1,
})

hl.monitor({
  output   = "desc:Philips Consumer Electronics Company Philips FTV",
  mode     = "1920x1080@60.00Hz",
  position = "-3840x0",
  scale    = 1,
  reserved_area = {
    top = 40,
    bottom = 40,
    left = 50,
    right = 50,
  },
})
