if getgenv().SUDO_MONKEY then
	pcall(function() getgenv().SUDO_MONKEY.stop = true end)
	pcall(function()
		if getgenv().SUDO_MONKEY.unload then getgenv().SUDO_MONKEY.unload() end
	end)
end

local sv = {}
for _, n in ipairs({"Players","ReplicatedStorage","ReplicatedFirst","RunService","UserInputService","VirtualInputManager","VirtualUser","Lighting","TeleportService","CollectionService","HttpService","StarterGui","TweenService","LocalizationService","GuiService","Workspace"}) do
	local ok, s = pcall(function() return game:GetService(n) end)
	if ok then sv[n] = s end
end

local plr = sv.Players.LocalPlayer
local cam = workspace.CurrentCamera
local links = {}
local stop = false
local function keep(c) table.insert(links, c) return c end

local VERSION = "4.3"
local GAME_ID = 78203199643918

local LOCALES = {
	["pt-br"] = {
		label = "Português (BR)",
		pick_lang = "Escolha o idioma", pick_lang_sub = "Dá para trocar depois, em Extras",
		brand = "SUDO-monkey", loading_sub = "farm por teleporte",
		tab_home = "Início", tab_move = "Movimento", tab_bot = "Auto Monkey", tab_visual = "Visual",
		tab_tp = "Teleportes", tab_extra = "Extras",
		sec_base = "Base", sec_presets = "Presets", sec_move = "Locomoção", sec_farm = "Farm",
		sec_esp = "ESP", sec_cam = "Câmera e tela", sec_safe = "Local seguro", sec_lang = "Idioma",
		sec_client = "Cliente", sec_credits = "Créditos", sec_spy = "Spy", sec_players = "Jogadores",
		sec_grab = "Grab", sec_tp = "Atalhos de TP", sec_stealth = "Furtivo", sec_auto = "Auto (monstro)",
		sec_win = "Rodada",
		t_antiafk = "Anti-AFK", t_respawn = "Auto Respawn", t_bright = "Fullbright", t_noclip = "Noclip",
		t_antiFling = "Anti-fling", t_noPlayerCol = "Sem colisão com jogadores",
		t_speed = "Speed Hack", t_sprint = "Auto Sprint", t_leap = "Salto turbinado", t_stam = "Stamina infinita",
		t_rag = "Sem ragdoll", t_antistun = "Anti-stun", t_fly = "Fly",
		t_invis = "Invisível (invis)", t_xray = "Xray (ver através de paredes)",
		t_task = "Auto Tarefas / Fusíveis", t_coin = "Auto Moedas (5000 st)",
		t_start = "Auto Start / Ready", t_grab = "Auto Grab",
		t_esc = "Auto Fuga (saída)", t_escgrab = "Auto Grab na Saída",
		t_stun = "Auto Stun no monstro", t_hunt = "Auto Hunt (monstro)",
		t_skill = "Auto Skill Check", t_puzzle = "Auto Puzzle",
		t_espp = "ESP Jogadores", t_espe = "ESP Saída", t_espt = "ESP Tarefas",
		t_espc = "ESP Moedas", t_tags = "Nomes e distância", t_tracer = "Tracers",
		t_cam = "Travar câmera no monstro", t_fog = "Remover névoa", t_cross = "Mira no centro",
		t_spy = "Spy de remotes", t_fps = "FPS Boost", t_watermark = "Marca d'água", t_freeze = "Congelar monstro",
		s_speed = "Velocidade alvo", s_leap = "Força do salto", s_fly = "Velocidade do Fly",
		s_grab = "Alcance do grab", s_fov = "FOV", s_stun = "Alcance do stun",
		s_hunt = "Raio do hunt", s_pz = "Raio do puzzle",
		s_coinR = "Raio de leitura das moedas", s_coinD = "Delay entre moedas (ms)", s_safeH = "Altura do local seguro",
		b_preset_farm = "Perfil Farm (moedas + tarefas)", b_preset_ghost = "Perfil Fantasma (céu + noclip)",
		b_off_all = "Desligar tudo", b_reset_char = "Resetar personagem",
		b_collect_all = "Coletar todas as moedas agora", b_tp_weapons = "TP em todas as armas",
		b_tp_tasks = "TP em todas as tarefas", b_tp_exit = "TP para a saída", b_stop = "Parar TP",
		b_win = "AUTO WIN (tarefas + saída)", b_daily = "Resgatar diário / gift",
		b_safe_go = "Subir agora", b_safe_save = "Salvar ponto seguro", b_safe_back = "Voltar ao ponto seguro",
		b_clear_esp = "Limpar ESP", b_refresh = "Atualizar lista", b_tp_player = "TP para o jogador",
		b_spy_panel = "Abrir painel do spy", b_rejoin = "Rejoin", b_hop = "Server Hop",
		b_save_cfg = "Salvar config", b_unload = "Descarregar script",
		lb_lang = "Idioma atual:",
		n_safe = "Subindo pro céu (noclip)", n_no_safe = "Personagem indisponível",
		n_safe_saved = "Ponto seguro salvo", n_nothing_saved = "Nada salvo", n_returning = "Voltando ao ponto seguro",
		n_no_gun = "Nenhuma arma no mapa", n_weapons_done = "Armas visitadas: %d",
		n_no_task = "Nenhuma tarefa encontrada", n_tasks_done = "Tarefas visitadas: %d", n_stopped = "TP parado",
		n_tp_exit = "Indo para a saída", n_no_exit = "Saída não encontrada", n_coin_done = "Coletando moedas",
		n_win = "Auto Win iniciado", n_win_exit = "Tarefas concluídas, indo pra saída",
		n_daily = "Resgatando diário/gift", n_skill = "Skill check", n_puzzle = "Indo ao puzzle",
		n_invis = "Invisível ativado", n_visible = "Visível novamente",
		n_esp_cleared = "ESP limpo", n_loaded = "carregado", n_all_off = "Tudo desligado",
		n_preset_farm = "Perfil Farm aplicado", n_preset_ghost = "Perfil Fantasma aplicado",
		n_cfg_saved = "Config salva", n_spy_nohook = "Spy sem hook",
		n_lang_set = "Idioma alterado", n_pick_player = "Selecione um jogador",
		n_player_off = "Jogador indisponível", n_tped = "Teleportado para %s", n_no_reach = "Ninguém no alcance",
		n_grab = "Grab em %s", n_hop_fail = "Falha no hop", n_hop_none = "Nenhum servidor livre",
		n_wrong_game = "Você não está no untitled monkey game",
		log_copied = "Log copiado",
		tag_monster = "MONSTRO", tag_exit = "SAÍDA", tag_task = "TAREFA", tag_coin = "MOEDA",
		spy_title = "SUDO SPY | remotes", spy_copy = "Copiar", spy_clear = "Limpar", spy_list = "Listar",
		p_safe = "Sobe 1000 studs pro céu com noclip e trava a posição, então nada te alcança. Enquanto um TP roda, a trava solta e volta depois.",
		p_farm = "Tudo por teleporte: lê o mapa num raio de 5000 studs, teleporta, dispara touch + prompt + click e sai em 40ms.",
		p_tp = "Tasks e armas só entram na lista se tiverem ProximityPrompt ou ClickDetector de verdade, então o TP não para em objeto decorativo.",
		p_credits = "Feather Hub, Neko Hub, SantiHub, Exlumiaa, Infinite Yield, SUDO 3.x, reescrito em TP farm."
	},
	["en"] = {
		label = "English",
		pick_lang = "Choose your language", pick_lang_sub = "You can switch later in Extras",
		brand = "SUDO-monkey", loading_sub = "teleport farming",
		tab_home = "Home", tab_move = "Movement", tab_bot = "Auto Monkey", tab_visual = "Visual",
		tab_tp = "Teleports", tab_extra = "Extras",
		sec_base = "Base", sec_presets = "Presets", sec_move = "Locomotion", sec_farm = "Farm",
		sec_esp = "ESP", sec_cam = "Camera and screen", sec_safe = "Safe spot", sec_lang = "Language",
		sec_client = "Client", sec_credits = "Credits", sec_spy = "Spy", sec_players = "Players",
		sec_grab = "Grab", sec_tp = "TP shortcuts", sec_stealth = "Stealth", sec_auto = "Auto (monster)",
		sec_win = "Round",
		t_antiafk = "Anti-AFK", t_respawn = "Auto Respawn", t_bright = "Fullbright", t_noclip = "Noclip",
		t_antiFling = "Anti-fling", t_noPlayerCol = "No player collision",
		t_speed = "Speed Hack", t_sprint = "Auto Sprint", t_leap = "Boosted jump", t_stam = "Infinite stamina",
		t_rag = "No ragdoll", t_antistun = "Anti-stun", t_fly = "Fly",
		t_invis = "Invisible (invis)", t_xray = "Xray (see through walls)",
		t_task = "Auto Tasks / Fuses", t_coin = "Auto Coins (5000 st)",
		t_start = "Auto Start / Ready", t_grab = "Auto Grab",
		t_esc = "Auto Escape (exit)", t_escgrab = "Auto Grab at Exit",
		t_stun = "Auto Stun monster", t_hunt = "Auto Hunt (monster)",
		t_skill = "Auto Skill Check", t_puzzle = "Auto Puzzle",
		t_espp = "ESP Players", t_espe = "ESP Exit", t_espt = "ESP Tasks",
		t_espc = "ESP Coins", t_tags = "Names and distance", t_tracer = "Tracers",
		t_cam = "Lock camera on monster", t_fog = "Remove fog", t_cross = "Center crosshair",
		t_spy = "Remote spy", t_fps = "FPS Boost", t_watermark = "Watermark", t_freeze = "Freeze monster",
		s_speed = "Target speed", s_leap = "Jump force", s_fly = "Fly speed",
		s_grab = "Grab reach", s_fov = "FOV", s_stun = "Stun reach",
		s_hunt = "Hunt radius", s_pz = "Puzzle radius",
		s_coinR = "Coin read radius", s_coinD = "Delay between coins (ms)", s_safeH = "Safe spot height",
		b_preset_farm = "Farm profile (coins + tasks)", b_preset_ghost = "Ghost profile (sky + noclip)",
		b_off_all = "Turn everything off", b_reset_char = "Reset character",
		b_collect_all = "Collect all coins now", b_tp_weapons = "TP to all weapons",
		b_tp_tasks = "TP to all tasks", b_tp_exit = "TP to exit", b_stop = "Stop TP",
		b_win = "AUTO WIN (tasks + exit)", b_daily = "Claim daily / gift",
		b_safe_go = "Go up now", b_safe_save = "Save safe point", b_safe_back = "Back to safe point",
		b_clear_esp = "Clear ESP", b_refresh = "Refresh list", b_tp_player = "TP to player",
		b_spy_panel = "Open spy panel", b_rejoin = "Rejoin", b_hop = "Server Hop",
		b_save_cfg = "Save config", b_unload = "Unload script",
		lb_lang = "Current language:",
		n_safe = "Going to the sky (noclip)", n_no_safe = "Character unavailable",
		n_safe_saved = "Safe point saved", n_nothing_saved = "Nothing saved", n_returning = "Returning to safe point",
		n_no_gun = "No weapon on map", n_weapons_done = "Weapons visited: %d",
		n_no_task = "No task found", n_tasks_done = "Tasks visited: %d", n_stopped = "TP stopped",
		n_tp_exit = "Heading to exit", n_no_exit = "Exit not found", n_coin_done = "Collecting coins",
		n_win = "Auto Win started", n_win_exit = "Tasks done, heading to exit",
		n_daily = "Claiming daily/gift", n_skill = "Skill check", n_puzzle = "Heading to puzzle",
		n_invis = "Invisible on", n_visible = "Visible again",
		n_esp_cleared = "ESP cleared", n_loaded = "loaded", n_all_off = "Everything off",
		n_preset_farm = "Farm profile applied", n_preset_ghost = "Ghost profile applied",
		n_cfg_saved = "Config saved", n_spy_nohook = "Spy without hook",
		n_lang_set = "Language changed", n_pick_player = "Select a player",
		n_player_off = "Player unavailable", n_tped = "Teleported to %s", n_no_reach = "Nobody in reach",
		n_grab = "Grab on %s", n_hop_fail = "Hop failed", n_hop_none = "No free server",
		n_wrong_game = "You are not in untitled monkey game",
		log_copied = "Log copied",
		tag_monster = "MONSTER", tag_exit = "EXIT", tag_task = "TASK", tag_coin = "COIN",
		spy_title = "SUDO SPY | remotes", spy_copy = "Copy", spy_clear = "Clear", spy_list = "List",
		p_safe = "Goes 1000 studs into the sky with noclip and locks position, so nothing reaches you. While a TP runs the lock releases and comes back after.",
		p_farm = "All by teleport: reads the map in a 5000 stud radius, teleports, fires touch + prompt + click and leaves in 40ms.",
		p_tp = "Tasks and weapons only enter the list when they really have a ProximityPrompt or ClickDetector, so the TP does not stop on decoration.",
		p_credits = "Feather Hub, Neko Hub, SantiHub, Exlumiaa, Infinite Yield, SUDO 3.x, rewritten as TP farm."
	},
	["es"] = {
		label = "Español",
		pick_lang = "Elige tu idioma", pick_lang_sub = "Puedes cambiarlo luego en Extras",
		brand = "SUDO-monkey", loading_sub = "farm por teletransporte",
		tab_home = "Inicio", tab_move = "Movimiento", tab_bot = "Auto Mono", tab_visual = "Visual",
		tab_tp = "Teletransportes", tab_extra = "Extras",
		sec_base = "Base", sec_presets = "Perfiles", sec_move = "Locomoción", sec_farm = "Farm",
		sec_esp = "ESP", sec_cam = "Cámara y pantalla", sec_safe = "Lugar seguro", sec_lang = "Idioma",
		sec_client = "Cliente", sec_credits = "Créditos", sec_spy = "Spy", sec_players = "Jugadores",
		sec_grab = "Agarre", sec_tp = "Atajos de TP", sec_stealth = "Furtivo", sec_auto = "Auto (monstruo)",
		sec_win = "Ronda",
		t_antiafk = "Anti-AFK", t_respawn = "Auto Respawn", t_bright = "Fullbright", t_noclip = "Noclip",
		t_antiFling = "Anti-fling", t_noPlayerCol = "Sin colisión con jugadores",
		t_speed = "Speed Hack", t_sprint = "Auto Sprint", t_leap = "Salto potenciado", t_stam = "Estamina infinita",
		t_rag = "Sin ragdoll", t_antistun = "Anti-atontonamiento", t_fly = "Volar",
		t_invis = "Invisible (invis)", t_xray = "Xray (ver a través de paredes)",
		t_task = "Auto Tareas / Fusibles", t_coin = "Auto Monedas (5000 st)",
		t_start = "Auto Start / Ready", t_grab = "Auto Agarre",
		t_esc = "Auto Fuga (salida)", t_escgrab = "Auto Agarre en la Salida",
		t_stun = "Auto Aturdir al monstruo", t_hunt = "Auto Caza (monstruo)",
		t_skill = "Auto Skill Check", t_puzzle = "Auto Puzzle",
		t_espp = "ESP Jugadores", t_espe = "ESP Salida", t_espt = "ESP Tareas",
		t_espc = "ESP Monedas", t_tags = "Nombres y distancia", t_tracer = "Trazadores",
		t_cam = "Fijar cámara al monstruo", t_fog = "Quitar niebla", t_cross = "Mira al centro",
		t_spy = "Spy de remotes", t_fps = "Boost de FPS", t_watermark = "Marca de agua", t_freeze = "Congelar monstruo",
		s_speed = "Velocidad objetivo", s_leap = "Fuerza del salto", s_fly = "Velocidad de vuelo",
		s_grab = "Alcance del agarre", s_fov = "FOV", s_stun = "Alcance del aturdimiento",
		s_hunt = "Radio de caza", s_pz = "Radio del puzzle",
		s_coinR = "Radio de lectura de monedas", s_coinD = "Retraso entre monedas (ms)", s_safeH = "Altura del lugar seguro",
		b_preset_farm = "Perfil Farm (monedas + tareas)", b_preset_ghost = "Perfil Fantasma (cielo + noclip)",
		b_off_all = "Apagar todo", b_reset_char = "Reiniciar personaje",
		b_collect_all = "Recoger todas las monedas ya", b_tp_weapons = "TP a todas las armas",
		b_tp_tasks = "TP a todas las tareas", b_tp_exit = "TP a la salida", b_stop = "Parar TP",
		b_win = "AUTO WIN (tareas + salida)", b_daily = "Reclamar diario / gift",
		b_safe_go = "Subir ahora", b_safe_save = "Guardar punto seguro", b_safe_back = "Volver al punto seguro",
		b_clear_esp = "Limpiar ESP", b_refresh = "Actualizar lista", b_tp_player = "TP al jugador",
		b_spy_panel = "Abrir panel del spy", b_rejoin = "Rejoin", b_hop = "Server Hop",
		b_save_cfg = "Guardar config", b_unload = "Descargar script",
		lb_lang = "Idioma actual:",
		n_safe = "Subiendo al cielo (noclip)", n_no_safe = "Personaje no disponible",
		n_safe_saved = "Punto seguro guardado", n_nothing_saved = "Nada guardado", n_returning = "Volviendo al punto seguro",
		n_no_gun = "Sin armas en el mapa", n_weapons_done = "Armas visitadas: %d",
		n_no_task = "Sin tareas encontradas", n_tasks_done = "Tareas visitadas: %d", n_stopped = "TP detenido",
		n_tp_exit = "Yendo a la salida", n_no_exit = "Salida no encontrada", n_coin_done = "Recogiendo monedas",
		n_win = "Auto Win iniciado", n_win_exit = "Tareas listas, yendo a la salida",
		n_daily = "Reclamando diario/gift", n_skill = "Skill check", n_puzzle = "Yendo al puzzle",
		n_invis = "Invisible activado", n_visible = "Visible otra vez",
		n_esp_cleared = "ESP limpio", n_loaded = "cargado", n_all_off = "Todo apagado",
		n_preset_farm = "Perfil Farm aplicado", n_preset_ghost = "Perfil Fantasma aplicado",
		n_cfg_saved = "Config guardada", n_spy_nohook = "Spy sin hook",
		n_lang_set = "Idioma cambiado", n_pick_player = "Selecciona un jugador",
		n_player_off = "Jugador no disponible", n_tped = "Teletransportado a %s", n_no_reach = "Nadie al alcance",
		n_grab = "Agarre en %s", n_hop_fail = "Falló el hop", n_hop_none = "Sin servidores libres",
		n_wrong_game = "No estás en untitled monkey game",
		log_copied = "Log copiado",
		tag_monster = "MONSTRUO", tag_exit = "SALIDA", tag_task = "TAREA", tag_coin = "MONEDA",
		spy_title = "SUDO SPY | remotes", spy_copy = "Copiar", spy_clear = "Limpiar", spy_list = "Listar",
		p_safe = "Sube 1000 studs al cielo con noclip y fija la posición, nada te alcanza. Mientras un TP corre, la fijación se suelta y vuelve después.",
		p_farm = "Todo por teletransporte: lee el mapa en 5000 studs, teletransporta, dispara touch + prompt + click y sale en 40ms.",
		p_tp = "Tareas y armas solo entran en la lista si tienen ProximityPrompt o ClickDetector real, así el TP no se detiene en decoración.",
		p_credits = "Feather Hub, Neko Hub, SantiHub, Exlumiaa, Infinite Yield, SUDO 3.x, reescrito como farm por TP."
	},
	["ru"] = {
		label = "Русский",
		pick_lang = "Выберите язык", pick_lang_sub = "Можно сменить позже в «Дополнительно»",
		brand = "SUDO-monkey", loading_sub = "фарм телепортом",
		tab_home = "Главная", tab_move = "Движение", tab_bot = "Авто Обезьяна", tab_visual = "Визуал",
		tab_tp = "Телепорты", tab_extra = "Дополнительно",
		sec_base = "База", sec_presets = "Профили", sec_move = "Передвижение", sec_farm = "Фарм",
		sec_esp = "ESP", sec_cam = "Камера и экран", sec_safe = "Безопасное место", sec_lang = "Язык",
		sec_client = "Клиент", sec_credits = "Авторы", sec_spy = "Шпион", sec_players = "Игроки",
		sec_grab = "Захват", sec_tp = "ТП-хоткеи", sec_stealth = "Скрытность", sec_auto = "Авто (монстр)",
		sec_win = "Раунд",
		t_antiafk = "Анти-АФК", t_respawn = "Авто респавн", t_bright = "Полная яркость", t_noclip = "Ноклип",
		t_antiFling = "Анти-флинг", t_noPlayerCol = "Без коллизии с игроками",
		t_speed = "Ускорение", t_sprint = "Авто спринт", t_leap = "Усиленный прыжок", t_stam = "Бесконечная выносливость",
		t_rag = "Без рэгдолла", t_antistun = "Анти-стан", t_fly = "Полёт",
		t_invis = "Невидимость (invis)", t_xray = "Xray (видеть через стены)",
		t_task = "Авто задачи", t_coin = "Авто монеты (5000 st)",
		t_start = "Авто старт", t_grab = "Авто захват",
		t_esc = "Авто побег (выход)", t_escgrab = "Авто захват у выхода",
		t_stun = "Авто стан монстра", t_hunt = "Авто охота (монстр)",
		t_skill = "Авто скилл-чек", t_puzzle = "Авто пазл",
		t_espp = "ESP игроки", t_espe = "ESP выход", t_espt = "ESP задачи",
		t_espc = "ESP монеты", t_tags = "Имена и дистанция", t_tracer = "Трассеры",
		t_cam = "Камера на монстре", t_fog = "Убрать туман", t_cross = "Прицел по центру",
		t_spy = "Шпион ремоутов", t_fps = "Буст ФПС", t_watermark = "Водяной знак", t_freeze = "Заморозить монстра",
		s_speed = "Целевая скорость", s_leap = "Сила прыжка", s_fly = "Скорость полёта",
		s_grab = "Дистанция захвата", s_fov = "FOV", s_stun = "Дистанция стана",
		s_hunt = "Радиус охоты", s_pz = "Радиус пазла",
		s_coinR = "Радиус чтения монет", s_coinD = "Задержка между монетами (мс)", s_safeH = "Высота безопасного места",
		b_preset_farm = "Профиль фарма (монеты + задачи)", b_preset_ghost = "Профиль призрака (небо + ноклип)",
		b_off_all = "Выключить всё", b_reset_char = "Сбросить персонажа",
		b_collect_all = "Собрать все монеты", b_tp_weapons = "ТП ко всему оружию",
		b_tp_tasks = "ТП ко всем задачам", b_tp_exit = "ТП к выходу", b_stop = "Стоп ТП",
		b_win = "АВТО ВИН (задачи + выход)", b_daily = "Забрать дейли / гифт",
		b_safe_go = "Подняться", b_safe_save = "Сохранить точку", b_safe_back = "Вернуться к точке",
		b_clear_esp = "Очистить ESP", b_refresh = "Обновить список", b_tp_player = "ТП к игроку",
		b_spy_panel = "Открыть панель шпиона", b_rejoin = "Режойн", b_hop = "Сервер-хоп",
		b_save_cfg = "Сохранить конфиг", b_unload = "Выгрузить скрипт",
		lb_lang = "Текущий язык:",
		n_safe = "Поднимаюсь в небо (ноклип)", n_no_safe = "Персонаж недоступен",
		n_safe_saved = "Точка сохранена", n_nothing_saved = "Ничего не сохранено", n_returning = "Возвращаюсь к точке",
		n_no_gun = "Оружия нет", n_weapons_done = "Оружия посещено: %d",
		n_no_task = "Задач не найдено", n_tasks_done = "Задач посещено: %d", n_stopped = "ТП остановлен",
		n_tp_exit = "Иду к выходу", n_no_exit = "Выход не найден", n_coin_done = "Собираю монеты",
		n_win = "Авто вин запущен", n_win_exit = "Задачи готовы, иду к выходу",
		n_daily = "Забираю дейли/гифт", n_skill = "Скилл-чек", n_puzzle = "Иду к пазлу",
		n_invis = "Невидимость вкл", n_visible = "Снова видим",
		n_esp_cleared = "ESP очищен", n_loaded = "загружен", n_all_off = "Всё выключено",
		n_preset_farm = "Профиль фарма применён", n_preset_ghost = "Профиль призрака применён",
		n_cfg_saved = "Конфиг сохранён", n_spy_nohook = "Шпион без хука",
		n_lang_set = "Язык изменён", n_pick_player = "Выберите игрока",
		n_player_off = "Игрок недоступен", n_tped = "Телепорт к %s", n_no_reach = "Никого рядом",
		n_grab = "Захват на %s", n_hop_fail = "Хоп не удался", n_hop_none = "Нет свободных серверов",
		n_wrong_game = "Вы не в untitled monkey game",
		log_copied = "Лог скопирован",
		tag_monster = "МОНСТР", tag_exit = "ВЫХОД", tag_task = "ЗАДАЧА", tag_coin = "МОНЕТА",
		spy_title = "SUDO SPY | ремоуты", spy_copy = "Копировать", spy_clear = "Очистить", spy_list = "Список",
		p_safe = "Поднимает на 1000 studs в небо с ноклипом и фиксирует позицию, ничего не достанет. Пока идёт ТП, фиксация снимается и возвращается потом.",
		p_farm = "Всё телепортом: читает карту в радиусе 5000, телепортирует, жмёт touch + prompt + click и уходит через 40мс.",
		p_tp = "Задачи и оружие попадают в список только при наличии ProximityPrompt или ClickDetector, чтобы ТП не стоял на декоре.",
		p_credits = "Feather Hub, Neko Hub, SantiHub, Exlumiaa, Infinite Yield, SUDO 3.x, переписано в ТП-фарм."
	}
}

local lang = "pt-br"

local function T(k, ...)
	local tbl = LOCALES[lang] or LOCALES["pt-br"]
	local v = tbl[k]
	if v == nil then v = LOCALES["pt-br"][k] end
	if v == nil then v = tostring(k) end
	if select("#", ...) > 0 then
		local ok, r = pcall(string.format, v, ...)
		if ok then return r end
	end
	return v
end

local CFG_FOLDER = "SUDOmonkey"
local CFG_LANG = CFG_FOLDER .. "/lang.txt"

local function saveLang()
	pcall(function()
		if isfolder and not isfolder(CFG_FOLDER) then makefolder(CFG_FOLDER) end
		writefile(CFG_LANG, lang)
	end)
end

local function loadLang()
	local ok, v = pcall(function() return readfile(CFG_LANG) end)
	if ok and type(v) == "string" then
		local clean = v:gsub("%s+", "")
		if LOCALES[clean] then return clean end
	end
	local ok2, id = pcall(function() return sv.LocalizationService.RobloxLocaleId end)
	if ok2 and type(id) == "string" then
		local low = string.lower(id)
		if string.find(low, "pt", 1, true) then return "pt-br" end
		if string.find(low, "es", 1, true) then return "es" end
		if string.find(low, "ru", 1, true) then return "ru" end
		if string.find(low, "en", 1, true) then return "en" end
	end
	return nil
end

local Rayfield
for _, u in ipairs({"https://sirius.menu/rayfield","https://raw.githubusercontent.com/SiriusSoftwareLtd/Rayfield/main/source.lua"}) do
	local ok, r = pcall(function() return loadstring(game:HttpGet(u))() end)
	if ok and type(r) == "table" and r.CreateWindow then Rayfield = r break end
end
if not Rayfield then
	pcall(function() plr:Kick("SUDO-monkey: Rayfield load failed") end)
	return
end

local function notify(text, icon)
	pcall(function()
		Rayfield:Notify({Title = T("brand"), Content = tostring(text), Duration = 4, Image = icon or 4483362458})
	end)
end

local st = {
	speed = false, speedTarget = 90, sprint = false, leap = false, leapPower = 55,
	fly = false, flySpeed = 60, noclip = false, noragdoll = false, infStam = false, antiStun = false,
	antiFling = false, noPlayerCol = false, invis = false, xray = false,
	autoCoin = false, autoStart = false, autoGrab = false, autoEscape = false, escGrab = false,
	autoStun = false, autoHunt = false, autoSkill = false, autoPuzzle = false,
	grabRange = 22, stunRange = 25, huntRange = 90, pzRange = 45,
	coinRange = 5000, coinDelay = 40, safeHeight = 1000, safeSpot = false,
	camLock = false, tracer = false, tags = false, cross = false, watermark = false,
	espPlayers = false, espExit = false, espTask = false, espCoin = false,
	freezeMon = false, antiAfk = true, autoRespawn = false, fullbright = false, fps = false,
	fog = false, spy = false, alvo = "Nenhum"
}

local fn = {}

local function P()
	local c = plr.Character
	if not c then return nil end
	local h = c:FindFirstChildOfClass("Humanoid")
	local r = c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("RootPart") or c.PrimaryPart
	if not h or not r then return nil end
	if h.Health <= 0 then return nil end
	return c, h, r
end

local function rootOf(p)
	local c = p and p.Character
	if not c then return nil end
	return c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("RootPart") or c.PrimaryPart
end

local function dist(a, b)
	if not a or not b then return 99999 end
	return (a.Position - b.Position).Magnitude
end

local function press(key, hold)
	if sv.VirtualInputManager then
		pcall(function()
			sv.VirtualInputManager:SendKeyEvent(true, key, false, false)
			task.wait(hold or 0.05)
			sv.VirtualInputManager:SendKeyEvent(false, key, false, false)
		end)
	elseif keypress then
		pcall(function() keypress(key) end)
	end
end

local function vclick()
	if sv.VirtualInputManager then
		pcall(function()
			local vp = cam.ViewportSize
			local x, y = vp.X / 2, vp.Y / 2
			sv.VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, false, 1)
			task.wait(0.03)
			sv.VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, false, 1)
		end)
	elseif mouse1click then
		pcall(function() mouse1click() end)
	end
end

local function clickAt(pos)
	if not pos then vclick() return end
	pcall(function() cam.CFrame = CFrame.lookAt(cam.CFrame.Position, pos) end)
	task.wait(0.02)
	vclick()
end

local reg = {}
local function scan(kind, words, force)
	local tag = kind .. ":" .. table.concat(words, "|")
	local now = os.clock()
	local hit = reg[tag]
	if hit and not force and now - hit.t < 4 then return hit.list end
	local out = {}
	for _, cont in ipairs({sv.ReplicatedStorage, sv.ReplicatedFirst, workspace}) do
		if cont then
			for _, d in ipairs(cont:GetDescendants()) do
				pcall(function()
					if d.ClassName ~= kind then return end
					local n = string.lower(d.Name)
					for i = 1, #words do
						if words[i] == "" or string.find(n, words[i], 1, true) then
							table.insert(out, d)
							break
						end
					end
				end)
			end
		end
	end
	reg[tag] = {list = out, t = now}
	return out
end

local function fireRemote(words)
	for _, e in ipairs(scan("RemoteEvent", words)) do
		pcall(function() e:FireServer() end)
		pcall(function() e:FireServer(plr) end)
		pcall(function() e:FireServer(plr.Name) end)
	end
end

local promptCool = {}

local function firePrompt(d)
	if not d or not d.Enabled then return end
	local now = os.clock()
	if promptCool[d] and now - promptCool[d] < 0.6 then return end
	promptCool[d] = now
	pcall(function()
		d.MaxActivationDistance = math.max(d.MaxActivationDistance, 80)
		d:InputHoldBegin()
	end)
	task.delay(math.min(d.HoldDuration or 0, 0.1), function()
		pcall(function() d:InputHoldEnd() end)
	end)
end

local function fireOn(part)
	if not part or not part.Parent then return end
	local _, _, r = P()
	if r and firetouchinterest then
		pcall(function()
			firetouchinterest(r, part, 0)
			firetouchinterest(r, part, 1)
		end)
	end
	for _, d in ipairs(part:GetDescendants()) do
		pcall(function()
			if d:IsA("ProximityPrompt") then
				firePrompt(d)
			elseif d:IsA("ClickDetector") then
				if fireclickdetector then fireclickdetector(d) end
			end
		end)
	end
end

local function partOf(d)
	if not d then return nil end
	if d:IsA("BasePart") then return d end
	if d:IsA("Model") then return d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart") end
	if d:IsA("Tool") then return d:FindFirstChild("Handle") or d:FindFirstChildWhichIsA("BasePart") end
	return nil
end

local function hostPart(d)
	local host = d and d.Parent
	if host and host:IsA("BasePart") then return host end
	local anc = d and d.Parent
	if anc and anc:IsA("Attachment") then
		local par = anc.Parent
		if par and par:IsA("BasePart") then return par end
	end
	if host and host:IsA("Model") then return host.PrimaryPart or host:FindFirstChildWhichIsA("BasePart") end
	return nil
end

local function travel(cf, offset)
	local _, _, r = P()
	if not r or not cf then return end
	r.CFrame = cf * CFrame.new(0, offset or 1.6, 0)
	r.AssemblyLinearVelocity = Vector3.zero
end

local function tpPart(part, offset)
	local _, _, r = P()
	if not part or not r then return end
	r.CFrame = part.CFrame * CFrame.new(0, offset or 0, 0)
	r.AssemblyLinearVelocity = Vector3.zero
end

local W_EXIT = {"exit","escape","saida","fuga","exitdoor","door","gate","portal","hatch","elevator"}
local W_WEAPON = {"pipe","wrench","bat","crowbar","taser","hammer","spear","plank","chair","bottle","extinguisher","mop","broom","gun","pistol","weapon","stun"}
local W_COIN = {"coin","moeda","cash","gem","token"}
local W_TASK = {"fuse","fusivel","task","valve","generator","repair","fix","lever","panel","terminal","button","switch","crank","wheel","pipe","wire"}
local W_PUZZLE = {"puzzle","keypad","dial","rotate","sequence","pattern","symbol","code","match","combine"}
local W_SKILL = {"skill","check","timing","sweet","meter","slider","zone","accuracy","hit"}

local world = {}
local function refreshWorld()
	local list, own = {}, plr.Character
	for _, d in ipairs(workspace:GetDescendants()) do
		if d:IsA("BasePart") and not (own and d:IsDescendantOf(own)) then
			list[#list + 1] = d
		end
	end
	world = list
end

local function pick(words, maxd)
	local _, _, r = P()
	if not r then return nil end
	local lim, best, bd, bs = maxd or 5000, nil, maxd or 5000, 0
	for i = 1, #world do
		local d = world[i]
		if d and d.Parent then
			local n = string.lower(d.Name)
			for w = 1, #words do
				if string.find(n, words[w], 1, true) then
					local sc = 1
					if n == words[w] then sc = 4
					elseif string.find(n, words[w], 1, true) == 1 then sc = 2 end
					local dd = dist(r, d)
					if dd <= lim and (sc > bs or (sc == bs and dd < bd)) then
						best, bd, bs = d, dd, sc
					end
					break
				end
			end
		end
	end
	return best, bd
end

local function collect(words, range, cap)
	local _, _, r = P()
	if not r then return {} end
	local out = {}
	for _, d in ipairs(workspace:GetDescendants()) do
		pcall(function()
			local n = string.lower(d.Name)
			local hit = false
			for i = 1, #words do
				if string.find(n, words[i], 1, true) then hit = true break end
			end
			if not hit then return end
			local p = partOf(d)
			if not p or not p.Parent then return end
			local dd = dist(r, p)
			if dd <= range then out[#out + 1] = {p = p, d = dd} end
		end)
	end
	table.sort(out, function(a, b) return a.d < b.d end)
	local flat = {}
	for i = 1, math.min(#out, cap or 200) do flat[i] = out[i].p end
	return flat
end

local function isExitName(n)
	for i = 1, #W_EXIT do
		if string.find(n, W_EXIT[i], 1, true) then return true end
	end
	return false
end

local function collectPrompts(words, range, cap)
	local _, _, r = P()
	if not r then return {} end
	local out, used = {}, {}
	for _, d in ipairs(workspace:GetDescendants()) do
		pcall(function()
			if not d:IsA("ProximityPrompt") and not d:IsA("ClickDetector") then return end
			local host = hostPart(d)
			if not host or not host.Parent then return end
			if used[host] then return end
			local txt = string.lower(host.Name)
			if d:IsA("ProximityPrompt") then
				txt = txt .. " " .. string.lower(tostring(d.ActionText or "")) .. " " .. string.lower(tostring(d.ObjectText or ""))
			end
			local hit = false
			for i = 1, #words do
				if string.find(txt, words[i], 1, true) then hit = true break end
			end
			if not hit then return end
			local dd = dist(r, host)
			if dd > range then return end
			used[host] = true
			out[#out + 1] = {p = host, d = dd}
		end)
	end
	table.sort(out, function(a, b) return a.d < b.d end)
	local flat = {}
	for i = 1, math.min(#out, cap or 100) do flat[i] = out[i].p end
	return flat
end

local function collectTasks()
	local _, _, r = P()
	if not r then return {} end
	local out, used = {}, {}
	for _, d in ipairs(workspace:GetDescendants()) do
		pcall(function()
			if not d:IsA("ProximityPrompt") and not d:IsA("ClickDetector") then return end
			local host = hostPart(d)
			if not host or not host.Parent then return end
			if used[host] then return end
			local hn = string.lower(host.Name)
			if isExitName(hn) then return end
			local txt = hn
			if d:IsA("ProximityPrompt") then
				txt = txt .. " " .. string.lower(tostring(d.ActionText or "")) .. " " .. string.lower(tostring(d.ObjectText or ""))
			end
			local hit = false
			for i = 1, #W_TASK do
				if string.find(txt, W_TASK[i], 1, true) then hit = true break end
			end
			if not hit then return end
			local dd = dist(r, host)
			if dd > 5000 then return end
			used[host] = true
			out[#out + 1] = {p = host, d = dd}
		end)
	end
	table.sort(out, function(a, b) return a.d < b.d end)
	local flat = {}
	for i = 1, #out do flat[i] = out[i].p end
	return flat
end

local function scoreOf(p)
	local c = p.Character
	if not c then return 0 end
	local s = 0
	local n = string.lower(c.Name)
	for _, w in ipairs({"monster","hunter","beast","creature","monstro"}) do
		if string.find(n, w, 1, true) then s = s + 10 end
	end
	for _, t in ipairs({"Monster","monster","Hunter","IsMonster"}) do
		if sv.CollectionService:HasTag(c, t) then s = s + 8 end
	end
	for _, a in ipairs({"Monster","IsMonster","Role","role"}) do
		local v = p:GetAttribute(a)
		if v == true then s = s + 8 end
		if type(v) == "string" and string.find(string.lower(v), "mon") then s = s + 8 end
	end
	local r = rootOf(p)
	if r then
		local sz = r.Size
		if sz.Y > 3.2 or sz.X > 3.2 then s = s + 4 end
	end
	if p.Team then
		local tn = string.lower(p.Team.Name)
		if string.find(tn, "mon") or string.find(tn, "hunt") then s = s + 7 end
	end
	return s
end

local function isMonster(p)
	return scoreOf(p) >= 3
end

local function topMonster()
	local best, bs = nil, 0
	for _, p in ipairs(sv.Players:GetPlayers()) do
		if p ~= plr then
			local s = scoreOf(p)
			if s > bs then best, bs = p, s end
		end
	end
	if bs >= 3 then return best end
	return nil
end

local function nearestMonster(range)
	local _, _, r = P()
	if not r then return nil end
	local best, bd = nil, range
	for _, p in ipairs(sv.Players:GetPlayers()) do
		if p ~= plr and isMonster(p) then
			local tr = rootOf(p)
			if tr then
				local dd = dist(r, tr)
				if dd < bd then best, bd = p, dd end
			end
		end
	end
	return best, bd
end

local function nearMonkey(range)
	local _, _, r = P()
	if not r then return nil end
	local best, bd = nil, range
	for _, p in ipairs(sv.Players:GetPlayers()) do
		if p ~= plr and not isMonster(p) then
			local tr = rootOf(p)
			if tr then
				local dd = dist(r, tr)
				if dd < bd then best, bd = p, dd end
			end
		end
	end
	return best, bd
end

local function grabbed()
	local c, h, r = P()
	if h and h.PlatformStand and not st.fly then return true end
	if r and r.Anchored and not st.fly then return true end
	if c then
		for _, t in ipairs({"Grab","Grabbed","Caught","Struggle","Held"}) do
			if sv.CollectionService:HasTag(c, t) then return true end
		end
	end
	return false
end

local stamLock = {}
fn.stamLock = function()
	stamLock = {}
	local c = plr.Character
	if not c then return end
	for _, d in ipairs(c:GetDescendants()) do
		if d:IsA("NumberValue") and string.find(string.lower(d.Name), "stam") then
			local cap = d.Value
			local par = d.Parent
			if par then
				for _, s in ipairs(par:GetChildren()) do
					if s:IsA("NumberValue") and string.find(string.lower(s.Name), "max") then cap = s.Value end
				end
			end
			table.insert(stamLock, {d, cap})
		end
	end
end

fn.flySet = function(on)
	local _, h, r = P()
	if not r then st.fly = on return end
	if on then
		if not r:FindFirstChild("SUDO_FLY") then
			local b = Instance.new("BodyVelocity")
			b.Name = "SUDO_FLY"
			b.MaxForce = Vector3.new(1e5, 1e5, 1e5)
			b.Velocity = Vector3.zero
			b.Parent = r
		end
		h.PlatformStand = true
	else
		local b = r:FindFirstChild("SUDO_FLY")
		if b then b:Destroy() end
		h.PlatformStand = false
	end
end

fn.speedSet = function(on)
	st.speed = on
	local _, h = P()
	if h then h.WalkSpeed = on and st.speedTarget or 16 end
end

-- noclip no estilo Infinite Yield: guarda as partes e restaura a colisão ao desligar
local noclipCon = nil
local noclipParts = {}
fn.noclipSet = function(on)
	st.noclip = on
	if on then
		if noclipCon then return end
		noclipCon = sv.RunService.Stepped:Connect(function()
			local c = plr.Character
			if not c then return end
			for _, p in ipairs(c:GetDescendants()) do
				if p:IsA("BasePart") and p.CanCollide and p.Name ~= "SUDO_FLY" then
					p.CanCollide = false
					noclipParts[p] = true
				end
			end
		end)
	else
		if noclipCon then
			noclipCon:Disconnect()
			noclipCon = nil
		end
		for p in pairs(noclipParts) do
			if p.Parent then pcall(function() p.CanCollide = true end) end
		end
		table.clear(noclipParts)
	end
end

-- anti-afk no estilo Infinite Yield: derruba os Idled do jogo e clica por VirtualInputManager
local antiCon = nil
fn.antiAfkSet = function(on)
	st.antiAfk = on
	if on then
		if getconnections then
			pcall(function()
				for _, c in ipairs(getconnections(plr.Idled)) do
					pcall(function() c:Disable() end)
					pcall(function() c:Disconnect() end)
				end
			end)
		end
		if antiCon then antiCon:Disconnect() end
		antiCon = plr.Idled:Connect(function()
			local vim = Instance.new("VirtualInputManager")
			pcall(function()
				vim:SendMouseButtonEvent(0, 0, 0, true, game, 0)
				vim:SendMouseButtonEvent(0, 0, 0, false, game, 0)
			end)
			pcall(function() vim:Destroy() end)
			if sv.VirtualUser then
				pcall(function()
					sv.VirtualUser:CaptureController()
					sv.VirtualUser:ClickButton2(Vector2.new())
				end)
			end
			press(Enum.KeyCode.Space)
		end)
	else
		if antiCon then
			antiCon:Disconnect()
			antiCon = nil
		end
	end
end

-- invisible: método de clone do Infinite Yield (AmokahFox)
fn.invisSet = function(on)
	st.invis = on
	if on then
		if fn.invisClone then return end
		local c, _, r = P()
		if not c or not r then st.invis = false return end
		c.Archivable = true
		local clone = c:Clone()
		for _, d in ipairs(clone:GetDescendants()) do
			if d:IsA("BasePart") then
				d.CanCollide = false
				d.Transparency = (d.Name == "HumanoidRootPart") and 1 or 0.5
			elseif d:IsA("Decal") then
				d.Transparency = 1
			end
		end
		clone.Name = "SUDO_INVIS"
		clone.Parent = workspace
		local cr = clone:FindFirstChild("HumanoidRootPart")
		if cr then cr.CFrame = r.CFrame end
		fn.invisClone = clone
		fn.invisOrig = c
		c.Parent = sv.Lighting
		plr.Character = clone
		notify(T("n_invis"))
	else
		local clone, orig = fn.invisClone, fn.invisOrig
		if clone and orig then
			local cr = clone:FindFirstChild("HumanoidRootPart")
			local orr = orig:FindFirstChild("HumanoidRootPart")
			if cr and orr then orr.CFrame = cr.CFrame end
			orig.Parent = workspace
			plr.Character = orig
			pcall(function() clone:Destroy() end)
		end
		fn.invisClone, fn.invisOrig = nil, nil
		notify(T("n_visible"))
	end
end

fn.xraySet = function(on)
	st.xray = on
	fn.xrayParts = fn.xrayParts or {}
	if on then
		for _, d in ipairs(workspace:GetDescendants()) do
			pcall(function()
				if d:IsA("BasePart") then
					fn.xrayParts[d] = d.LocalTransparencyModifier
					d.LocalTransparencyModifier = 0.55
				end
			end)
		end
	else
		for p, v in pairs(fn.xrayParts) do
			if p.Parent then pcall(function() p.LocalTransparencyModifier = v end) end
		end
		table.clear(fn.xrayParts)
	end
end

fn.safeGo = function()
	local _, h, r = P()
	if not r then notify(T("n_no_safe")) return end
	fn.safeCF = CFrame.new(r.Position + Vector3.new(0, st.safeHeight, 0))
	fn.noclipSet(true)
	if ui and ui.noclip then pcall(function() ui.noclip:Set(true) end) end
	r.CFrame = fn.safeCF
	r.AssemblyLinearVelocity = Vector3.zero
	notify(T("n_safe"), 6035047409)
end

fn.safeSet = function(on)
	st.safeSpot = on
	if on then
		fn.safeGo()
	else
		fn.safeCF = nil
	end
end

fn.safeSave = function()
	local _, _, r = P()
	if r then
		fn.safeSaved = CFrame.new(r.Position)
		notify(T("n_safe_saved"))
	end
end

fn.safeBack = function()
	if fn.safeSaved then travel(fn.safeSaved, 0) notify(T("n_returning")) else notify(T("n_nothing_saved")) end
end

fn.busy = false
fn.coinBusy = false

fn.coinRun = function(once)
	if fn.coinBusy then return end
	fn.coinBusy = true
	fn.busy = true
	task.spawn(function()
		repeat
			local list = collect(W_COIN, st.coinRange, 150)
			for _, p in ipairs(list) do
				if stop then break end
				if not once and not st.autoCoin then break end
				if p and p.Parent then
					local _, _, r = P()
					if not r then break end
					r.CFrame = p.CFrame
					r.AssemblyLinearVelocity = Vector3.zero
					fireOn(p)
					task.wait(st.coinDelay / 1000)
				end
			end
			if #list == 0 then task.wait(0.15) end
		until stop or (not once and not st.autoCoin)
		fn.coinBusy = false
		fn.busy = false
	end)
end

fn.wBusy = false

fn.weaponRun = function()
	if fn.wBusy then return end
	fn.wBusy = true
	fn.busy = true
	task.spawn(function()
		local total, pass = 0, 0
		while not stop and pass < 10 do
			pass = pass + 1
			local list = collect(W_WEAPON, 5000, 40)
			if #list == 0 then break end
			for _, p in ipairs(list) do
				if stop then break end
				if p and p.Parent then
					local _, _, r = P()
					if not r then break end
					r.CFrame = p.CFrame + Vector3.new(0, 1, 0)
					r.AssemblyLinearVelocity = Vector3.zero
					fireOn(p)
					clickAt(p.Position)
					total = total + 1
					task.wait(0.06)
				end
			end
			task.wait(0.15)
		end
		fn.wBusy = false
		fn.busy = false
		notify(T("n_weapons_done", total))
	end)
end

fn.tBusy = false
fn.tStop = false

fn.taskRun = function()
	if fn.tBusy then
		fn.tStop = true
		notify(T("n_stopped"))
		return
	end
	fn.tBusy = true
	fn.tStop = false
	fn.busy = true
	task.spawn(function()
		local total, pass = 0, 0
		while not stop and not fn.tStop and pass < 10 do
			pass = pass + 1
			local list = collectTasks()
			if #list == 0 then break end
			for _, p in ipairs(list) do
				if stop or fn.tStop then break end
				if p and p.Parent then
					local _, _, r = P()
					if not r then break end
					r.CFrame = p.CFrame + Vector3.new(0, 2, 0)
					r.AssemblyLinearVelocity = Vector3.zero
					fireOn(p)
					fireRemote({"task","fuse","interact","start","repair","use"})
					total = total + 1
					task.wait(0.15)
				end
			end
			task.wait(0.2)
		end
		fn.tBusy = false
		fn.busy = false
		notify(T("n_tasks_done", total))
	end)
end

-- AUTO WIN: faz as tarefas e depois abre a saída (padrão SantiHub)
fn.autoWin = function()
	task.spawn(function()
		notify(T("n_win"), 6031099776)
		if not fn.tBusy then fn.taskRun() end
		local guard = 0
		while fn.tBusy and not stop and guard < 600 do
			guard = guard + 1
			task.wait(0.2)
		end
		notify(T("n_win_exit"), 6034684930)
		for _ = 1, 8 do
			if stop then break end
			local e = pick(W_EXIT, 5000)
			if e then
				travel(e.CFrame)
				fireOn(e)
				clickAt(e.Position)
				fireRemote({"escape","exit","door","gate","open","leave","finish","win"})
			end
			task.wait(0.4)
		end
	end)
end

-- skill check: procura GUI de skill no PlayerGui e clica (padrão Neko)
fn.skillCheck = function()
	local pg = plr:FindFirstChild("PlayerGui")
	if not pg then return end
	for _, g in ipairs(pg:GetChildren()) do
		if g:IsA("ScreenGui") and g.Enabled and not string.find(string.lower(g.Name), "sudo") then
			for _, d in ipairs(g:GetDescendants()) do
				pcall(function()
					if not d:IsA("GuiObject") or not d.Visible then return end
					local n = string.lower(d.Name)
					for i = 1, #W_SKILL do
						if string.find(n, W_SKILL[i], 1, true) then
							press(Enum.KeyCode.Space, 0.02)
							vclick()
							return
						end
					end
				end)
			end
		end
	end
end

fn.puzzleRun = function()
	local list = collectPrompts(W_PUZZLE, st.pzRange, 12)
	for _, p in ipairs(list) do
		if stop or not st.autoPuzzle then break end
		if p and p.Parent then
			tpPart(p, 2)
			fireOn(p)
			clickAt(p.Position)
			task.wait(0.2)
		end
	end
end

fn.daily = function()
	fireRemote({"daily","login","claim","reward","gift","group"})
	for _, p in ipairs(collectPrompts({"daily","login","claim","reward","gift"}, 5000, 10)) do
		fireOn(p)
	end
	notify(T("n_daily"), 6031099776)
end

local seen, tags, draws = {}, {}, {}

local function hostOf(inst)
	if inst:IsA("Model") then
		return inst:FindFirstChild("HumanoidRootPart") or inst:FindFirstChild("RootPart") or inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart")
	end
	return inst
end

local function mark(inst, col, txt)
	if not inst or not inst.Parent then return end
	if not seen[inst] then
		local h = Instance.new("Highlight")
		h.Name = "SUDO_ESP"
		h.FillColor = col
		h.OutlineColor = col
		h.FillTransparency = 0.55
		h.OutlineTransparency = 0.1
		h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		h.Parent = inst
		seen[inst] = true
	end
	if st.tags and not tags[inst] then
		local host = hostOf(inst)
		if host then
			local bb = Instance.new("BillboardGui")
			bb.Name = "SUDO_TAG"
			bb.Size = UDim2.fromOffset(150, 24)
			bb.AlwaysOnTop = true
			bb.MaxDistance = 5000
			bb.StudsOffset = Vector3.new(0, 2.6, 0)
			bb.Adornee = host
			local tl = Instance.new("TextLabel")
			tl.Size = UDim2.fromScale(1, 1)
			tl.BackgroundTransparency = 1
			tl.Font = Enum.Font.GothamBold
			tl.TextSize = 12
			tl.TextColor3 = col
			tl.TextStrokeTransparency = 0.35
			tl.Text = txt or "?"
			tl.Parent = bb
			bb.Parent = host
			tags[inst] = tl
		end
	end
	if st.tracer and not draws[inst] and Drawing then
		pcall(function()
			local l = Drawing.new("Line")
			l.Thickness = 1
			l.Color = col
			l.Transparency = 0.7
			l.Visible = false
			draws[inst] = l
		end)
	end
end

local function clearESP()
	for inst in pairs(seen) do
		if inst and inst.Parent then
			local h = inst:FindFirstChild("SUDO_ESP")
			if h then h:Destroy() end
			local host = hostOf(inst)
			if host then
				local b = host:FindFirstChild("SUDO_TAG")
				if b then b:Destroy() end
			end
		end
	end
	for _, l in pairs(draws) do
		pcall(function() l:Remove() end)
	end
	seen, tags, draws = {}, {}, {}
end

local function buildESP()
	for _, p in ipairs(sv.Players:GetPlayers()) do
		if p ~= plr and p.Character and st.espPlayers then
			if isMonster(p) then
				mark(p.Character, Color3.fromRGB(255, 60, 60), T("tag_monster"))
			else
				mark(p.Character, Color3.fromRGB(80, 255, 130), p.Name)
			end
		end
	end
	if st.espExit then
		local e = pick(W_EXIT, 5000)
		if e then mark(e, Color3.fromRGB(255, 220, 0), T("tag_exit")) end
	end
	if st.espTask then
		for _, t in ipairs(collectTasks()) do
			mark(t, Color3.fromRGB(200, 120, 255), T("tag_task"))
		end
	end
	if st.espCoin or st.autoCoin then
		for _, c in ipairs(collect(W_COIN, st.coinRange, 80)) do
			mark(c, Color3.fromRGB(255, 190, 40), T("tag_coin"))
		end
	end
end

fn.bindChar = function(c)
	local h = c:FindFirstChildOfClass("Humanoid")
	if h then
		keep(h.StateChanged:Connect(function(_, ns)
			if ns == Enum.HumanoidStateType.Jumping and st.leap then
				local r = c:FindFirstChild("HumanoidRootPart")
				if r then r.AssemblyLinearVelocity = r.AssemblyLinearVelocity + Vector3.new(0, st.leapPower, 0) end
			end
		end))
		keep(h.Died:Connect(function()
			if fn.invisClone then
				fn.invisClone, fn.invisOrig = nil, nil
				st.invis = false
				if ui.invis then pcall(function() ui.invis:Set(false) end) end
			end
			if not st.autoRespawn then return end
			task.delay(3, function()
				if not st.autoRespawn or stop then return end
				fireRemote({"respawn","replay","play","ready","start"})
				press(Enum.KeyCode.Space)
			end)
		end))
	end
	if st.infStam then task.delay(0.8, fn.stamLock) end
	if st.fly then task.delay(0.5, function() fn.flySet(true) end) end
	if st.noclip then task.delay(0.4, function() fn.noclipSet(true) end) end
	if st.safeSpot then task.delay(1.2, function() if st.safeSpot then fn.safeGo() end end) end
end

local spyGui, spyBox, spyLog = nil, nil, {}

local function ser(v, d)
	d = d or 0
	if d > 1 then return ".." end
	local t = typeof(v)
	if t == "Instance" then
		local ok, n = pcall(function() return v:GetFullName() end)
		return ok and n or "inst"
	end
	if t == "table" then
		local out = {}
		for i = 1, math.min(#v, 6) do out[#out + 1] = ser(v[i], d + 1) end
		return "{" .. table.concat(out, ",") .. "}"
	end
	if t == "string" then return '"' .. v .. '"' end
	return tostring(v)
end

local function spyAdd(name, args)
	local line = name .. "(" .. ser(args) .. ")"
	table.insert(spyLog, line)
	if #spyLog > 300 then table.remove(spyLog, 1) end
	if spyBox and spyBox.Parent then
		local l = Instance.new("TextLabel")
		l.Size = UDim2.new(1, 0, 0, 18)
		l.BackgroundTransparency = 1
		l.Font = Enum.Font.Code
		l.TextSize = 12
		l.TextXAlignment = Enum.TextXAlignment.Left
		l.TextColor3 = Color3.fromRGB(180, 255, 190)
		l.Text = line
		l.Parent = spyBox
		spyBox.CanvasSize = UDim2.new(0, 0, 0, #spyBox:GetChildren() * 18)
		spyBox.CanvasPosition = Vector2.new(0, math.max(0, spyBox.AbsoluteCanvasSize.Y - spyBox.AbsoluteSize.Y))
	end
end

fn.spyGui = function()
	if spyGui and spyGui.Parent then
		spyGui.Enabled = not spyGui.Enabled
		return
	end
	local pg = plr:FindFirstChild("PlayerGui")
	if not pg then return end
	spyGui = Instance.new("ScreenGui")
	spyGui.Name = "SUDO_SPY"
	spyGui.ResetOnSpawn = false
	spyGui.DisplayOrder = 40
	spyGui.Parent = pg
	local main = Instance.new("Frame")
	main.Size = UDim2.fromOffset(420, 300)
	main.Position = UDim2.new(0, 20, 0, 120)
	main.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
	main.BorderSizePixel = 0
	main.Active = true
	main.Draggable = true
	main.Parent = spyGui
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0, 28)
	title.BackgroundColor3 = Color3.fromRGB(40, 40, 52)
	title.BorderSizePixel = 0
	title.Font = Enum.Font.GothamBold
	title.TextSize = 13
	title.TextColor3 = Color3.fromRGB(230, 230, 255)
	title.Text = T("spy_title")
	title.Parent = main
	spyBox = Instance.new("ScrollingFrame")
	spyBox.Size = UDim2.new(1, -10, 1, -70)
	spyBox.Position = UDim2.new(0, 5, 0, 32)
	spyBox.BackgroundTransparency = 1
	spyBox.BorderSizePixel = 0
	spyBox.ScrollBarThickness = 4
	spyBox.Parent = main
	local bar = Instance.new("Frame")
	bar.Size = UDim2.new(1, -10, 0, 26)
	bar.Position = UDim2.new(0, 5, 1, -32)
	bar.BackgroundTransparency = 1
	bar.Parent = main
	local function mkBtn(txt, x, cb)
		local b = Instance.new("TextButton")
		b.Size = UDim2.fromOffset(96, 24)
		b.Position = UDim2.fromOffset(x, 0)
		b.BackgroundColor3 = Color3.fromRGB(55, 55, 72)
		b.BorderSizePixel = 0
		b.Font = Enum.Font.GothamBold
		b.TextSize = 12
		b.TextColor3 = Color3.fromRGB(240, 240, 255)
		b.Text = txt
		b.Parent = bar
		b.MouseButton1Click:Connect(cb)
	end
	mkBtn(T("spy_copy"), 0, function()
		if setclipboard then setclipboard(table.concat(spyLog, "\n")) notify(T("log_copied")) end
	end)
	mkBtn(T("spy_clear"), 104, function()
		spyLog = {}
		if spyBox then spyBox:ClearAllChildren() end
	end)
	mkBtn(T("spy_list"), 208, function()
		spyLog = {}
		if spyBox then spyBox:ClearAllChildren() end
		for _, e in ipairs(scan("RemoteEvent", {""}, true)) do spyAdd("EVENT " .. e:GetFullName(), {}) end
	end)
end

local hooked = false
fn.spyHook = function()
	if hooked then return end
	local ok = pcall(function()
		local old
		old = hookmetamethod(game, "__namecall", function(self, ...)
			local a = table.pack(...)
			local m = getnamecallmethod and getnamecallmethod()
			if st.spy and (m == "FireServer" or m == "InvokeServer") then
				pcall(function()
					if typeof(self) == "Instance" and (self:IsA("RemoteEvent") or self:IsA("RemoteFunction")) then
						spyAdd(self:GetFullName(), a)
					end
				end)
			end
			return old(self, ...)
		end)
	end)
	hooked = ok
	if not ok then notify(T("n_spy_nohook")) end
end

fn.crossSet = function(on)
	st.cross = on
	local pg = plr:FindFirstChild("PlayerGui")
	if on and pg and not fn.crossGui then
		local g = Instance.new("ScreenGui")
		g.Name = "SUDO_CROSS"
		g.IgnoreGuiInset = true
		g.DisplayOrder = 20
		g.Parent = pg
		local f = Instance.new("Frame")
		f.Size = UDim2.fromOffset(5, 5)
		f.Position = UDim2.fromScale(0.5, 0.5)
		f.AnchorPoint = Vector2.new(0.5, 0.5)
		f.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		f.Parent = g
		fn.crossGui = g
	elseif not on and fn.crossGui then
		fn.crossGui:Destroy()
		fn.crossGui = nil
	end
end

fn.watermarkSet = function(on)
	st.watermark = on
	local pg = plr:FindFirstChild("PlayerGui")
	if on and pg and not fn.wmGui then
		local g = Instance.new("ScreenGui")
		g.Name = "SUDO_WM"
		g.ResetOnSpawn = false
		g.DisplayOrder = 30
		g.Parent = pg
		local f = Instance.new("TextLabel")
		f.Size = UDim2.fromOffset(220, 26)
		f.Position = UDim2.new(0, 14, 0, 14)
		f.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
		f.BackgroundTransparency = 0.25
		f.BorderSizePixel = 0
		f.Font = Enum.Font.GothamBold
		f.TextSize = 12
		f.TextColor3 = Color3.fromRGB(190, 220, 255)
		f.Text = "SUDO-monkey v" .. VERSION
		f.Parent = g
		fn.wmGui = g
	elseif not on and fn.wmGui then
		fn.wmGui:Destroy()
		fn.wmGui = nil
	end
end

local Window
local ui = {}
local buildUI
local rebuild

local function mkDrop(tab, cfg)
	local ok, d = pcall(function() return tab:CreateDropdown(cfg) end)
	if ok and d then return d end
	local c2 = {}
	for k, v in pairs(cfg) do c2[k] = v end
	c2.CurrentOption = type(cfg.CurrentOption) == "table" and cfg.CurrentOption[1] or cfg.CurrentOption
	local ok2, d2 = pcall(function() return tab:CreateDropdown(c2) end)
	if ok2 then return d2 end
	return nil
end

local function setMany(list, value)
	for _, k in ipairs(list) do
		if ui[k] then pcall(function() ui[k]:Set(value) end) end
	end
end

local function destroyHub()
	if Window then pcall(function() Window:Destroy() end) Window = nil end
	local pg = plr:FindFirstChild("PlayerGui")
	if pg then
		for _, g in ipairs(pg:GetChildren()) do
			if string.find(string.lower(g.Name), "rayfield", 1, true) then
				pcall(function() g:Destroy() end)
			end
		end
	end
	ui = {}
end

fn.applyState = function()
	local _, h = P()
	if h then h.WalkSpeed = st.speed and st.speedTarget or 16 end
	if st.fly then fn.flySet(true) end
	if st.infStam then fn.stamLock() end
	if st.noclip then fn.noclipSet(true) end
	if st.antiAfk then fn.antiAfkSet(true) end
	fn.crossSet(st.cross)
	fn.watermarkSet(st.watermark)
	clearESP()
	buildESP()
end

buildUI = function()
	Window = Rayfield:CreateWindow({
		Name = T("brand"),
		LoadingTitle = T("brand"),
		LoadingSubtitle = T("loading_sub") .. " | v" .. VERSION,
		Theme = "Amethyst",
		ConfigurationSaving = {Enabled = true, FolderName = "SUDOmonkey", FileName = "perfil"},
		KeySystem = false
	})

	local tHome = Window:CreateTab(T("tab_home"), 4483362458)
	local tMove = Window:CreateTab(T("tab_move"), 6023426926)
	local tApe = Window:CreateTab(T("tab_bot"), 6031099776)
	local tVis = Window:CreateTab(T("tab_visual"), 6035047409)
	local tTp = Window:CreateTab(T("tab_tp"), 6035047409)
	local tX = Window:CreateTab(T("tab_extra"), 4483362458)

	tHome:CreateSection(T("sec_base"))
	ui.antiafk = tHome:CreateToggle({Name = T("t_antiafk"), CurrentValue = st.antiAfk, Flag = "antiafk", Callback = function(v) fn.antiAfkSet(v) end})
	ui.respawn = tHome:CreateToggle({Name = T("t_respawn"), CurrentValue = st.autoRespawn, Flag = "respawn", Callback = function(v) st.autoRespawn = v end})
	ui.bright = tHome:CreateToggle({Name = T("t_bright"), CurrentValue = st.fullbright, Flag = "bright", Callback = function(v)
		st.fullbright = v
		local L = sv.Lighting
		if v then
			fn.lb = {L.Brightness, L.ClockTime, L.FogEnd, L.Ambient, L.GlobalShadows, L.OutdoorAmbient}
			L.Brightness = 2
			L.ClockTime = 14
			L.FogEnd = 1e5
			L.GlobalShadows = false
			L.Ambient = Color3.fromRGB(160, 160, 160)
			L.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
		elseif fn.lb then
			L.Brightness = fn.lb[1]
			L.ClockTime = fn.lb[2]
			L.FogEnd = fn.lb[3]
			L.Ambient = fn.lb[4]
			L.GlobalShadows = fn.lb[5]
			L.OutdoorAmbient = fn.lb[6]
		end
	end})
	ui.noclip = tHome:CreateToggle({Name = T("t_noclip"), CurrentValue = st.noclip, Flag = "noclip", Callback = function(v) fn.noclipSet(v) end})

	tHome:CreateSection(T("sec_presets"))
	tHome:CreateButton({Name = T("b_preset_farm"), Callback = function()
		setMany({"coin","antiafk","spd","espc"}, true)
		notify(T("n_preset_farm"), 6031099776)
	end})
	tHome:CreateButton({Name = T("b_preset_ghost"), Callback = function()
		setMany({"noclip","antiafk","stam","rag","invis"}, true)
		if ui.safe then pcall(function() ui.safe:Set(true) end) end
		notify(T("n_preset_ghost"), 6035047409)
	end})
	tHome:CreateButton({Name = T("b_off_all"), Callback = function()
		for _, o in pairs(ui) do pcall(function() o:Set(false) end) end
		st.safeSpot = false
		fn.safeCF = nil
		notify(T("n_all_off"))
	end})

	tMove:CreateSection(T("sec_move"))
	ui.spd = tMove:CreateToggle({Name = T("t_speed"), CurrentValue = st.speed, Flag = "spd", Callback = function(v) fn.speedSet(v) end})
	tMove:CreateSlider({Name = T("s_speed"), Range = {20, 400}, Increment = 10, Suffix = " st", CurrentValue = st.speedTarget, Flag = "spdv", Callback = function(v)
		st.speedTarget = v
		local _, h = P()
		if h and st.speed then h.WalkSpeed = v end
	end})
	ui.sprint = tMove:CreateToggle({Name = T("t_sprint"), CurrentValue = st.sprint, Flag = "sprint", Callback = function(v) st.sprint = v end})
	ui.leap = tMove:CreateToggle({Name = T("t_leap"), CurrentValue = st.leap, Flag = "leap", Callback = function(v) st.leap = v end})
	tMove:CreateSlider({Name = T("s_leap"), Range = {20, 200}, Increment = 5, Suffix = " f", CurrentValue = st.leapPower, Flag = "leapv", Callback = function(v) st.leapPower = v end})
	ui.stam = tMove:CreateToggle({Name = T("t_stam"), CurrentValue = st.infStam, Flag = "stam", Callback = function(v)
		st.infStam = v
		if v then fn.stamLock() end
	end})
	ui.rag = tMove:CreateToggle({Name = T("t_rag"), CurrentValue = st.noragdoll, Flag = "rag", Callback = function(v) st.noragdoll = v end})
	ui.astun = tMove:CreateToggle({Name = T("t_antistun"), CurrentValue = st.antiStun, Flag = "astun", Callback = function(v) st.antiStun = v end})
	ui.fling = tMove:CreateToggle({Name = T("t_antiFling"), CurrentValue = st.antiFling, Flag = "fling", Callback = function(v) st.antiFling = v end})
	ui.nocol = tMove:CreateToggle({Name = T("t_noPlayerCol"), CurrentValue = st.noPlayerCol, Flag = "nocol", Callback = function(v)
		st.noPlayerCol = v
		local c = plr.Character
		if c then
			for _, d in ipairs(c:GetDescendants()) do
				pcall(function() if d:IsA("BasePart") then d.CanCollide = not v end end)
			end
		end
	end})
	ui.fly = tMove:CreateToggle({Name = T("t_fly"), CurrentValue = st.fly, Flag = "fly", Callback = function(v) fn.flySet(v) end})
	tMove:CreateSlider({Name = T("s_fly"), Range = {20, 300}, Increment = 5, Suffix = " f", CurrentValue = st.flySpeed, Flag = "flyv", Callback = function(v) st.flySpeed = v end})
	tMove:CreateButton({Name = T("b_reset_char"), Callback = function()
		local _, h = P()
		if h then h.Health = 0 end
	end})

	tMove:CreateSection(T("sec_stealth"))
	ui.invis = tMove:CreateToggle({Name = T("t_invis"), CurrentValue = st.invis, Flag = "invis", Callback = function(v) fn.invisSet(v) end})
	ui.xray = tMove:CreateToggle({Name = T("t_xray"), CurrentValue = st.xray, Flag = "xray", Callback = function(v) fn.xraySet(v) end})

	tApe:CreateSection(T("sec_win"))
	tApe:CreateButton({Name = T("b_win"), Callback = function() fn.autoWin() end})
	ui.esc = tApe:CreateToggle({Name = T("t_esc"), CurrentValue = st.autoEscape, Flag = "esc", Callback = function(v) st.autoEscape = v end})
	ui.escgrab = tApe:CreateToggle({Name = T("t_escgrab"), CurrentValue = st.escGrab, Flag = "escgrab", Callback = function(v) st.escGrab = v end})
	tApe:CreateButton({Name = T("b_daily"), Callback = function() fn.daily() end})

	tApe:CreateSection(T("sec_farm"))
	tApe:CreateParagraph({Title = T("brand"), Content = T("p_farm")})
	ui.coin = tApe:CreateToggle({Name = T("t_coin"), CurrentValue = st.autoCoin, Flag = "coin", Callback = function(v)
		st.autoCoin = v
		if v then fn.coinRun(false) end
	end})
	tApe:CreateSlider({Name = T("s_coinR"), Range = {200, 5000}, Increment = 100, Suffix = " st", CurrentValue = st.coinRange, Flag = "coinr", Callback = function(v) st.coinRange = v end})
	tApe:CreateSlider({Name = T("s_coinD"), Range = {10, 200}, Increment = 5, Suffix = " ms", CurrentValue = st.coinDelay, Flag = "coind", Callback = function(v) st.coinDelay = v end})
	tApe:CreateButton({Name = T("b_collect_all"), Callback = function()
		fn.coinRun(true)
		notify(T("n_coin_done"), 6031099776)
	end})
	tApe:CreateButton({Name = T("t_task"), Callback = function() fn.taskRun() end})
	ui.start = tApe:CreateToggle({Name = T("t_start"), CurrentValue = st.autoStart, Flag = "start", Callback = function(v) st.autoStart = v end})
	ui.skill = tApe:CreateToggle({Name = T("t_skill"), CurrentValue = st.autoSkill, Flag = "skill", Callback = function(v) st.autoSkill = v end})
	ui.puzzle = tApe:CreateToggle({Name = T("t_puzzle"), CurrentValue = st.autoPuzzle, Flag = "puzzle", Callback = function(v) st.autoPuzzle = v end})
	tApe:CreateSlider({Name = T("s_pz"), Range = {10, 150}, Increment = 5, Suffix = " st", CurrentValue = st.pzRange, Flag = "pzr", Callback = function(v) st.pzRange = v end})

	tApe:CreateSection(T("sec_grab"))
	ui.grab = tApe:CreateToggle({Name = T("t_grab"), CurrentValue = st.autoGrab, Flag = "grab", Callback = function(v) st.autoGrab = v end})
	tApe:CreateSlider({Name = T("s_grab"), Range = {8, 80}, Increment = 2, Suffix = " st", CurrentValue = st.grabRange, Flag = "grange", Callback = function(v) st.grabRange = v end})
	tApe:CreateButton({Name = "Grab manual", Callback = function()
		local p = nearMonkey(st.grabRange)
		if p then
			local tr = rootOf(p)
			if tr then
				tpPart(tr)
				fireOn(tr)
				clickAt(tr.Position)
				fireRemote({"grab","catch","snatch","attack","hit"})
			end
			notify(T("n_grab", p.Name))
		else
			notify(T("n_no_reach"))
		end
	end})

	tApe:CreateSection(T("sec_auto"))
	ui.hunt = tApe:CreateToggle({Name = T("t_hunt"), CurrentValue = st.autoHunt, Flag = "hunt", Callback = function(v) st.autoHunt = v end})
	tApe:CreateSlider({Name = T("s_hunt"), Range = {20, 400}, Increment = 10, Suffix = " st", CurrentValue = st.huntRange, Flag = "huntr", Callback = function(v) st.huntRange = v end})
	ui.stun = tApe:CreateToggle({Name = T("t_stun"), CurrentValue = st.autoStun, Flag = "stun", Callback = function(v) st.autoStun = v end})
	tApe:CreateSlider({Name = T("s_stun"), Range = {8, 80}, Increment = 2, Suffix = " st", CurrentValue = st.stunRange, Flag = "stunr", Callback = function(v) st.stunRange = v end})

	tVis:CreateSection(T("sec_esp"))
	ui.espp = tVis:CreateToggle({Name = T("t_espp"), CurrentValue = st.espPlayers, Flag = "espp", Callback = function(v) st.espPlayers = v clearESP() buildESP() end})
	ui.espe = tVis:CreateToggle({Name = T("t_espe"), CurrentValue = st.espExit, Flag = "espe", Callback = function(v) st.espExit = v clearESP() buildESP() end})
	ui.espt = tVis:CreateToggle({Name = T("t_espt"), CurrentValue = st.espTask, Flag = "espt", Callback = function(v) st.espTask = v clearESP() buildESP() end})
	ui.espc = tVis:CreateToggle({Name = T("t_espc"), CurrentValue = st.espCoin, Flag = "espc", Callback = function(v) st.espCoin = v clearESP() buildESP() end})
	ui.tags = tVis:CreateToggle({Name = T("t_tags"), CurrentValue = st.tags, Flag = "tags", Callback = function(v) st.tags = v clearESP() buildESP() end})
	ui.tracer = tVis:CreateToggle({Name = T("t_tracer"), CurrentValue = st.tracer, Flag = "tracer", Callback = function(v) st.tracer = v clearESP() buildESP() end})
	ui.freeze = tVis:CreateToggle({Name = T("t_freeze"), CurrentValue = st.freezeMon, Flag = "freeze", Callback = function(v) st.freezeMon = v end})
	tVis:CreateButton({Name = T("b_clear_esp"), Callback = function()
		clearESP()
		notify(T("n_esp_cleared"))
	end})

	tVis:CreateSection(T("sec_cam"))
	ui.cam = tVis:CreateToggle({Name = T("t_cam"), CurrentValue = st.camLock, Flag = "cam", Callback = function(v) st.camLock = v end})
	tVis:CreateSlider({Name = T("s_fov"), Range = {50, 120}, Increment = 2, Suffix = "°", CurrentValue = 70, Flag = "fov", Callback = function(v) cam.FieldOfView = v end})
	ui.fog = tVis:CreateToggle({Name = T("t_fog"), CurrentValue = st.fog, Flag = "fog", Callback = function(v)
		st.fog = v
		if v then
			fn.fogOld = {sv.Lighting.FogStart, sv.Lighting.FogEnd}
			sv.Lighting.FogStart = 0
			sv.Lighting.FogEnd = 1e6
		elseif fn.fogOld then
			sv.Lighting.FogStart = fn.fogOld[1]
			sv.Lighting.FogEnd = fn.fogOld[2]
		end
	end})
	ui.cross = tVis:CreateToggle({Name = T("t_cross"), CurrentValue = st.cross, Flag = "cross", Callback = function(v) fn.crossSet(v) end})
	ui.wm = tVis:CreateToggle({Name = T("t_watermark"), CurrentValue = st.watermark, Flag = "wm", Callback = function(v) fn.watermarkSet(v) end})

	tTp:CreateSection(T("sec_tp"))
	tTp:CreateParagraph({Title = T("sec_tp"), Content = T("p_tp")})
	tTp:CreateButton({Name = T("b_tp_exit"), Callback = function()
		local e = pick(W_EXIT, 5000)
		if e then travel(e.CFrame) notify(T("n_tp_exit"), 6034684930) else notify(T("n_no_exit"), 6034684930) end
	end})
	tTp:CreateButton({Name = T("b_tp_weapons"), Callback = function() fn.weaponRun() end})
	tTp:CreateButton({Name = T("b_tp_tasks"), Callback = function() fn.taskRun() end})
	tTp:CreateButton({Name = T("b_stop"), Callback = function()
		fn.tStop = true
		notify(T("n_stopped"))
	end})

	tTp:CreateSection(T("sec_players"))
	ui.ddPlayers = mkDrop(tTp, {Name = T("sec_players"), Options = {"Nenhum"}, CurrentOption = {st.alvo}, MultipleOptions = false, Flag = "alvo", Callback = function(o)
		st.alvo = type(o) == "table" and o[1] or o
	end})
	tTp:CreateButton({Name = T("b_refresh"), Callback = function()
		local list = {"Nenhum"}
		for _, p in ipairs(sv.Players:GetPlayers()) do
			if p ~= plr then table.insert(list, p.Name) end
		end
		if ui.ddPlayers then pcall(function() ui.ddPlayers:Refresh(list) end) end
	end})
	tTp:CreateButton({Name = T("b_tp_player"), Callback = function()
		if st.alvo == "Nenhum" then notify(T("n_pick_player")) return end
		local p = sv.Players:FindFirstChild(st.alvo)
		local tr = p and rootOf(p)
		if tr then tpPart(tr, 2) notify(T("n_tped", p.Name)) else notify(T("n_player_off")) end
	end})

	tTp:CreateSection(T("sec_safe"))
	tTp:CreateParagraph({Title = T("sec_safe"), Content = T("p_safe")})
	ui.safe = tTp:CreateToggle({Name = T("sec_safe") .. " + " .. T("t_noclip"), CurrentValue = st.safeSpot, Flag = "safe", Callback = function(v) fn.safeSet(v) end})
	tTp:CreateSlider({Name = T("s_safeH"), Range = {200, 5000}, Increment = 100, Suffix = " st", CurrentValue = st.safeHeight, Flag = "safeh", Callback = function(v) st.safeHeight = v end})
	tTp:CreateButton({Name = T("b_safe_go"), Callback = function() fn.safeGo() end})
	tTp:CreateButton({Name = T("b_safe_save"), Callback = function() fn.safeSave() end})
	tTp:CreateButton({Name = T("b_safe_back"), Callback = function() fn.safeBack() end})

	tX:CreateSection(T("sec_lang"))
	ui.lbLang = tX:CreateLabel(T("lb_lang") .. " " .. LOCALES[lang].label)
	for _, code in ipairs({"pt-br","en","es","ru"}) do
		tX:CreateButton({Name = LOCALES[code].label, Callback = function()
			if lang == code then return end
			lang = code
			saveLang()
			rebuild()
			notify(T("n_lang_set"))
		end})
	end

	tX:CreateSection(T("sec_spy"))
	ui.spy = tX:CreateToggle({Name = T("t_spy"), CurrentValue = st.spy, Flag = "spy", Callback = function(v)
		st.spy = v
		if v then fn.spyHook() fn.spyGui() end
	end})
	tX:CreateButton({Name = T("b_spy_panel"), Callback = function() fn.spyGui() end})

	tX:CreateSection(T("sec_client"))
	tX:CreateToggle({Name = T("t_fps"), CurrentValue = st.fps, Flag = "fps", Callback = function(v)
		st.fps = v
		pcall(function()
			sv.Lighting.GlobalShadows = not v
			settings().Rendering.QualityLevel = v and Enum.QualityLevel.Level04 or Enum.QualityLevel.Level10
		end)
	end})
	tX:CreateButton({Name = T("b_rejoin"), Callback = function()
		local data = nil
		if queueteleport and plr.Character then
			data = plr.Character:GetPivot()
			pcall(function()
				queueteleport([[
					local ok, d = pcall(function() return game:GetService("TeleportService"):GetLocalPlayerTeleportData() end)
					if ok and typeof(d) == "CFrame" then
						local c = game:GetService("Players").LocalPlayer.Character
						if c then c:PivotTo(d) end
					end
				]])
			end)
		end
		if #sv.Players:GetPlayers() <= 1 then
			pcall(function()
				plr:Kick("\nRejoining...")
				task.wait(0.3)
				sv.TeleportService:Teleport(game.PlaceId, plr, data)
			end)
		else
			pcall(function() sv.TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, plr, nil, data) end)
		end
	end})
	tX:CreateButton({Name = T("b_hop"), Callback = function()
		task.spawn(function()
			local ok, body = pcall(function()
				return sv.HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Desc&limit=100&excludeFullGames=true"))
			end)
			if not ok or not body or not body.data then notify(T("n_hop_fail")) return end
			local list = {}
			for _, v in ipairs(body.data) do
				if type(v) == "table" and tonumber(v.playing) and tonumber(v.maxPlayers) and v.playing < v.maxPlayers and v.id ~= game.JobId then
					table.insert(list, v.id)
				end
			end
			if #list == 0 then notify(T("n_hop_none")) return end
			pcall(function() sv.TeleportService:TeleportToPlaceInstance(game.PlaceId, list[math.random(1, #list)], plr) end)
		end)
	end})
	tX:CreateButton({Name = T("b_save_cfg"), Callback = function()
		pcall(function() Rayfield:SaveConfiguration() end)
		notify(T("n_cfg_saved"))
	end})
	tX:CreateButton({Name = T("b_unload"), Callback = function() fn.unload() end})

	tX:CreateSection(T("sec_credits"))
	tX:CreateParagraph({Title = T("brand") .. " v" .. VERSION, Content = T("p_credits")})
	tX:CreateLabel("by temgDEVELOPER")
end

rebuild = function()
	destroyHub()
	task.wait(0.12)
	buildUI()
	fn.applyState()
end

local function showPicker()
	local pg = plr:FindFirstChild("PlayerGui")
	if not pg then return end
	if fn.picker then pcall(function() fn.picker:Destroy() end) end
	local g = Instance.new("ScreenGui")
	g.Name = "SUDO_LANG"
	g.ResetOnSpawn = false
	g.IgnoreGuiInset = true
	g.DisplayOrder = 100
	g.Parent = pg
	fn.picker = g

	local bg = Instance.new("Frame")
	bg.Size = UDim2.fromScale(1, 1)
	bg.BackgroundColor3 = Color3.fromRGB(10, 10, 14)
	bg.BackgroundTransparency = 0.35
	bg.BorderSizePixel = 0
	bg.Parent = g

	local panel = Instance.new("Frame")
	panel.Size = UDim2.fromOffset(470, 300)
	panel.Position = UDim2.fromScale(0.5, 0.5)
	panel.AnchorPoint = Vector2.new(0.5, 0.5)
	panel.BackgroundColor3 = Color3.fromRGB(24, 24, 32)
	panel.BorderSizePixel = 0
	panel.Parent = g
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = panel
	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(120, 90, 220)
	stroke.Thickness = 1
	stroke.Transparency = 0.4
	stroke.Parent = panel

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0, 56)
	title.BackgroundTransparency = 1
	title.Font = Enum.Font.GothamBold
	title.TextSize = 24
	title.TextColor3 = Color3.fromRGB(235, 232, 255)
	title.Text = T("brand") .. "  v" .. VERSION
	title.Parent = panel

	local sub = Instance.new("TextLabel")
	sub.Size = UDim2.new(1, 0, 0, 22)
	sub.Position = UDim2.fromOffset(0, 52)
	sub.BackgroundTransparency = 1
	sub.Font = Enum.Font.Gotham
	sub.TextSize = 13
	sub.TextColor3 = Color3.fromRGB(160, 158, 185)
	sub.Text = T("pick_lang")
	sub.Parent = panel

	local grid = Instance.new("Frame")
	grid.Size = UDim2.new(1, -40, 0, 150)
	grid.Position = UDim2.fromOffset(20, 92)
	grid.BackgroundTransparency = 1
	grid.Parent = panel
	local gl = Instance.new("UIGridLayout")
	gl.CellSize = UDim2.new(0.5, -8, 0.5, -8)
	gl.CellPadding = UDim2.new(0, 8, 0, 8)
	gl.Parent = grid

	for _, code in ipairs({"pt-br","en","es","ru"}) do
		local loc = LOCALES[code]
		local b = Instance.new("TextButton")
		b.BackgroundColor3 = Color3.fromRGB(38, 38, 52)
		b.BorderSizePixel = 0
		b.Font = Enum.Font.GothamBold
		b.TextSize = 15
		b.TextColor3 = Color3.fromRGB(230, 230, 250)
		b.Text = loc.label
		b.Parent = grid
		local c2 = Instance.new("UICorner")
		c2.CornerRadius = UDim.new(0, 8)
		c2.Parent = b
		b.MouseButton1Click:Connect(function()
			lang = code
			saveLang()
			pcall(function() g:Destroy() end)
			fn.picker = nil
			rebuild()
			notify(T("n_lang_set"), 4483362458)
		end)
	end
end

fn.unload = function()
	stop = true
	st.safeSpot = false
	fn.safeCF = nil
	clearESP()
	if noclipCon then pcall(function() noclipCon:Disconnect() end) end
	if antiCon then pcall(function() antiCon:Disconnect() end) end
	if st.xray then fn.xraySet(false) end
	if fn.invisClone then fn.invisSet(false) end
	destroyHub()
	if spyGui then pcall(function() spyGui:Destroy() end) end
	if fn.crossGui then pcall(function() fn.crossGui:Destroy() end) end
	if fn.wmGui then pcall(function() fn.wmGui:Destroy() end) end
	if fn.picker then pcall(function() fn.picker:Destroy() end) end
	local L = sv.Lighting
	if st.fullbright and fn.lb then
		L.Brightness = fn.lb[1]
		L.ClockTime = fn.lb[2]
		L.FogEnd = fn.lb[3]
		L.Ambient = fn.lb[4]
		L.GlobalShadows = fn.lb[5]
		L.OutdoorAmbient = fn.lb[6]
	end
	if fn.fogOld then
		L.FogStart = fn.fogOld[1]
		L.FogEnd = fn.fogOld[2]
	end
	for _, c in ipairs(links) do pcall(function() c:Disconnect() end) end
	links = {}
end

keep(plr.CharacterAdded:Connect(function(c)
	task.wait(1)
	if not stop then fn.bindChar(c) end
end))
if plr.Character then fn.bindChar(plr.Character) end

keep(sv.UserInputService.JumpRequest:Connect(function()
	if not st.leap then return end
	local _, _, r = P()
	if r then r.AssemblyLinearVelocity = r.AssemblyLinearVelocity + Vector3.new(0, st.leapPower, 0) end
end))

keep(sv.RunService.RenderStepped:Connect(function()
	if stop then return end
	if st.fly then
		local _, h, r = P()
		if r and h then
			local b = r:FindFirstChild("SUDO_FLY")
			if b then
				local dir = Vector3.zero
				local look = cam.CFrame
				local inp = sv.UserInputService
				if inp:IsKeyDown(Enum.KeyCode.W) then dir = dir + look.LookVector end
				if inp:IsKeyDown(Enum.KeyCode.S) then dir = dir - look.LookVector end
				if inp:IsKeyDown(Enum.KeyCode.D) then dir = dir + look.RightVector end
				if inp:IsKeyDown(Enum.KeyCode.A) then dir = dir - look.RightVector end
				if inp:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0, 1, 0) end
				if inp:IsKeyDown(Enum.KeyCode.LeftControl) then dir = dir - Vector3.new(0, 1, 0) end
				if dir.Magnitude < 0.05 then
					b.Velocity = Vector3.zero
					h.PlatformStand = true
				else
					b.Velocity = dir.Unit * st.flySpeed * (inp:IsKeyDown(Enum.KeyCode.LeftShift) and 3 or 1)
				end
			end
		end
	end
	if st.camLock then
		local m = nearestMonster(2000) or topMonster()
		local tr = m and rootOf(m)
		if tr then cam.CFrame = CFrame.lookAt(cam.CFrame.Position, tr.Position) end
	end
	if st.tracer and next(draws) then
		for inst, l in pairs(draws) do
			if inst and inst.Parent then
				local host = hostOf(inst)
				if host then
					local v, on = cam:WorldToViewportPoint(host.Position)
					if on then
						l.From = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y)
						l.To = Vector2.new(v.X, v.Y)
						l.Visible = true
					else
						l.Visible = false
					end
				end
			else
				pcall(function() l:Remove() end)
				draws[inst] = nil
			end
		end
	end
end))

keep(sv.RunService.Heartbeat:Connect(function()
	if stop then return end
	local _, h, r = P()
	if r and h then
		if st.safeSpot and fn.safeCF and not fn.busy then
			r.CFrame = fn.safeCF
			r.AssemblyLinearVelocity = Vector3.zero
		end
		if st.speed then
			local mv = h.MoveDirection
			if mv.Magnitude > 0.05 then
				local v = r.AssemblyLinearVelocity
				local flat = Vector3.new(v.X, 0, v.Z)
				if flat.Magnitude < st.speedTarget then
					r.AssemblyLinearVelocity = v + mv.Unit * math.min(st.speedTarget - flat.Magnitude, st.speedTarget * 0.3)
				end
			end
		end
		if st.sprint and h.MoveDirection.Magnitude > 0.1 then
			if not fn.sprintHold then
				fn.sprintHold = true
				pcall(function() sv.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftShift, false, false) end)
			end
		elseif fn.sprintHold then
			fn.sprintHold = false
			pcall(function() sv.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftShift, false, false) end)
		end
		if st.antiFling then
			local v = r.AssemblyLinearVelocity
			if v.Magnitude > 400 then r.AssemblyLinearVelocity = v.Unit * 400 end
		end
		if st.noragdoll and not st.fly and not grabbed() then
			if h.PlatformStand then h.PlatformStand = false end
		end
		if st.antiStun and h.PlatformStand and not grabbed() and not st.fly then h.PlatformStand = false end
		if st.infStam then
			for i = 1, #stamLock do
				local n = stamLock[i]
				if n[1].Parent then n[1].Value = n[2] end
			end
		end
	end
end))

task.spawn(function()
	local acc = 0
	while not stop do
		task.wait(0.2)
		acc = acc + 0.2
		if acc >= 2 then
			acc = 0
			refreshWorld()
		end
	end
end)

task.spawn(function()
	while not stop do
		task.wait(0.25)
		local _, _, r = P()
		if r then
			if st.autoEscape then
				local e = pick(W_EXIT, 5000)
				if e then
					travel(e.CFrame)
					fireOn(e)
					if st.escGrab then clickAt(e.Position) end
					fireRemote({"escape","exit","door","gate","open","leave"})
				end
			end
			if st.autoGrab then
				local p = nearMonkey(st.grabRange)
				local tr = p and rootOf(p)
				if tr then
					tpPart(tr)
					fireOn(tr)
					clickAt(tr.Position)
					fireRemote({"grab","catch","snatch","attack","hit"})
				end
			end
			if st.autoHunt and isMonster(plr) then
				local p = nearMonkey(st.huntRange)
				local tr = p and rootOf(p)
				if tr then
					tpPart(tr, 2)
					fireOn(tr)
					clickAt(tr.Position)
					fireRemote({"grab","catch","snatch","attack","hit"})
				end
			end
			if st.autoStun then
				local m = nearestMonster(st.stunRange)
				local tr = m and rootOf(m)
				if tr then
					tpPart(tr, 4)
					fireOn(tr)
					clickAt(tr.Position)
					fireRemote({"attack","hit","stun","shoot","fire"})
				end
			end
			if st.autoStart then
				fireRemote({"start","ready","begin","play","respawn"})
				press(Enum.KeyCode.Space)
			end
			if st.autoSkill then fn.skillCheck() end
			if st.autoPuzzle and not fn.busy then fn.puzzleRun() end
			if st.freezeMon then
				local m = nearestMonster(200)
				local tr = m and rootOf(m)
				if tr then tr.AssemblyLinearVelocity = Vector3.zero end
			end
		end
	end
end)

task.spawn(function()
	local tick = 0
	while not stop do
		task.wait(1)
		if st.espPlayers or st.espExit or st.espTask or st.espCoin or st.autoCoin then buildESP() end
		if next(tags) then
			local _, _, r = P()
			for inst, tl in pairs(tags) do
				if inst and inst.Parent and tl and tl.Parent then
					local host = hostOf(inst)
					if host and r then
						tl.Text = (tl.Text:gsub("%s%(%-?%d+m%)", "")) .. " (" .. math.floor(dist(r, host)) .. "m)"
					end
				end
			end
		end
		tick = tick + 1
		if tick % 50 == 0 and st.antiAfk and not antiCon then
			if sv.VirtualUser then
				pcall(function()
					sv.VirtualUser:CaptureController()
					sv.VirtualUser:ClickButton2(Vector2.new())
				end)
			end
			pcall(function() cam.CFrame = cam.CFrame * CFrame.Angles(0, math.rad(0.4), 0) end)
		end
	end
end)

refreshWorld()
fn.antiAfkSet(true)
getgenv().SUDO_MONKEY = {gui = nil, stop = false, unload = fn.unload}

if game.PlaceId ~= GAME_ID then notify(T("n_wrong_game")) end

local saved = loadLang()
if saved then
	lang = saved
	rebuild()
	getgenv().SUDO_MONKEY.gui = Window
	notify(T("n_loaded"), 4483362458)
else
	showPicker()
	getgenv().SUDO_MONKEY.gui = Window
	notify(T("n_loaded"), 4483362458)
end
