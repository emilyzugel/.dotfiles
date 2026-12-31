-- ~/.config/hypr/hyprland.lua

-- ==========================================
-- VARIÁVEIS
-- ==========================================
local terminal = "kitty"
local fileManager = "thunar"
local menu = "rofi -show drun"
local browser = "librewolf"

-- ==========================================
-- MONITORES
-- ==========================================
-- Requer o arquivo hyprmonitors.lua no mesmo diretório
pcall(require, "hyprmonitors")

-- ==========================================
-- AUTOSTART (exec-once)
-- ==========================================
hl.on("hyprland.start", function()
	hl.exec_cmd("waybar")
	hl.exec_cmd("swww-daemon &")
	hl.exec_cmd("fcitx5 -d")
	hl.exec_cmd("mako")

	-- Histórico da área de transferência
	hl.exec_cmd("wl-paste --type text --watch cliphist store")
	hl.exec_cmd("wl-paste --type image --watch cliphist store")
	hl.exec_cmd("wl-clip-persist --clipboard regular")
end)

-- ==========================================
-- VARIÁVEIS DE AMBIENTE
-- ==========================================
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("QT_QUICK_CONTROLS_STYLE", "Fusion")

-- ==========================================
-- APARÊNCIA (LOOK AND FEEL)
-- ==========================================
-- Requer o arquivo hyprlook.lua no mesmo diretório
pcall(require, "hyprlook")

hl.config({
	decoration = {
		rounding = 10,
		rounding_power = 2,
		active_opacity = 1.0,
		inactive_opacity = 0.9,
		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = "rgba(1a1a1aee)",
		},
		blur = {
			enabled = true,
			size = 5,
			passes = 2,
			vibrancy = 0.17,
		},
	},
	animations = {
		enabled = true,
		bezier = {
			{ "easeOutQuint", 0.23, 1, 0.32, 1 },
			{ "easeInOutCubic", 0.65, 0.05, 0.36, 1 },
			{ "linear", 0, 0, 1, 1 },
			{ "almostLinear", 0.5, 0.5, 0.75, 1 },
			{ "quick", 0.15, 0, 0.1, 1 },
		},
		animation = {
			{ "global", 1, 10, "default" },
			{ "border", 1, 5.39, "easeOutQuint" },
			{ "windows", 1, 4.79, "easeOutQuint" },
			{ "windowsIn", 1, 4.1, "easeOutQuint", "popin 87%" },
			{ "windowsOut", 1, 1.49, "linear", "popin 87%" },
			{ "fadeIn", 1, 1.73, "almostLinear" },
			{ "fadeOut", 1, 1.46, "almostLinear" },
			{ "fade", 1, 3.03, "quick" },
			{ "layers", 1, 3.81, "easeOutQuint" },
			{ "layersIn", 1, 4, "easeOutQuint", "fade" },
			{ "layersOut", 1, 1.5, "linear", "fade" },
			{ "fadeLayersIn", 1, 1.79, "almostLinear" },
			{ "fadeLayersOut", 1, 1.39, "almostLinear" },
			{ "workspaces", 1, 1.94, "almostLinear", "fade" },
			{ "workspacesIn", 1, 1.21, "almostLinear", "fade" },
			{ "workspacesOut", 1, 1.94, "almostLinear", "fade" },
			{ "zoomFactor", 1, 7, "quick" },
		},
	},
	dwindle = {
		preserve_split = true,
	},
	master = {
		new_status = "master",
	},
	misc = {
		force_default_wallpaper = -1,
		disable_hyprland_logo = false,
	},
})

-- ==========================================
-- INPUT
-- ==========================================
hl.config({
	input = {
		kb_layout = "us,br",
		kb_variant = ",abnt2",
		kb_model = "",
		kb_options = "grp:alt_shift_toggle",
		kb_rules = "",
		follow_mouse = 1,
		sensitivity = 0,
		touchpad = {
			natural_scroll = false,
		},
	},
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})

-- ==========================================
-- KEYBINDINGS
-- ==========================================
local mainMod = "SUPER"

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.exit())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd('bash -c "$HOME/.dotfiles/scripts/rofi_scripts_laucher.sh"'))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd('bash -c "$HOME/.dotfiles/rofi/applauncher.symlink"'))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind("SUPER + M", hl.dsp.window.fullscreen({ mode = 1 }))

-- Custom Bindings
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("killall waybar || waybar"))
hl.bind(mainMod .. " + G", hl.dsp.exec_cmd(browser .. " https://chat.openai.com"))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("hyprshot -m region -o clipboard"))
hl.bind(mainMod .. " + SHIFT + Escape", hl.dsp.exec_cmd('bash -c "$HOME/.dotfiles/rofi/powerlauncher.symlink"'))
hl.bind(
	mainMod .. " + T",
	hl.dsp.exec_cmd('bash -c "$HOME/.dotfiles/.local/bin/themechanger_rofi/rofi_theme_changer.sh"')
)
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd('"$HOME/.dotfiles/rofi/wallpaperlauncher.symlink"'))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd('bash -c "$HOME/.dotfiles/rofi/clipboardlauncher.symlink"'))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))

hl.bind("ALT + Tab", hl.dsp.window.cycle_next())
hl.bind("ALT + SHIFT + Tab", hl.dsp.window.cycle_next({ prev = true }))

-- Workspaces 1-10
for i = 1, 10 do
	local key = i % 10
	-- Muda o foco para o workspace
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = tostring(i) }))
	-- Move a janela ativa para o workspace
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = tostring(i) }))
end

-- Scratchpad
-- hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move_to_workspace("special:magic"))

-- Scroll through workspaces
-- hl.bind(mainMod .. " + mouse_down", hl.dsp.workspace.switch("e+1"))
-- hl.bind(mainMod .. " + mouse_up", hl.dsp.workspace.switch("e-1"))

-- Mouse drag/resize
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Multimedia keys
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

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- ==========================================
-- WINDOW RULES
-- ==========================================
hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },
	move = "20 monitor_h-120",
	float = true,
})
