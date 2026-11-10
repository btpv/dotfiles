require("mx-master")
---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout = "us",
        numlock_by_default = true,
        kb_variant = "",
        kb_model = "",
        kb_options = "caps:hyper",
        kb_rules = "",

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.
        touchpad = {
            natural_scroll = true,
            disable_while_typing = true
        }
    }
})
hl.config({
    misc = {
        vrr = 1,
    }
})

caps = "MOD3"
hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = "auto"
})
hl.monitor({
    output = "eDP-2",
    mode = "2560x1600@165.00Hz",
    position = "auto",
    scale = "1.25",
    vrr = 1
})
hl.monitor({
    output = "desc: Hewlett Packard HP E242 CNC5410RC6",
    mode = "1920x1200@60.00Hz",
    position = "-1920x0",
    scale = "1",
})
hl.monitor({
    output = "desc: DENON Ltd. DENON-AVAMP CNC5410RC5",
    mode = "1920x1200@60.00Hz",
    position = "-3840x0",
    scale = "1",
})
