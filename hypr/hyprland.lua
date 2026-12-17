--# Windows & Borders #--

hl.config({

	--# General #--

	general = {
		border_size = 2,
		gaps_in = 4,
		gaps_out = 8,
		float_gaps = 2,
		gaps_workspaces = 0, -- ???
		allow_tearing = false,
		extend_border_grab_area = 15,
		hover_icon_on_border = true,
		layout = "dwindle",
		modal_parent_blocking = true,
		no_focus_fallback = true,
		resize_corner = 0, -- ???
		resize_on_border = true,

		snap = {
			enabled = true,
			border_overlap = false, -- ???
			respect_gaps = true,
			monitor_gap = 15,
			window_gap = 15,
		},

		--# Looks #--

		col = {
			active_border = "#FFFFFF",
			inactive_border = "#000000",
			nogroup_border = "#A8A8A8",
			nogroup_border_active = "#545454",
		},
	},

	decoration = {
		active_opacity = 0.97,
		border_part_of_window = false,
		dim_around = 0.5,
		dim_inactive = false,
		dim_modal = false,
		dim_special = 0.2,
		dim_strength = 0.5,
		fullscreen_opacity = 0.97,
		inactive_opacity = 0.97,
		rounding = 5,
		rounding_power = 4.0,
		-- screen_shader = --

		blur = {
			enabled = true,
			brightness = 0.75,
			contrast = 2,
			ignore_opacity = true,
			input_methods = false, -- ???
			input_methods_ignorealpha = 0.2, -- ???
			new_optimizations = true,
			noise = 0.0,
			passes = 3, -- ???
			popups = true,
			popups_ignorealpha = 0.2, -- ???
			proportional = false, -- ???
			size = 10, -- ???
			special = false, -- ???
			-- variant = "acrylic", -- To be played with
			vibrancy = 0.2,
			vibrancy_darkness = 0.0,
			xray = true,

			acrylic = { -- To be played with
				aberration = 0.025,
				bulb = 24.0,
				clarity = 0.8,
				refraction = 48.0,
				tint = "0x14EEF5FF",
			},
		},
		shadow = { -- To be played with
			enabled = false,
			color = "0xee1a1a1a",
			color_inactive = "0xee1a1a1a",
			offset = { 0, 0 },
			range = 4,
			render_power = 3,
			scale = 1.0,
			sharp = false,
		},

		glow = {
			enabled = true,
			color = "0xee1a1a1a",
			color_inactive = "0xee1a1a1a",
			range = 10,
			render_power = 3,
		},

		wobble = {
			enabled = false,
		},
	},
})

--# Windows Layout #--

hl.config({
	dwindle = {
		force_split = 0,
		preserve_split = true,
		smart_split = true,
		smart_resizing = true,
		split_width_multiplier = 1.0, -- ???
		use_active_for_splits = true,
		default_split_ratio = 1.0,
	},
})

--# Animations #--

hl.curve("easeOutQuint", { type = "bezier", points = { { 0.22, 1 }, { 0.36, 1 } } })
hl.curve("liner", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })

-- hl.animation({ leaf = string, enabled = bool, speed = float, curve = string, style = string })
hl.animation({ leaf = "windows", enabled = true, speed = 1, style = "popin 80%", bezier = "linear" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 1, style = "popin 80%", bezier = "linear" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1, style = "popin 80%", bezier = "linear" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 1, style = "popin 80%", bezier = "linear" })
hl.animation({ leaf = "layers", enabled = true, speed = 2, style = "slide", bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 2, style = "slide", bezier = "easeOutQuint" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 2, style = "slide", bezier = "easeOutQuint" })
hl.animation({ leaf = "border", enabled = true, speed = 2.0, bezier = "linear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5, style = "slide", bezier = "easeOutQuint" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 5, style = "slide", bezier = "easeOutQuint" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 5, style = "slide", bezier = "easeOutQuint" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 2, style = "slide", bezier = "linear" })
hl.animation({ leaf = "specialWorkspaceIn", enabled = true, speed = 2, style = "slide", bezier = "linear" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 2, style = "slide", bezier = "linear" })

--# Inputs # --

hl.config({
	input = {
		accel_profile = "flat",
		force_no_accel = true, -- Disable if mouse desync
		float_switch_override_focus = 0, -- Window focus under mouse
		focus_on_close = 2, -- Control window focus when a window is closed
		follow_mouse = 1,
		kb_layout = "fr",
		kb_variant = "azerty",
		numlock_by_default = true,
		off_window_axis_events = 1,
		repeat_delay = 200,
		repeat_rate = 50,
		scroll_method = "2fg",
		sensitivity = 0.35,
		special_fallthrough = false, -- To be played with

		touchpad = {
			disable_while_typing = true,
			drag_lock = 1,
			tap_and_drag = true,
		},
	},
})

--# Groups Behaviour #--

hl.config({
	group = {
		auto_group = true,
		drag_into_group = 1,
		focus_removed_window = true,
		insert_after_current = true, -- ???
		merge_floated_into_tiled_on_groupbar = true,
		merge_groups_on_drag = true,

		col = {
			border_active = "#FFFFFF",
			border_inactive = "#000000",
			border_locked_active = "#A8A8A8",
			border_locked_inactive = "#545454",
		},

		groupbar = {
			enabled = true,
			blur = true,
			font_family = "CaskaydiaMono Nerd Font",
			font_size = 8,
			font_weight_active = "normal",
			font_weight_inactive = "normal",
			gaps_in = 2,
			gaps_out = 2,
			gradients = true,
			height = 14,
			rounding = 1,
			rounding_power = 4.0,

			col = {
				active = "#FFFFFF",
				inactive = "#000000",
				locked_active = "#A8A8A8",
				locked_inactive = "#545454",
			},
		},
	},
})

--# Cursor #--

hl.config({
	cursor = {
		enable_hyprcursor = false,
		sync_gsettings_theme = true,
		no_hardware_cursors = 1,
	},
})

--# Ecosystem #--

hl.config({
	ecosystem = {
		enforce_permissions = true,
		no_donation_nag = true,
	},
})

--# Misc #--

hl.config({
	misc = {
		animate_manual_resizes = true, -- ???
		font_family = "CaskaydiaMono Nerd Font",
		session_lock_xray = true,
		session_lock_blur = true,
		-- drag_center_window = false,
	},
})

--# Autostart #--

hl.on("hyprland.start", function()
	hl.exec_cmd("swaync & op & hyprpaper")
	hl.exec_cmd("systetmctl --user start hyprpolkitagent")
	-- hl.exec_cmd("hyprctl setcursor HappyCursor-Remix 24")
	-- hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-theme HappyCursor-Remix")
end)

--# Binds #--

local mainMod = "SUPER"
local terminal = "kitty"
local menu = "pkill wofi || wofi --show drun"
local fileManager = "dolphin"
local browser = "librewolf"

hl.bind(mainMod .. " + R ", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + W ", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + D ", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + F ", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + Q ", hl.dsp.window.close())
hl.bind(
	mainMod .. " + SHIFT + Q ",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)

--# Switch Wrokspaces #--

for i = 1, 10 do
	hl.bind(mainMod .. " + code:" .. (9 + i), hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + code:" .. (9 + i), hl.dsp.window.move({ workspace = i }))
end
-- hl.bind(mainMod .. " + code:ampersand ", hl.dsp.focus({ workspace = 1 }))
-- hl.bind(mainMod .. " + code:eacute ", hl.dsp.focus({ workspace = 2 }))
-- hl.bind(mainMod .. " + code:quotedbl ", hl.dsp.focus({ workspace = 3 }))
-- hl.bind(mainMod .. " + code:apostrophe ", hl.dsp.focus({ workspace = 4 }))
-- hl.bind(mainMod .. " + code:parenleft ", hl.dsp.focus({ workspace = 5 }))
-- hl.bind(mainMod .. " + code:Subtract ", hl.dsp.focus({ workspace = 6 }))
-- hl.bind(mainMod .. " + code:grave ", hl.dsp.focus({ workspace = 7 }))
-- hl.bind(mainMod .. " + code:underscore ", hl.dsp.focus({ workspace = 8 }))
-- hl.bind(mainMod .. " + code:cedilla ", hl.dsp.focus({ workspace = 9 }))
-- hl.bind(mainMod .. " + code:agrave ", hl.dsp.focus({ workspace = 10 }))

--# Scroll through existing workspaces with mainMod + mouse scroll #--

hl.bind(mainMod .. " + mouse_down ", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up ", hl.dsp.focus({ workspace = "e-1" }))

--# Move/resize windows with mainMod + LMB/RMB and dragging #--

hl.bind(mainMod .. " + mouse:272 ", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273 ", hl.dsp.window.resize(), { mouse = true })

--# Laptop Volume & Brightness keys #--

hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

--# Window Rules #--

hl.window_rule({
	name = "kitty-opacity",
	match = { class = "kitty" },
	opacity = "0.85",
})

hl.window_rule({
	name = "brave-opacity",
	match = { class = "brave" },
	opacity = "0.10",
})

--# Screen #--

hl.monitor({
	output = "eDP-1",
	mode = "1920x1080@60.01Hz",
	scale = 1.2,
})

-- hl.window_rule({ match = { class = "md.obsidian.Obsidian" }, tag = "+kitty-opacity" })

--# Environment Variables #--

hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("XCURSOR_THEME", "Remus-Black")
hl.env("XCURSOR_SIZE", "24")
-- hl.env("GTK_THEME", "HappyCursor-Remix")
-- hl.env("HYPRCURSOR_THEME", "HappyCursor-Remix")
-- hl.env("HYPRCURSOR_SIZE", "24")
