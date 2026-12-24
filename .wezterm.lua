local wezterm = require("wezterm")

-- 🪟 La barra de tareas de Windows 11 26H2 (izquierda/vertical) es topmost y
-- queda por encima de cualquier ventana en pantalla completa. Este helper la
-- deja detrás de WezTerm solo mientras WezTerm está en pantalla completa y
-- con el foco; al salir o perder el foco, la barra vuelve a su capa normal.
local topmost_helper = "C:/Users/farid/.wezterm/bin/wezterm-topmost.exe"

local function set_window_layer(mode, delay)
	wezterm.background_child_process({
		topmost_helper,
		"--mode",
		mode,
		"--pid",
		tostring(wezterm.procinfo.pid()),
		"--delay",
		tostring(delay or 0),
	})
end

wezterm.on("window-focus-changed", function(window, pane)
	if window:is_focused() then
		set_window_layer("auto", 0)
	else
		set_window_layer("normal", 0)
	end
end)

return {
	-- 🧱 Fuente con iconos Nerd Fonts
	-- Nota: "IosevkaTerm Nerd Font" no está instalada en este equipo,
	-- así que se usa JetBrainsMono Nerd Font Mono como principal.
	--
	-- ⚠️ Las fuentes están instaladas "solo para el usuario", pero sus entradas
	-- del registro quedaron con el nombre de archivo en vez de la ruta completa.
	-- Por eso Windows (y WezTerm) no las enumeran y al arrancar aparecía
	-- "Configuration Error: Unable to load a font specified...", mostrando una
	-- ventana de error en lugar de la terminal (sin poder escribir).
	-- font_dirs hace que WezTerm lea los TTF directamente desde esa carpeta.
	font_dirs = { wezterm.home_dir .. "/AppData/Local/Microsoft/Windows/Fonts" },
	font = wezterm.font_with_fallback({
		"JetBrainsMono Nerd Font Mono", -- Fuente principal (instalada)
		"JetBrainsMono Nerd Font", -- Secundaria (por si falta algún glifo)
		"Symbols Nerd Font Mono", -- Para íconos especiales (incluida en WezTerm)
	}),
	font_size = 11.0,

	-- 🎨 Tema anterior (Catppuccin Mocha)
	color_scheme = "Catppuccin Mocha",

	-- 💠 Transparencia
	window_background_opacity = 0.86,
	text_background_opacity = 0.55,
	-- win32_system_backdrop = "Acrylic",

	-- Fix para Windows 11 + AMD: sin EGL el fondo se compone contra negro
	-- y la opacidad solo oscurece la ventana en vez de transparentarse.
	prefer_egl = true,

	-- 🪟 Mantiene la barra superior de Windows (título y mover ventana)
	window_decorations = "RESIZE|TITLE", -- <- Aquí está el cambio clave

	-- ⚙️ Configuración general
	hide_tab_bar_if_only_one_tab = true,
	enable_scroll_bar = false,
	use_fancy_tab_bar = false,
	adjust_window_size_when_changing_font_size = false,

	-- 🚀 Iniciar directamente en WSL (Ubuntu + zsh)
	default_prog = { "wsl.exe", "-d", "Ubuntu", "--cd", "~", "--", "zsh" },

	-- 📋 Menú de shells (Ctrl+Shift+L)
	launch_menu = {
		{ label = "PowerShell (Windows)", args = { "powershell.exe" } },
		{ label = "CMD", args = { "cmd.exe" } },
		{ label = "WSL Ubuntu — zsh", args = { "wsl.exe", "-d", "Ubuntu", "--cd", "~", "--", "zsh" } },
		{ label = "WSL Ubuntu — bash", args = { "wsl.exe", "-d", "Ubuntu", "--cd", "~", "--", "bash" } },
	},

	-- 🔧 Atajos útiles
	keys = {
		{ key = "t", mods = "CTRL|SHIFT", action = wezterm.action({ SpawnTab = "DefaultDomain" }) },
		{ key = "w", mods = "CTRL|SHIFT", action = wezterm.action({ CloseCurrentTab = { confirm = true } }) },
		{ key = "c", mods = "CTRL|SHIFT", action = wezterm.action({ CopyTo = "Clipboard" }) },
		{ key = "v", mods = "CTRL|SHIFT", action = wezterm.action({ PasteFrom = "Clipboard" }) },

		-- Abrir el menú de shells
		{ key = "l", mods = "CTRL|SHIFT", action = wezterm.action.ShowLauncher },

		-- 🔀 Navegación entre pestañas: Alt+h / Alt+l (izquierda / derecha)
		{ key = "h", mods = "ALT", action = wezterm.action.ActivateTabRelative(-1) },
		{ key = "l", mods = "ALT", action = wezterm.action.ActivateTabRelative(1) },

		-- ❌ Cerrar la pestaña actual: Alt+w (pide confirmación)
		{ key = "w", mods = "ALT", action = wezterm.action.CloseCurrentTab({ confirm = true }) },

		-- 🔢 Alt+1..9: ir directamente a la pestaña N (1 = primera)
		{ key = "1", mods = "ALT", action = wezterm.action.ActivateTab(0) },
		{ key = "2", mods = "ALT", action = wezterm.action.ActivateTab(1) },
		{ key = "3", mods = "ALT", action = wezterm.action.ActivateTab(2) },
		{ key = "4", mods = "ALT", action = wezterm.action.ActivateTab(3) },
		{ key = "5", mods = "ALT", action = wezterm.action.ActivateTab(4) },
		{ key = "6", mods = "ALT", action = wezterm.action.ActivateTab(5) },
		{ key = "7", mods = "ALT", action = wezterm.action.ActivateTab(6) },
		{ key = "8", mods = "ALT", action = wezterm.action.ActivateTab(7) },
		{ key = "9", mods = "ALT", action = wezterm.action.ActivateTab(8) },

		-- Pantalla completa completa: deja la barra de tareas detrás de WezTerm.
		-- Alt+Tab lo reserva Windows y no llega a WezTerm; se usa Alt+Enter.
		{
			key = "Enter",
			mods = "ALT",
			action = wezterm.action_callback(function(window, pane)
				window:perform_action(wezterm.action.ToggleFullScreen, pane)
				-- Espera a que termine la transición antes de decidir la capa.
				set_window_layer("auto", 350)
			end),
		},

		-- Atajos directos: Ctrl+Alt+1/2/3
		{ key = "1", mods = "CTRL|ALT", action = wezterm.action.SpawnCommandInNewTab({ args = { "powershell.exe" } }) },
		{ key = "2", mods = "CTRL|ALT", action = wezterm.action.SpawnCommandInNewTab({ args = { "cmd.exe" } }) },
		-- WSL Ubuntu con zsh (ver launch_menu)
		{
			key = "3",
			mods = "CTRL|ALT",
			action = wezterm.action.SpawnCommandInNewTab({ args = { "wsl.exe", "-d", "Ubuntu", "--cd", "~", "--", "zsh" } }),
		},
	},
}
