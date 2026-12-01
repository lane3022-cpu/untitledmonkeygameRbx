if getgenv().SUDO_MONKEY then
	pcall(function() getgenv().SUDO_MONKEY.stop = true end)
	pcall(function()
		if getgenv().SUDO_MONKEY.unload then getgenv().SUDO_MONKEY.unload() end
	end)
end

local sv = {}
for _, n in ipairs({"Players","ReplicatedStorage","ReplicatedFirst","RunService","UserInputService","VirtualInputManager","Lighting","TeleportService","CollectionService","HttpService","StarterGui","TweenService","LocalizationService","GuiService","Workspace"}) do
	local ok, s = pcall(function() return game:GetService(n) end)
	if ok then sv[n] = s end
end

local plr = sv.Players.LocalPlayer
local cam = workspace.CurrentCamera
local links = {}
local stop = false
local startedAt = os.clock()
local function keep(c) table.insert(links, c) return c end

local VERSION = "3.0"
local GAME_ID = 78203199643918

local LOCALES = {
	["pt-br"] = {
		label = "Português (BR)",
		pick_lang = "Escolha o idioma", pick_lang_sub = "Dá para trocar depois, em Extras",
		brand = "SUDO-monkey", loading_sub = "motor de fuga e caçada",
		tab_home = "Início", tab_engine = "Motor", tab_move = "Movimento", tab_bot = "Auto Monkey",
		tab_hunt = "Auto Monstro", tab_visual = "Visual", tab_tp = "Teleportes", tab_extra = "Extras",
		sec_status = "Status", sec_base = "Base", sec_presets = "Presets", sec_strategy = "Estratégia",
		sec_diag = "Diagnóstico", sec_move = "Locomoção", sec_flee = "Fuga", sec_round = "Rodada",
		sec_rewards = "Recompensas", sec_rescue = "Resgate", sec_detect = "Detecção", sec_hunt = "Caçada",
		sec_esp = "ESP", sec_cam = "Câmera e tela", sec_short = "Atalhos", sec_players = "Jogadores",
		sec_lang = "Idioma", sec_client = "Cliente", sec_credits = "Créditos", sec_spy = "Spy",
		lb_role = "Papel: ...", lb_mode = "Modo: ...", lb_phase = "Fase: ...", lb_monster = "Monstro: nenhum",
		lb_exit = "Saída: buscando", lb_alive = "Vivos: --", lb_near = "Mais próximo: --",
		lb_detect = "Detecção: --", lb_stam = "Stamina: --", lb_stats = "sem dados",
		lb_score = "Escanear para ver pontuação", lb_uptime = "Sessão: 0s", lb_lang = "Idioma atual: ...",
		t_antiafk = "Anti-AFK", t_respawn = "Auto Respawn", t_bright = "Fullbright", t_noclip = "Noclip",
		t_speed = "Speed Hack", t_sprint = "Auto Sprint", t_leap = "Salto turbinado", t_stam = "Stamina infinita",
		t_rag = "Sem ragdoll", t_antistun = "Anti-stun", t_fly = "Fly", t_hitbox = "Hitbox expandido",
		t_esc = "Auto Fuga", t_task = "Auto Tarefas / Fusíveis", t_pick = "Auto Coletar",
		t_coin = "Auto Moedas", t_atk = "Auto Ataque", t_brk = "Auto Break Free",
		t_dodge = "Anti-Grab (dodge)", t_ability = "Auto Habilidade", t_quest = "Auto Whistle / Quest",
		t_skip = "Auto Skip Cutscene", t_hide = "Auto Esconderijo", t_start = "Auto Start / Ready",
		t_vote = "Auto Voto", t_daily = "Auto Daily", t_gift = "Auto Group Gift", t_shop = "Auto Loja",
		t_redeem = "Auto Resgatar", t_save = "Auto Salvar Aliado", t_talk = "Auto Hand Talk",
		t_grab = "Auto Grab", t_catch = "Auto Catch (perseguir)", t_stun = "Auto Stun",
		t_freeze = "Congelar monstro", t_espp = "ESP Jogadores", t_espm = "ESP Monstro",
		t_espe = "ESP Saída", t_espw = "ESP Armas", t_espt = "ESP Tarefas", t_espc = "ESP Moedas",
		t_esph = "ESP Esconderijos", t_tags = "Nomes e distância", t_tracer = "Tracers",
		t_cam = "Travar câmera no monstro", t_fog = "Remover névoa", t_cross = "Mira no centro",
		t_spy = "Spy de remotes", t_fps = "FPS Boost", t_watermark = "Marca d'água",
		s_radius = "Raio universal", s_rate = "Ritmo do loop", s_speed = "Velocidade alvo",
		s_leap = "Força do salto", s_fly = "Velocidade do Fly", s_hit = "Escala do hitbox",
		s_dodge = "Raio do dodge", s_save = "Raio de resgate", s_grab = "Alcance do grab",
		s_stun = "Alcance do stun", s_atk = "Alcance do ataque", s_fov = "FOV", s_hide = "Raio do esconderijo",
		b_preset_monkey = "Perfil Monkey (fuga)", b_preset_monster = "Perfil Monstro (caçada)",
		b_preset_legit = "Perfil Legit", b_off_all = "Desligar tudo", b_panic = "Pânico",
		b_zero = "Zerar contadores", b_rescan = "Re-scan de remotes", b_test = "Testar motor no monstro",
		b_reset_char = "Resetar personagem", b_claim = "Claim manual", b_redeem = "Resgatar código",
		b_free_ally = "Libertar aliado próximo", b_pass_weapon = "Passar arma para aliado",
		b_fix_monster = "Marcar alvo como monstro", b_clear_fix = "Limpar fixação", b_scan = "Escanear jogadores",
		b_grab_manual = "Grab manual", b_expand = "Expandir prompts do mapa", b_clear_esp = "Limpar ESP",
		b_tp_exit = "Ir para a saída", b_tp_task = "Ir para objetivo", b_tp_gun = "Arma mais próxima",
		b_tp_monster = "Ir para o monstro", b_tp_hide = "Ir para esconderijo", b_tp_safe = "Ir para local seguro",
		b_save_pos = "Salvar posição", b_back_pos = "Voltar posição", b_refresh = "Atualizar lista",
		b_tp_player = "Teleportar ao alvo", b_spy_panel = "Abrir painel do spy", b_rejoin = "Rejoin",
		b_hop = "Server Hop", b_save_cfg = "Salvar config", b_unload = "Descarregar script",
		d_mode = "Estratégia global", d_escm = "Modo de fuga", d_mode_esc = "Estratégia da fuga",
		d_mode_task = "Estratégia das tarefas", d_mode_atk = "Estratégia do ataque",
		d_mode_grab = "Estratégia do grab", d_vote = "Modo do voto", d_target = "Alvo",
		i_code = "Código",
		p_engine = "Universal dispara em cascata: remote por palavra, remote com 5 formatos de argumento, prompt por proximidade, clickdetector, clique mirado e touch. Clique mirado gira a câmera até o alvo antes de clicar, então grab e stun acertam de verdade.",
		p_credits = "Clique mirado, prompts por proximidade, detector por pontuação, esconderijo automático e spy de remotes.",
		p_detect = "A pontuação soma nome, tags, atributos de papel, time, tamanho e ferramenta de grab. Acima de 3 é tratado como monstro.",
		n_loaded = "carregado", n_unloaded = "descarregado", n_go_exit = "Indo para a saída",
		n_no_exit = "Saída ainda não abriu", n_gun = "Arma a %dm", n_no_gun = "Nenhuma arma no mapa",
		n_task = "Objetivo a %dm", n_no_task = "Nenhum objetivo", n_monster = "Monstro: %s",
		n_no_monster = "Monstro não localizado", n_pick_player = "Selecione um jogador",
		n_player_off = "Jogador indisponível", n_tped = "Teleportado para %s", n_saved = "Posição salva",
		n_nothing_saved = "Nada salvo", n_returning = "Retornando", n_panic = "Pânico acionado",
		n_preset_monkey = "Perfil Monkey aplicado", n_preset_monster = "Perfil Monstro aplicado",
		n_preset_legit = "Perfil Legit aplicado", n_all_off = "Tudo desligado", n_zeroed = "Contadores zerados",
		n_cache = "Cache limpo", n_test = "Teste disparado em %s", n_no_target = "Sem alvo",
		n_claim = "Claim enviado", n_code_empty = "Digite um código", n_code_sent = "Código enviado: %s",
		n_rescuing = "Resgatando %s", n_nobody = "Ninguém preso", n_weapon_dropped = "Arma dropada",
		n_monster_set = "Monstro fixado: %s", n_fix_cleared = "Fixação removida",
		n_prompt_expand = "%d prompts expandidos", n_esp_cleared = "ESP limpo", n_cfg_saved = "Config salva",
		n_spy_nohook = "Spy sem hook, use Listar remotes", n_lang_set = "Idioma alterado",
		n_no_hide = "Nenhum esconderijo", n_hide_go = "Indo ao esconderijo", n_grab = "Grab em %s",
		n_no_reach = "Ninguém no alcance", n_hop_fail = "Falha no hop", n_hop_none = "Nenhum servidor livre",
		n_no_safe = "Nenhum ponto seguro", n_safe = "Indo para local seguro",
		st_monkey = "Monkey", st_monster = "Monstro", st_none = "nenhum", st_searching = "buscando",
		st_fixed = "fixado: %s", st_probable = "provável: %s", st_points = "%d pts",
		st_preexit = "pré-saída", st_exit = "saída aberta", st_dead = "morto", st_free = "livre",
		tag_monster = "MONSTRO", tag_probable = "PROVÁVEL", tag_exit = "SAÍDA", tag_weapon = "ARMA",
		tag_task = "TAREFA", tag_coin = "MOEDA", tag_hide = "ESCONDERIJO",
		spy_title = "SUDO SPY | remotes", spy_copy = "Copiar", spy_clear = "Limpar", spy_list = "Listar remotes",
		log_copied = "Log copiado"
	},
	["en"] = {
		label = "English",
		pick_lang = "Choose your language", pick_lang_sub = "You can switch later in Extras",
		brand = "SUDO-monkey", loading_sub = "escape and hunt engine",
		tab_home = "Home", tab_engine = "Engine", tab_move = "Movement", tab_bot = "Auto Monkey",
		tab_hunt = "Auto Monster", tab_visual = "Visual", tab_tp = "Teleports", tab_extra = "Extras",
		sec_status = "Status", sec_base = "Base", sec_presets = "Presets", sec_strategy = "Strategy",
		sec_diag = "Diagnostics", sec_move = "Locomotion", sec_flee = "Escape", sec_round = "Round",
		sec_rewards = "Rewards", sec_rescue = "Rescue", sec_detect = "Detection", sec_hunt = "Hunt",
		sec_esp = "ESP", sec_cam = "Camera and screen", sec_short = "Shortcuts", sec_players = "Players",
		sec_lang = "Language", sec_client = "Client", sec_credits = "Credits", sec_spy = "Spy",
		lb_role = "Role: ...", lb_mode = "Mode: ...", lb_phase = "Phase: ...", lb_monster = "Monster: none",
		lb_exit = "Exit: searching", lb_alive = "Alive: --", lb_near = "Closest: --",
		lb_detect = "Detection: --", lb_stam = "Stamina: --", lb_stats = "no data",
		lb_score = "Scan to see scores", lb_uptime = "Session: 0s", lb_lang = "Current language: ...",
		t_antiafk = "Anti-AFK", t_respawn = "Auto Respawn", t_bright = "Fullbright", t_noclip = "Noclip",
		t_speed = "Speed Hack", t_sprint = "Auto Sprint", t_leap = "Boosted jump", t_stam = "Infinite stamina",
		t_rag = "No ragdoll", t_antistun = "Anti-stun", t_fly = "Fly", t_hitbox = "Expanded hitbox",
		t_esc = "Auto Escape", t_task = "Auto Tasks / Fuses", t_pick = "Auto Pickup",
		t_coin = "Auto Coins", t_atk = "Auto Attack", t_brk = "Auto Break Free",
		t_dodge = "Anti-Grab (dodge)", t_ability = "Auto Ability", t_quest = "Auto Whistle / Quest",
		t_skip = "Auto Skip Cutscene", t_hide = "Auto Hiding Spot", t_start = "Auto Start / Ready",
		t_vote = "Auto Vote", t_daily = "Auto Daily", t_gift = "Auto Group Gift", t_shop = "Auto Shop",
		t_redeem = "Auto Redeem", t_save = "Auto Save Ally", t_talk = "Auto Hand Talk",
		t_grab = "Auto Grab", t_catch = "Auto Catch (chase)", t_stun = "Auto Stun",
		t_freeze = "Freeze monster", t_espp = "ESP Players", t_espm = "ESP Monster",
		t_espe = "ESP Exit", t_espw = "ESP Weapons", t_espt = "ESP Tasks", t_espc = "ESP Coins",
		t_esph = "ESP Hiding spots", t_tags = "Names and distance", t_tracer = "Tracers",
		t_cam = "Lock camera on monster", t_fog = "Remove fog", t_cross = "Center crosshair",
		t_spy = "Remote spy", t_fps = "FPS Boost", t_watermark = "Watermark",
		s_radius = "Universal radius", s_rate = "Loop rate", s_speed = "Target speed",
		s_leap = "Jump force", s_fly = "Fly speed", s_hit = "Hitbox scale",
		s_dodge = "Dodge radius", s_save = "Rescue radius", s_grab = "Grab reach",
		s_stun = "Stun reach", s_atk = "Attack reach", s_fov = "FOV", s_hide = "Hiding radius",
		b_preset_monkey = "Monkey profile (escape)", b_preset_monster = "Monster profile (hunt)",
		b_preset_legit = "Legit profile", b_off_all = "Turn everything off", b_panic = "Panic",
		b_zero = "Reset counters", b_rescan = "Re-scan remotes", b_test = "Test engine on monster",
		b_reset_char = "Reset character", b_claim = "Manual claim", b_redeem = "Redeem code",
		b_free_ally = "Free closest ally", b_pass_weapon = "Pass weapon to ally",
		b_fix_monster = "Mark target as monster", b_clear_fix = "Clear fixation", b_scan = "Scan players",
		b_grab_manual = "Manual grab", b_expand = "Expand map prompts", b_clear_esp = "Clear ESP",
		b_tp_exit = "Go to exit", b_tp_task = "Go to objective", b_tp_gun = "Nearest weapon",
		b_tp_monster = "Go to monster", b_tp_hide = "Go to hiding spot", b_tp_safe = "Go to safe spot",
		b_save_pos = "Save position", b_back_pos = "Return position", b_refresh = "Refresh list",
		b_tp_player = "Teleport to target", b_spy_panel = "Open spy panel", b_rejoin = "Rejoin",
		b_hop = "Server Hop", b_save_cfg = "Save config", b_unload = "Unload script",
		d_mode = "Global strategy", d_escm = "Escape mode", d_mode_esc = "Escape strategy",
		d_mode_task = "Task strategy", d_mode_atk = "Attack strategy",
		d_mode_grab = "Grab strategy", d_vote = "Vote mode", d_target = "Target",
		i_code = "Code",
		p_engine = "Universal fires in cascade: keyword remote, remote with 5 argument shapes, proximity prompt, clickdetector, aimed click and touch. Aimed click turns the camera to the target before clicking, so grabs and stuns actually land.",
		p_credits = "Aimed click, proximity prompts, score detection, auto hiding and remote spy.",
		p_detect = "The score adds name, tags, role attributes, team, size and grab tool. Above 3 counts as monster.",
		n_loaded = "loaded", n_unloaded = "unloaded", n_go_exit = "Heading to exit",
		n_no_exit = "Exit not open yet", n_gun = "Weapon at %dm", n_no_gun = "No weapon on map",
		n_task = "Objective at %dm", n_no_task = "No objective", n_monster = "Monster: %s",
		n_no_monster = "Monster not located", n_pick_player = "Select a player",
		n_player_off = "Player unavailable", n_tped = "Teleported to %s", n_saved = "Position saved",
		n_nothing_saved = "Nothing saved", n_returning = "Returning", n_panic = "Panic fired",
		n_preset_monkey = "Monkey profile applied", n_preset_monster = "Monster profile applied",
		n_preset_legit = "Legit profile applied", n_all_off = "Everything off", n_zeroed = "Counters reset",
		n_cache = "Cache cleared", n_test = "Test fired on %s", n_no_target = "No target",
		n_claim = "Claim sent", n_code_empty = "Type a code", n_code_sent = "Code sent: %s",
		n_rescuing = "Rescuing %s", n_nobody = "Nobody trapped", n_weapon_dropped = "Weapon dropped",
		n_monster_set = "Monster fixed: %s", n_fix_cleared = "Fixation removed",
		n_prompt_expand = "%d prompts expanded", n_esp_cleared = "ESP cleared", n_cfg_saved = "Config saved",
		n_spy_nohook = "Spy without hook, use List remotes", n_lang_set = "Language changed",
		n_no_hide = "No hiding spot", n_hide_go = "Heading to hiding spot", n_grab = "Grab on %s",
		n_no_reach = "Nobody in reach", n_hop_fail = "Hop failed", n_hop_none = "No free server",
		n_no_safe = "No safe spot", n_safe = "Heading to safe spot",
		st_monkey = "Monkey", st_monster = "Monster", st_none = "none", st_searching = "searching",
		st_fixed = "fixed: %s", st_probable = "probable: %s", st_points = "%d pts",
		st_preexit = "pre-exit", st_exit = "exit open", st_dead = "dead", st_free = "free",
		tag_monster = "MONSTER", tag_probable = "PROBABLE", tag_exit = "EXIT", tag_weapon = "WEAPON",
		tag_task = "TASK", tag_coin = "COIN", tag_hide = "HIDE",
		spy_title = "SUDO SPY | remotes", spy_copy = "Copy", spy_clear = "Clear", spy_list = "List remotes",
		log_copied = "Log copied"
	},
	["es"] = {
		label = "Español",
		pick_lang = "Elige tu idioma", pick_lang_sub = "Puedes cambiarlo luego en Extras",
		brand = "SUDO-monkey", loading_sub = "motor de fuga y caza",
		tab_home = "Inicio", tab_engine = "Motor", tab_move = "Movimiento", tab_bot = "Auto Mono",
		tab_hunt = "Auto Monstruo", tab_visual = "Visual", tab_tp = "Teletransportes", tab_extra = "Extras",
		sec_status = "Estado", sec_base = "Base", sec_presets = "Perfiles", sec_strategy = "Estrategia",
		sec_diag = "Diagnóstico", sec_move = "Locomoción", sec_flee = "Fuga", sec_round = "Ronda",
		sec_rewards = "Recompensas", sec_rescue = "Rescate", sec_detect = "Detección", sec_hunt = "Caza",
		sec_esp = "ESP", sec_cam = "Cámara y pantalla", sec_short = "Atajos", sec_players = "Jugadores",
		sec_lang = "Idioma", sec_client = "Cliente", sec_credits = "Créditos", sec_spy = "Spy",
		lb_role = "Rol: ...", lb_mode = "Modo: ...", lb_phase = "Fase: ...", lb_monster = "Monstruo: ninguno",
		lb_exit = "Salida: buscando", lb_alive = "Vivos: --", lb_near = "Más cercano: --",
		lb_detect = "Detección: --", lb_stam = "Estamina: --", lb_stats = "sin datos",
		lb_score = "Escanea para ver puntuación", lb_uptime = "Sesión: 0s", lb_lang = "Idioma actual: ...",
		t_antiafk = "Anti-AFK", t_respawn = "Auto Respawn", t_bright = "Fullbright", t_noclip = "Noclip",
		t_speed = "Speed Hack", t_sprint = "Auto Sprint", t_leap = "Salto potenciado", t_stam = "Estamina infinita",
		t_rag = "Sin ragdoll", t_antistun = "Anti-atontonamiento", t_fly = "Volar", t_hitbox = "Hitbox ampliado",
		t_esc = "Auto Fuga", t_task = "Auto Tareas / Fusibles", t_pick = "Auto Recoger",
		t_coin = "Auto Monedas", t_atk = "Auto Ataque", t_brk = "Auto Break Free",
		t_dodge = "Anti-Agarre (esquiva)", t_ability = "Auto Habilidad", t_quest = "Auto Silbato / Misión",
		t_skip = "Auto Saltar Cinemática", t_hide = "Auto Escondite", t_start = "Auto Start / Ready",
		t_vote = "Auto Voto", t_daily = "Auto Diario", t_gift = "Auto Regalo de Grupo", t_shop = "Auto Tienda",
		t_redeem = "Auto Canjear", t_save = "Auto Salvar Aliado", t_talk = "Auto Hand Talk",
		t_grab = "Auto Agarre", t_catch = "Auto Persecución", t_stun = "Auto Aturdir",
		t_freeze = "Congelar monstruo", t_espp = "ESP Jugadores", t_espm = "ESP Monstruo",
		t_espe = "ESP Salida", t_espw = "ESP Armas", t_espt = "ESP Tareas", t_espc = "ESP Monedas",
		t_esph = "ESP Escondites", t_tags = "Nombres y distancia", t_tracer = "Trazadores",
		t_cam = "Fijar cámara al monstruo", t_fog = "Quitar niebla", t_cross = "Mira al centro",
		t_spy = "Spy de remotes", t_fps = "Boost de FPS", t_watermark = "Marca de agua",
		s_radius = "Radio universal", s_rate = "Ritmo del bucle", s_speed = "Velocidad objetivo",
		s_leap = "Fuerza del salto", s_fly = "Velocidad de vuelo", s_hit = "Escala del hitbox",
		s_dodge = "Radio de esquiva", s_save = "Radio de rescate", s_grab = "Alcance del agarre",
		s_stun = "Alcance del aturdimiento", s_atk = "Alcance del ataque", s_fov = "FOV", s_hide = "Radio del escondite",
		b_preset_monkey = "Perfil Mono (fuga)", b_preset_monster = "Perfil Monstruo (caza)",
		b_preset_legit = "Perfil Legit", b_off_all = "Apagar todo", b_panic = "Pánico",
		b_zero = "Reiniciar contadores", b_rescan = "Re-escanear remotes", b_test = "Probar motor en el monstruo",
		b_reset_char = "Reiniciar personaje", b_claim = "Reclamo manual", b_redeem = "Canjear código",
		b_free_ally = "Liberar aliado cercano", b_pass_weapon = "Pasar arma al aliado",
		b_fix_monster = "Marcar objetivo como monstruo", b_clear_fix = "Quitar fijación", b_scan = "Escanear jugadores",
		b_grab_manual = "Agarre manual", b_expand = "Ampliar prompts del mapa", b_clear_esp = "Limpiar ESP",
		b_tp_exit = "Ir a la salida", b_tp_task = "Ir al objetivo", b_tp_gun = "Arma más cercana",
		b_tp_monster = "Ir al monstruo", b_tp_hide = "Ir al escondite", b_tp_safe = "Ir a lugar seguro",
		b_save_pos = "Guardar posición", b_back_pos = "Volver a posición", b_refresh = "Actualizar lista",
		b_tp_player = "Teletransportar al objetivo", b_spy_panel = "Abrir panel del spy", b_rejoin = "Rejoin",
		b_hop = "Server Hop", b_save_cfg = "Guardar config", b_unload = "Descargar script",
		d_mode = "Estrategia global", d_escm = "Modo de fuga", d_mode_esc = "Estrategia de fuga",
		d_mode_task = "Estrategia de tareas", d_mode_atk = "Estrategia de ataque",
		d_mode_grab = "Estrategia de agarre", d_vote = "Modo de voto", d_target = "Objetivo",
		i_code = "Código",
		p_engine = "Universal dispara en cascada: remote por palabra, remote con 5 formatos de argumento, prompt por proximidad, clickdetector, clic apuntado y touch. El clic apuntado gira la cámara al objetivo antes de clickear, así el agarre y el aturdimiento sí aciertan.",
		p_credits = "Clic apuntado, prompts por proximidad, detección por puntuación, escondite automático y spy de remotes.",
		p_detect = "La puntuación suma nombre, tags, atributos de rol, equipo, tamaño y herramienta de agarre. Por encima de 3 cuenta como monstruo.",
		n_loaded = "cargado", n_unloaded = "descargado", n_go_exit = "Yendo a la salida",
		n_no_exit = "La salida aún no abrió", n_gun = "Arma a %dm", n_no_gun = "Sin armas en el mapa",
		n_task = "Objetivo a %dm", n_no_task = "Sin objetivos", n_monster = "Monstruo: %s",
		n_no_monster = "Monstruo no localizado", n_pick_player = "Selecciona un jugador",
		n_player_off = "Jugador no disponible", n_tped = "Teletransportado a %s", n_saved = "Posición guardada",
		n_nothing_saved = "Nada guardado", n_returning = "Volviendo", n_panic = "Pánico activado",
		n_preset_monkey = "Perfil Mono aplicado", n_preset_monster = "Perfil Monstruo aplicado",
		n_preset_legit = "Perfil Legit aplicado", n_all_off = "Todo apagado", n_zeroed = "Contadores reiniciados",
		n_cache = "Caché limpia", n_test = "Prueba lanzada en %s", n_no_target = "Sin objetivo",
		n_claim = "Reclamo enviado", n_code_empty = "Escribe un código", n_code_sent = "Código enviado: %s",
		n_rescuing = "Rescatando a %s", n_nobody = "Nadie atrapado", n_weapon_dropped = "Arma soltada",
		n_monster_set = "Monstruo fijado: %s", n_fix_cleared = "Fijación quitada",
		n_prompt_expand = "%d prompts ampliados", n_esp_cleared = "ESP limpio", n_cfg_saved = "Config guardada",
		n_spy_nohook = "Spy sin hook, usa Listar remotes", n_lang_set = "Idioma cambiado",
		n_no_hide = "Sin escondites", n_hide_go = "Yendo al escondite", n_grab = "Agarre en %s",
		n_no_reach = "Nadie al alcance", n_hop_fail = "Falló el hop", n_hop_none = "Sin servidores libres",
		n_no_safe = "Sin punto seguro", n_safe = "Yendo a lugar seguro",
		st_monkey = "Mono", st_monster = "Monstruo", st_none = "ninguno", st_searching = "buscando",
		st_fixed = "fijado: %s", st_probable = "probable: %s", st_points = "%d pts",
		st_preexit = "pre-salida", st_exit = "salida abierta", st_dead = "muerto", st_free = "libre",
		tag_monster = "MONSTRUO", tag_probable = "PROBABLE", tag_exit = "SALIDA", tag_weapon = "ARMA",
		tag_task = "TAREA", tag_coin = "MONEDA", tag_hide = "ESCONDITE",
		spy_title = "SUDO SPY | remotes", spy_copy = "Copiar", spy_clear = "Limpiar", spy_list = "Listar remotes",
		log_copied = "Log copiado"
	},
	["ru"] = {
		label = "Русский",
		pick_lang = "Выберите язык", pick_lang_sub = "Можно сменить позже в «Дополнительно»",
		brand = "SUDO-monkey", loading_sub = "движок побега и охоты",
		tab_home = "Главная", tab_engine = "Движок", tab_move = "Движение", tab_bot = "Авто Обезьяна",
		tab_hunt = "Авто Монстр", tab_visual = "Визуал", tab_tp = "Телепорты", tab_extra = "Дополнительно",
		sec_status = "Статус", sec_base = "База", sec_presets = "Профили", sec_strategy = "Стратегия",
		sec_diag = "Диагностика", sec_move = "Передвижение", sec_flee = "Побег", sec_round = "Раунд",
		sec_rewards = "Награды", sec_rescue = "Спасение", sec_detect = "Обнаружение", sec_hunt = "Охота",
		sec_esp = "ESP", sec_cam = "Камера и экран", sec_short = "Быстрые клавиши", sec_players = "Игроки",
		sec_lang = "Язык", sec_client = "Клиент", sec_credits = "Авторы", sec_spy = "Шпион",
		lb_role = "Роль: ...", lb_mode = "Режим: ...", lb_phase = "Фаза: ...", lb_monster = "Монстр: нет",
		lb_exit = "Выход: поиск", lb_alive = "Живых: --", lb_near = "Ближайший: --",
		lb_detect = "Обнаружение: --", lb_stam = "Выносливость: --", lb_stats = "нет данных",
		lb_score = "Сканируйте, чтобы увидеть баллы", lb_uptime = "Сессия: 0с", lb_lang = "Текущий язык: ...",
		t_antiafk = "Анти-АФК", t_respawn = "Авто респавн", t_bright = "Полная яркость", t_noclip = "Ноклип",
		t_speed = "Ускорение", t_sprint = "Авто спринт", t_leap = "Усиленный прыжок", t_stam = "Бесконечная выносливость",
		t_rag = "Без рэгдолла", t_antistun = "Анти-стан", t_fly = "Полёт", t_hitbox = "Расширенный хитбокс",
		t_esc = "Авто побег", t_task = "Авто задачи / предохранители", t_pick = "Авто подбор",
		t_coin = "Авто монеты", t_atk = "Авто атака", t_brk = "Авто освобождение",
		t_dodge = "Анти-захват (уворот)", t_ability = "Авто способность", t_quest = "Авто свисток / квест",
		t_skip = "Авто пропуск катсцены", t_hide = "Авто укрытие", t_start = "Авто старт / готовность",
		t_vote = "Авто голос", t_daily = "Авто ежедневное", t_gift = "Авто подарок группы", t_shop = "Авто магазин",
		t_redeem = "Авто активация", t_save = "Авто спасение союзника", t_talk = "Авто hand talk",
		t_grab = "Авто захват", t_catch = "Авто погоня", t_stun = "Авто оглушение",
		t_freeze = "Заморозить монстра", t_espp = "ESP игроки", t_espm = "ESP монстр",
		t_espe = "ESP выход", t_espw = "ESP оружие", t_espt = "ESP задачи", t_espc = "ESP монеты",
		t_esph = "ESP укрытия", t_tags = "Имена и дистанция", t_tracer = "Трассеры",
		t_cam = "Камера на монстре", t_fog = "Убрать туман", t_cross = "Прицел по центру",
		t_spy = "Шпион ремоутов", t_fps = "Буст ФПС", t_watermark = "Водяной знак",
		s_radius = "Универсальный радиус", s_rate = "Частота цикла", s_speed = "Целевая скорость",
		s_leap = "Сила прыжка", s_fly = "Скорость полёта", s_hit = "Масштаб хитбокса",
		s_dodge = "Радиус уворота", s_save = "Радиус спасения", s_grab = "Дистанция захвата",
		s_stun = "Дистанция стана", s_atk = "Дистанция атаки", s_fov = "FOV", s_hide = "Радиус укрытия",
		b_preset_monkey = "Профиль обезьяны (побег)", b_preset_monster = "Профиль монстра (охота)",
		b_preset_legit = "Легит профиль", b_off_all = "Выключить всё", b_panic = "Паника",
		b_zero = "Сбросить счётчики", b_rescan = "Пересканировать ремоуты", b_test = "Тест движка на монстре",
		b_reset_char = "Сбросить персонажа", b_claim = "Ручной клейм", b_redeem = "Активировать код",
		b_free_ally = "Освободить союзника", b_pass_weapon = "Передать оружие союзнику",
		b_fix_monster = "Отметить цель монстром", b_clear_fix = "Снять фиксацию", b_scan = "Сканировать игроков",
		b_grab_manual = "Ручной захват", b_expand = "Расширить промпты", b_clear_esp = "Очистить ESP",
		b_tp_exit = "К выходу", b_tp_task = "К цели", b_tp_gun = "Ближайшее оружие",
		b_tp_monster = "К монстру", b_tp_hide = "К укрытию", b_tp_safe = "В безопасное место",
		b_save_pos = "Сохранить позицию", b_back_pos = "Вернуться", b_refresh = "Обновить список",
		b_tp_player = "Телепорт к цели", b_spy_panel = "Открыть панель шпиона", b_rejoin = "Режойн",
		b_hop = "Сервер-хоп", b_save_cfg = "Сохранить конфиг", b_unload = "Выгрузить скрипт",
		d_mode = "Глобальная стратегия", d_escm = "Режим побега", d_mode_esc = "Стратегия побега",
		d_mode_task = "Стратегия задач", d_mode_atk = "Стратегия атаки",
		d_mode_grab = "Стратегия захвата", d_vote = "Режим голоса", d_target = "Цель",
		i_code = "Код",
		p_engine = "Универсальный режим бьёт каскадом: ремоут по слову, ремоут в 5 формах аргументов, промпт по близости, кликдетектор, прицельный клик и тач. Прицельный клик поворачивает камеру к цели перед кликом, поэтому захват и стан реально попадают.",
		p_credits = "Прицельный клик, промпты по близости, обнаружение по баллам, авто укрытие и шпион ремоутов.",
		p_detect = "Баллы суммируют имя, теги, атрибуты роли, команду, размер и инструмент захвата. Больше 3 считается монстром.",
		n_loaded = "загружен", n_unloaded = "выгружен", n_go_exit = "Иду к выходу",
		n_no_exit = "Выход ещё не открыт", n_gun = "Оружие в %dм", n_no_gun = "Оружия на карте нет",
		n_task = "Цель в %dм", n_no_task = "Целей нет", n_monster = "Монстр: %s",
		n_no_monster = "Монстр не найден", n_pick_player = "Выберите игрока",
		n_player_off = "Игрок недоступен", n_tped = "Телепорт к %s", n_saved = "Позиция сохранена",
		n_nothing_saved = "Ничего не сохранено", n_returning = "Возвращаюсь", n_panic = "Паника",
		n_preset_monkey = "Профиль обезьяны применён", n_preset_monster = "Профиль монстра применён",
		n_preset_legit = "Легит профиль применён", n_all_off = "Всё выключено", n_zeroed = "Счётчики сброшены",
		n_cache = "Кэш очищен", n_test = "Тест на %s", n_no_target = "Нет цели",
		n_claim = "Клейм отправлен", n_code_empty = "Введите код", n_code_sent = "Код отправлен: %s",
		n_rescuing = "Спасаю %s", n_nobody = "Никого нет", n_weapon_dropped = "Оружие выброшено",
		n_monster_set = "Монстр зафиксирован: %s", n_fix_cleared = "Фиксация снята",
		n_prompt_expand = "Расширено промптов: %d", n_esp_cleared = "ESP очищен", n_cfg_saved = "Конфиг сохранён",
		n_spy_nohook = "Шпион без хука, используйте список", n_lang_set = "Язык изменён",
		n_no_hide = "Укрытий нет", n_hide_go = "Иду к укрытию", n_grab = "Захват на %s",
		n_no_reach = "Никого рядом", n_hop_fail = "Хоп не удался", n_hop_none = "Нет свободных серверов",
		n_no_safe = "Нет безопасного места", n_safe = "Иду в безопасное место",
		st_monkey = "Обезьяна", st_monster = "Монстр", st_none = "нет", st_searching = "поиск",
		st_fixed = "фикс: %s", st_probable = "вероятно: %s", st_points = "%d оч",
		st_preexit = "до выхода", st_exit = "выход открыт", st_dead = "мёртв", st_free = "свободен",
		tag_monster = "МОНСТР", tag_probable = "ВЕРОЯТНО", tag_exit = "ВЫХОД", tag_weapon = "ОРУЖИЕ",
		tag_task = "ЗАДАЧА", tag_coin = "МОНЕТА", tag_hide = "УКРЫТИЕ",
		spy_title = "SUDO SPY | ремоуты", spy_copy = "Копировать", spy_clear = "Очистить", spy_list = "Список ремоутов",
		log_copied = "Лог скопирован"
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
	mode = "Universal", radius = 18, loopRate = 1, bcast = true,
	speed = false, speedTarget = 70, sprint = false, leap = false, leapPower = 55,
	fly = false, flySpeed = 60, noclip = false, noragdoll = false, infStam = false, antiStun = false,
	autoEscape = false, autoTask = false, autoPick = false, autoAtk = false,
	autoStart = false, autoVote = false, autoDaily = false, autoGift = false,
	autoStruggle = false, autoGrab = false, autoCatch = false, autoCoin = false, autoDodge = false,
	autoSave = false, autoAbility = false, autoStun = false, autoQuest = false, autoSkip = false,
	autoShop = false, autoRedeem = false, autoHide = false, autoTalk = false,
	freezeMon = false, camLock = false, tracer = false, tags = false, cross = false, watermark = false,
	hitbox = false, hitScale = 2, grabRange = 18, dodgeRange = 14, stunRange = 22, atkReach = 16,
	saveRange = 45, hideRange = 60,
	espPlayers = false, espMonster = false, espExit = false, espWeapon = false, espCoin = false,
	espTask = false, espHide = false,
	antiAfk = true, autoRespawn = false, fullbright = false, fps = false, fog = false, spy = false,
	alvo = "Nenhum"
}

local fn = {escMode = "Híbrido", voto = "Survival"}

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

local function aimAt(pos)
	if not pos then return end
	pcall(function()
		cam.CFrame = CFrame.lookAt(cam.CFrame.Position, pos)
	end)
end

local function clickAt(pos)
	if not pos then vclick() return end
	aimAt(pos)
	task.wait(0.03)
	vclick()
end

local reg = {}
local function scan(kind, words, force)
	local tag = kind .. ":" .. table.concat(words, "|")
	local now = os.clock()
	local hit = reg[tag]
	if hit and not force and now - hit.t < 4 then return hit.list end
	local out, used = {}, {}
	for _, cont in ipairs({sv.ReplicatedStorage, sv.ReplicatedFirst, workspace}) do
		if cont then
			for _, d in ipairs(cont:GetDescendants()) do
				if not used[d] then
					used[d] = true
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
	end
	reg[tag] = {list = out, t = now}
	return out
end

local stats = {}
local function bump(k) stats[k] = (stats[k] or 0) + 1 end
local gate = {}

local function shapesFor(p)
	local list = {{}}
	if p then
		local c = p.Character
		local r = rootOf(p)
		list[#list + 1] = {p}
		list[#list + 1] = {p.Name}
		if c then list[#list + 1] = {c} end
		if r then list[#list + 1] = {r} end
		if c and r then list[#list + 1] = {c, r} end
	end
	return list
end

local function fireRemote(words, shapes)
	local s = shapes or {{}}
	for _, e in ipairs(scan("RemoteEvent", words)) do
		for i = 1, #s do
			pcall(function() e:FireServer(table.unpack(s[i])) end)
		end
	end
	bump("remote")
end

local function broadcast(target)
	local s = shapesFor(target)
	for _, e in ipairs(scan("RemoteEvent", {""})) do
		for i = 1, math.min(#s, 3) do
			pcall(function() e:FireServer(table.unpack(s[i])) end)
		end
	end
	bump("bcast")
end

local promptCool = {}

local function hostPart(d)
	local host = d and d.Parent
	if host and host:IsA("BasePart") then return host end
	local anc = d and d.Parent
	if anc and anc:IsA("Attachment") then
		local par = anc.Parent
		if par and par:IsA("BasePart") then return par end
	end
	return nil
end

local function firePrompt(d)
	if not d or not d.Enabled then return end
	local now = os.clock()
	if promptCool[d] and now - promptCool[d] < 0.85 then return end
	promptCool[d] = now
	pcall(function()
		d.MaxActivationDistance = math.max(d.MaxActivationDistance, st.radius + 14)
		d:InputHoldBegin()
	end)
	task.delay(math.min(d.HoldDuration or 0, 0.15), function()
		pcall(function() d:InputHoldEnd() end)
	end)
	bump("prompt")
end

local function promptsNear(reach)
	local _, _, r = P()
	if not r then return end
	for _, d in ipairs(workspace:GetDescendants()) do
		pcall(function()
			if not d:IsA("ProximityPrompt") then return end
			local host = hostPart(d)
			if not host or dist(r, host) > reach then return end
			firePrompt(d)
		end)
	end
	for _, d in ipairs(workspace:GetDescendants()) do
		pcall(function()
			if d:IsA("ClickDetector") and d.Parent and d.Parent:IsA("BasePart") and dist(r, d.Parent) < reach then
				if fireclickdetector then fireclickdetector(d) bump("clickdet") end
			end
		end)
	end
end

local function promptsOn(model, reach)
	if not model then return end
	for _, d in ipairs(model:GetDescendants()) do
		pcall(function()
			if d:IsA("ProximityPrompt") then
				firePrompt(d)
			elseif d:IsA("ClickDetector") then
				if fireclickdetector then fireclickdetector(d) bump("clickdet") end
			end
		end)
	end
end

local function touch(part)
	local _, _, r = P()
	if not r or not part then return end
	r.CFrame = part.CFrame * CFrame.new(0, 1.3, 0)
	r.AssemblyLinearVelocity = Vector3.zero
	bump("touch")
end

local function act(key, words, target, gap)
	local m = fn["mode_" .. key]
	if m == "Padrão" or not m then m = st.mode end
	local now = os.clock()
	if gate[key] and now - gate[key] < (gap or 0.25) then return end
	gate[key] = now
	if m == "Remote" or m == "Universal" then fireRemote(words, shapesFor(target)) end
	if m == "Clique" or m == "Universal" then
		local tr = target and rootOf(target)
		if tr then clickAt(tr.Position) else vclick() end
	end
	if m == "Prompt" or m == "Universal" then
		if target then promptsOn(target, st.radius) else promptsNear(st.radius) end
	end
	if m == "Touch" or m == "Universal" then
		if target then touch(rootOf(target)) end
	end
	if m == "Broadcast" or (m == "Universal" and st.bcast) then broadcast(target) end
end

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
	local lim, best, bd, bs = maxd or 300, nil, maxd or 300, 0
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

local W_EXIT = {"exit","escape","saida","fuga","exitdoor","door","gate","portal","hatch","elevator"}
local W_WEAPON = {"pipe","wrench","bat","crowbar","taser","hammer","spear","plank","chair","bottle","extinguisher","mop","broom","gun","pistol","weapon","stun"}
local W_COIN = {"coin","moeda","token","gem","cash","yellow"}
local W_HIDE = {"hide","hiding","locker","vent","bush","crate","closet","shed","barrel","cabinet","table","bed","tunnel"}
local W_TASK = {"fuse","fusivel","task","puzzle","valve","generator","repair","fix","button","lever","whistle","quest","panel","terminal"}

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
	for _, a in ipairs({"Monster","IsMonster","Role","Team","role"}) do
		local v = p:GetAttribute(a)
		if v == true then s = s + 8 end
		if type(v) == "string" and string.find(string.lower(v), "mon") then s = s + 8 end
	end
	local r = rootOf(p)
	if r then
		local sz = r.Size
		if sz.Y > 3.2 or sz.X > 3.2 then s = s + 4 end
	end
	local h = c:FindFirstChildOfClass("Humanoid")
	if h then
		if h.WalkSpeed > 26 then s = s + 2 end
		if h.HipHeight and h.HipHeight > 3.5 then s = s + 2 end
	end
	if p.Team then
		local tn = string.lower(p.Team.Name)
		if string.find(tn, "mon") or string.find(tn, "hunt") then s = s + 7 end
	end
	for _, d in ipairs(c:GetDescendants()) do
		if d:IsA("Tool") and string.find(string.lower(d.Name), "grab") then s = s + 5 end
	end
	return s
end

local function isMonster(p)
	if fn.override == p then return true end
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
	if bs >= 1 then return best end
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

local function grabbedOf(p)
	local c = p.Character
	if not c then return false end
	for _, t in ipairs({"Grab","Grabbed","Caught","Struggle","Downed","Held"}) do
		if sv.CollectionService:HasTag(c, t) then return true end
	end
	for _, a in ipairs({"Grabbed","IsGrabbed","Caught","Held"}) do
		if p:GetAttribute(a) == true then return true end
	end
	local r = rootOf(p)
	if r and r.Anchored then return true end
	local h = c:FindFirstChildOfClass("Humanoid")
	if h and h.PlatformStand then return true end
	return false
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

local function travel(cf)
	local _, _, r = P()
	if not r then return end
	r.CFrame = cf * CFrame.new(0, 1.6, 0)
	r.AssemblyLinearVelocity = Vector3.zero
end

local function staminaOf()
	local total, max = nil, nil
	local c = plr.Character
	if c then
		for _, d in ipairs(c:GetDescendants()) do
			if d:IsA("NumberValue") then
				local n = string.lower(d.Name)
				if string.find(n, "stam") then
					if string.find(n, "max") then max = d.Value
					elseif total == nil then total = d.Value end
				end
			end
		end
	end
	for _, k in ipairs({"Stamina","stamina"}) do
		local v = plr:GetAttribute(k)
		if type(v) == "number" then total = v end
	end
	for _, k in ipairs({"StaminaMax","MaxStamina","staminaMax"}) do
		local v = plr:GetAttribute(k)
		if type(v) == "number" then max = v end
	end
	return total, max
end

fn.tpExit = function()
	local e = pick(W_EXIT, 6000)
	if e then travel(e.CFrame) notify(T("n_go_exit"), 6034684930) else notify(T("n_no_exit"), 6034684930) end
end

fn.tpGun = function()
	local w, d = pick(W_WEAPON, 6000)
	if w then travel(w.CFrame) notify(T("n_gun", math.floor(d)), 6023426926) else notify(T("n_no_gun"), 6023426926) end
end

fn.tpTask = function()
	local t, d = pick(W_TASK, 6000)
	if t then travel(t.CFrame) notify(T("n_task", math.floor(d)), 6031099776) else notify(T("n_no_task"), 6031099776) end
end

fn.tpHide = function()
	local h = pick(W_HIDE, 6000)
	if h then travel(h.CFrame) notify(T("n_hide_go"), 6035047409) else notify(T("n_no_hide"), 6035047409) end
end

fn.tpSafe = function()
	local _, _, r = P()
	if not r then return end
	local best, bd = nil, 80
	for _, d in ipairs(world) do
		if d and d.Parent then
			local n = string.lower(d.Name)
			local safe = string.find(n, "hide", 1, true) or string.find(n, "locker", 1, true) or string.find(n, "corner", 1, true) or string.find(n, "table", 1, true) or string.find(n, "crate", 1, true)
			if safe then
				local dd = dist(r, d)
				if dd < bd then best, bd = d, dd end
			end
		end
	end
	if best then travel(best.CFrame) notify(T("n_safe"), 6035047409) else notify(T("n_no_safe"), 6035047409) end
end

fn.tpMonster = function()
	local p = nearestMonster(99999) or topMonster()
	local tr = p and rootOf(p)
	if tr then travel(tr.CFrame) notify(T("n_monster", p.Name), 6034684930) else notify(T("n_no_monster"), 6034684930) end
end

fn.tpPlayer = function()
	if st.alvo == "Nenhum" then notify(T("n_pick_player")) return end
	local p = sv.Players:FindFirstChild(st.alvo)
	local tr = p and rootOf(p)
	if tr then travel(tr.CFrame) notify(T("n_tped", p.Name)) else notify(T("n_player_off")) end
end

fn.savePos = function()
	local _, _, r = P()
	if r then fn.pos = r.CFrame notify(T("n_saved")) end
end

fn.backPos = function()
	if fn.pos then travel(fn.pos) notify(T("n_returning")) else notify(T("n_nothing_saved")) end
end

fn.panic = function()
	local e = pick(W_EXIT, 6000)
	if e then travel(e.CFrame) else press(Enum.KeyCode.Space) end
	act("esc", {"escape","exit","door","gate","leave"}, nil, 0.1)
	for _ = 1, 5 do press(Enum.KeyCode.Space, 0.02) end
	notify(T("n_panic"), 4483362458)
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
	fn.stamAttr = {}
	for _, k in ipairs({"Stamina","stamina","Stam","Energy"}) do
		local v = plr:GetAttribute(k)
		if type(v) == "number" then fn.stamAttr[k] = v end
	end
	for _, k in ipairs({"StaminaMax","MaxStamina","staminaMax"}) do
		local v = plr:GetAttribute(k)
		if type(v) == "number" then fn.stamMax = v end
	end
end

fn.hitApply = function()
	local _, _, r = P()
	if not r then return end
	if not fn.base then fn.base = r.Size end
	r.Size = fn.base * st.hitScale
end

fn.hitOff = function()
	local _, _, r = P()
	if r and fn.base then r.Size = fn.base end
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
			bb.Size = UDim2.fromOffset(160, 26)
			bb.AlwaysOnTop = true
			bb.MaxDistance = 2000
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
		if p ~= plr and p.Character then
			if st.espMonster and isMonster(p) then
				mark(p.Character, Color3.fromRGB(255, 60, 60), T("tag_monster"))
			elseif st.espPlayers then
				mark(p.Character, Color3.fromRGB(80, 255, 130), p.Name)
			end
		end
	end
	if st.espMonster then
		local any = false
		for _, p in ipairs(sv.Players:GetPlayers()) do
			if p ~= plr and isMonster(p) then any = true end
		end
		if not any then
			local t = topMonster()
			if t and t.Character then mark(t.Character, Color3.fromRGB(255, 140, 60), T("tag_probable")) end
		end
	end
	if st.espExit then
		local e = pick(W_EXIT, 6000)
		if e then mark(e, Color3.fromRGB(255, 220, 0), T("tag_exit")) end
	end
	if st.espWeapon then
		local w = pick(W_WEAPON, 260)
		if w then mark(w, Color3.fromRGB(0, 220, 255), T("tag_weapon")) end
	end
	if st.espTask then
		local t = pick(W_TASK, 320)
		if t then mark(t, Color3.fromRGB(200, 120, 255), T("tag_task")) end
	end
	if st.espCoin then
		local c = pick(W_COIN, 140)
		if c then mark(c, Color3.fromRGB(255, 190, 40), T("tag_coin")) end
	end
	if st.espHide then
		local h = pick(W_HIDE, 160)
		if h then mark(h, Color3.fromRGB(120, 220, 255), T("tag_hide")) end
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
			if not st.autoRespawn then return end
			task.delay(3, function()
				if not st.autoRespawn or stop then return end
				act("start", {"respawn","replay","play","ready","start"}, nil, 1)
			end)
		end))
	end
	if st.infStam then task.delay(0.8, fn.stamLock) end
	if st.noclip then
		for _, d in ipairs(c:GetDescendants()) do
			pcall(function() if d:IsA("BasePart") then d.CanCollide = false end end)
		end
	end
	if st.fly then task.delay(0.5, function() fn.flySet(true) end) end
	if st.hitbox then task.delay(0.9, fn.hitApply) end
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
		local n = v.n or #v
		for i = 1, math.min(n, 6) do out[#out + 1] = ser(v[i], d + 1) end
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
	spyBox.CanvasSize = UDim2.new(0, 0, 0, 0)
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
		if spyBox then spyBox:ClearAllChildren() spyBox.CanvasSize = UDim2.new() end
	end)
	mkBtn(T("spy_list"), 208, function()
		spyLog = {}
		if spyBox then spyBox:ClearAllChildren() end
		for _, e in ipairs(scan("RemoteEvent", {""}, true)) do spyAdd("EVENT " .. e:GetFullName(), {}) end
		for _, f in ipairs(scan("RemoteFunction", {""}, true)) do spyAdd("FUNC " .. f:GetFullName(), {}) end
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
		f.Size = UDim2.fromOffset(240, 26)
		f.Position = UDim2.new(0, 14, 0, 14)
		f.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
		f.BackgroundTransparency = 0.25
		f.BorderSizePixel = 0
		f.Font = Enum.Font.GothamBold
		f.TextSize = 12
		f.TextColor3 = Color3.fromRGB(190, 220, 255)
		f.Text = "SUDO-monkey v" .. VERSION .. " | " .. lang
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

local MODES = {"Padrão","Universal","Remote","Prompt","Clique","Touch","Broadcast"}

local function setMany(list, value)
	for _, k in ipairs(list) do
		if ui[k] then pcall(function() ui[k]:Set(value) end) end
	end
end

fn.applyState = function()
	local _, h = P()
	if h then h.WalkSpeed = st.speed and st.speedTarget or 16 end
	if st.fly then fn.flySet(true) end
	if st.hitbox then fn.hitApply() end
	if st.infStam then fn.stamLock() end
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
	local tEng = Window:CreateTab(T("tab_engine"), 6034684930)
	local tMove = Window:CreateTab(T("tab_move"), 6023426926)
	local tApe = Window:CreateTab(T("tab_bot"), 6031099776)
	local tMon = Window:CreateTab(T("tab_hunt"), 6034684930)
	local tVis = Window:CreateTab(T("tab_visual"), 6035047409)
	local tTp = Window:CreateTab(T("tab_tp"), 6023426926)
	local tX = Window:CreateTab(T("tab_extra"), 4483362458)

	tHome:CreateSection(T("sec_status"))
	ui.lbRole = tHome:CreateLabel(T("lb_role"))
	ui.lbPhase = tHome:CreateLabel(T("lb_phase"))
	ui.lbMon = tHome:CreateLabel(T("lb_monster"))
	ui.lbExit = tHome:CreateLabel(T("lb_exit"))
	ui.lbAlive = tHome:CreateLabel(T("lb_alive"))
	ui.lbNear = tHome:CreateLabel(T("lb_near"))
	ui.lbDet = tHome:CreateLabel(T("lb_detect"))
	ui.lbStam = tHome:CreateLabel(T("lb_stam"))
	ui.lbUp = tHome:CreateLabel(T("lb_uptime"))

	tHome:CreateSection(T("sec_base"))
	ui.antiafk = tHome:CreateToggle({Name = T("t_antiafk"), CurrentValue = st.antiAfk, Flag = "antiafk", Callback = function(v) st.antiAfk = v end})
	ui.respawn = tHome:CreateToggle({Name = T("t_respawn"), CurrentValue = st.autoRespawn, Flag = "respawn", Callback = function(v) st.autoRespawn = v end})
	ui.bright = tHome:CreateToggle({Name = T("t_bright"), CurrentValue = st.fullbright, Flag = "bright", Callback = function(v)
		st.fullbright = v
		local L = sv.Lighting
		if v then
			fn.lb = {L.Brightness, L.ClockTime, L.FogEnd, L.Ambient, L.GlobalShadows}
			L.Brightness = 3
			L.ClockTime = 14
			L.FogEnd = 1e5
			L.GlobalShadows = false
			L.Ambient = Color3.fromRGB(160, 160, 160)
		elseif fn.lb then
			L.Brightness = fn.lb[1]
			L.ClockTime = fn.lb[2]
			L.FogEnd = fn.lb[3]
			L.Ambient = fn.lb[4]
			L.GlobalShadows = fn.lb[5]
		end
	end})
	ui.noclip = tHome:CreateToggle({Name = T("t_noclip"), CurrentValue = st.noclip, Flag = "noclip", Callback = function(v) st.noclip = v end})
	tHome:CreateKeybind({Name = T("b_panic"), CurrentKeybind = "X", HoldToInteract = false, Flag = "panic", Callback = function() fn.panic() end})

	tHome:CreateSection(T("sec_presets"))
	tHome:CreateButton({Name = T("b_preset_monkey"), Callback = function()
		setMany({"spd","sprint","leap","stam","rag","esc","task","pick","brk","dodge","atk","hide"}, true)
		if ui.spdv then pcall(function() ui.spdv:Set(95) end) end
		notify(T("n_preset_monkey"), 6031099776)
	end})
	tHome:CreateButton({Name = T("b_preset_monster"), Callback = function()
		setMany({"spd","sprint","leap","stam","rag","grab","catch","atk","stun","cam","hit"}, true)
		if ui.spdv then pcall(function() ui.spdv:Set(120) end) end
		notify(T("n_preset_monster"), 6034684930)
	end})
	tHome:CreateButton({Name = T("b_preset_legit"), Callback = function()
		setMany({"esc","task","pick","brk","respawn","antiafk"}, true)
		setMany({"spd","fly","grab","cam","tracer","hit"}, false)
		notify(T("n_preset_legit"), 4483362458)
	end})
	tHome:CreateButton({Name = T("b_off_all"), Callback = function()
		for _, o in pairs(ui) do pcall(function() o:Set(false) end) end
		notify(T("n_all_off"))
	end})

	tEng:CreateSection(T("sec_strategy"))
	tEng:CreateParagraph({Title = T("brand"), Content = T("p_engine")})
	mkDrop(tEng, {Name = T("d_mode"), Options = MODES, CurrentOption = {st.mode}, MultipleOptions = false, Flag = "mode", Callback = function(o)
		st.mode = type(o) == "table" and o[1] or o
	end})
	tEng:CreateSlider({Name = T("s_radius"), Range = {8, 60}, Increment = 2, Suffix = " st", CurrentValue = st.radius, Flag = "radius", Callback = function(v) st.radius = v end})
	tEng:CreateSlider({Name = T("s_rate"), Range = {0.5, 3}, Increment = 0.25, Suffix = "x", CurrentValue = st.loopRate, Flag = "rate", Callback = function(v) st.loopRate = v end})
	tEng:CreateToggle({Name = "Broadcast", CurrentValue = st.bcast, Flag = "bcast", Callback = function(v) st.bcast = v end})

	tEng:CreateSection(T("sec_diag"))
	ui.lbStat = tEng:CreateLabel(T("lb_stats"))
	tEng:CreateButton({Name = T("b_zero"), Callback = function()
		stats = {}
		notify(T("n_zeroed"))
	end})
	tEng:CreateButton({Name = T("b_rescan"), Callback = function()
		reg = {}
		notify(T("n_cache"))
	end})
	tEng:CreateButton({Name = T("b_test"), Callback = function()
		local m = nearestMonster(99999) or topMonster()
		if m then act("test", {"attack","hit","grab","interact"}, m, 0) notify(T("n_test", m.Name)) else notify(T("n_no_target")) end
	end})

	tMove:CreateSection(T("sec_move"))
	ui.spd = tMove:CreateToggle({Name = T("t_speed"), CurrentValue = st.speed, Flag = "spd", Callback = function(v) fn.speedSet(v) end})
	ui.spdv = tMove:CreateSlider({Name = T("s_speed"), Range = {20, 250}, Increment = 5, Suffix = " st", CurrentValue = st.speedTarget, Flag = "spdv", Callback = function(v)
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
	ui.fly = tMove:CreateToggle({Name = T("t_fly"), CurrentValue = st.fly, Flag = "fly", Callback = function(v) fn.flySet(v) end})
	tMove:CreateSlider({Name = T("s_fly"), Range = {20, 300}, Increment = 5, Suffix = " f", CurrentValue = st.flySpeed, Flag = "flyv", Callback = function(v) st.flySpeed = v end})
	ui.hit = tMove:CreateToggle({Name = T("t_hitbox"), CurrentValue = st.hitbox, Flag = "hit", Callback = function(v)
		st.hitbox = v
		if v then fn.hitApply() else fn.hitOff() end
	end})
	tMove:CreateSlider({Name = T("s_hit"), Range = {1, 5}, Increment = 0.5, Suffix = "x", CurrentValue = st.hitScale, Flag = "hits", Callback = function(v)
		st.hitScale = v
		if st.hitbox then fn.hitApply() end
	end})
	tMove:CreateButton({Name = T("b_reset_char"), Callback = function()
		local _, h = P()
		if h then h.Health = 0 end
	end})

	tApe:CreateSection(T("sec_flee"))
	ui.esc = tApe:CreateToggle({Name = T("t_esc"), CurrentValue = st.autoEscape, Flag = "esc", Callback = function(v) st.autoEscape = v end})
	mkDrop(tApe, {Name = T("d_escm"), Options = {"Teleporte","Corrida","Híbrido"}, CurrentOption = {fn.escMode}, MultipleOptions = false, Flag = "escm", Callback = function(o)
		fn.escMode = type(o) == "table" and o[1] or o
	end})
	mkDrop(tApe, {Name = T("d_mode_esc"), Options = MODES, CurrentOption = {fn.mode_esc or "Padrão"}, MultipleOptions = false, Flag = "mode_esc", Callback = function(o)
		fn.mode_esc = type(o) == "table" and o[1] or o
	end})
	ui.task = tApe:CreateToggle({Name = T("t_task"), CurrentValue = st.autoTask, Flag = "task", Callback = function(v) st.autoTask = v end})
	mkDrop(tApe, {Name = T("d_mode_task"), Options = MODES, CurrentOption = {fn.mode_task or "Padrão"}, MultipleOptions = false, Flag = "mode_task", Callback = function(o)
		fn.mode_task = type(o) == "table" and o[1] or o
	end})
	ui.pick = tApe:CreateToggle({Name = T("t_pick"), CurrentValue = st.autoPick, Flag = "pick", Callback = function(v) st.autoPick = v end})
	ui.coin = tApe:CreateToggle({Name = T("t_coin"), CurrentValue = st.autoCoin, Flag = "coin", Callback = function(v) st.autoCoin = v end})
	ui.hide = tApe:CreateToggle({Name = T("t_hide"), CurrentValue = st.autoHide, Flag = "hide", Callback = function(v) st.autoHide = v end})
	tApe:CreateSlider({Name = T("s_hide"), Range = {15, 200}, Increment = 5, Suffix = " st", CurrentValue = st.hideRange, Flag = "hider", Callback = function(v) st.hideRange = v end})
	ui.dodge = tApe:CreateToggle({Name = T("t_dodge"), CurrentValue = st.autoDodge, Flag = "dodge", Callback = function(v) st.autoDodge = v end})
	tApe:CreateSlider({Name = T("s_dodge"), Range = {6, 40}, Increment = 2, Suffix = " st", CurrentValue = st.dodgeRange, Flag = "dodgev", Callback = function(v) st.dodgeRange = v end})
	ui.brk = tApe:CreateToggle({Name = T("t_brk"), CurrentValue = st.autoStruggle, Flag = "brk", Callback = function(v) st.autoStruggle = v end})
	ui.atk = tApe:CreateToggle({Name = T("t_atk"), CurrentValue = st.autoAtk, Flag = "atk", Callback = function(v) st.autoAtk = v end})
	mkDrop(tApe, {Name = T("d_mode_atk"), Options = MODES, CurrentOption = {fn.mode_atk or "Padrão"}, MultipleOptions = false, Flag = "mode_atk", Callback = function(o)
		fn.mode_atk = type(o) == "table" and o[1] or o
	end})
	ui.abil = tApe:CreateToggle({Name = T("t_ability"), CurrentValue = st.autoAbility, Flag = "abil", Callback = function(v) st.autoAbility = v end})
	ui.quest = tApe:CreateToggle({Name = T("t_quest"), CurrentValue = st.autoQuest, Flag = "quest", Callback = function(v) st.autoQuest = v end})
	ui.skip = tApe:CreateToggle({Name = T("t_skip"), CurrentValue = st.autoSkip, Flag = "skip", Callback = function(v) st.autoSkip = v end})
	ui.talk = tApe:CreateToggle({Name = T("t_talk"), CurrentValue = st.autoTalk, Flag = "talk", Callback = function(v) st.autoTalk = v end})
	tApe:CreateButton({Name = T("b_panic"), Callback = function() fn.panic() end})

	tApe:CreateSection(T("sec_rescue"))
	ui.save = tApe:CreateToggle({Name = T("t_save"), CurrentValue = st.autoSave, Flag = "save", Callback = function(v) st.autoSave = v end})
	tApe:CreateSlider({Name = T("s_save"), Range = {10, 90}, Increment = 5, Suffix = " st", CurrentValue = st.saveRange, Flag = "saver", Callback = function(v) st.saveRange = v end})
	tApe:CreateButton({Name = T("b_free_ally"), Callback = function()
		local best, bd, r = nil, 220, select(3, P())
		for _, p in ipairs(sv.Players:GetPlayers()) do
			if p ~= plr and not isMonster(p) and grabbedOf(p) then
				local tr = rootOf(p)
				if tr and r then
					local dd = dist(r, tr)
					if dd < bd then best, bd = p, dd end
				end
			end
		end
		local tr = best and rootOf(best)
		if tr then
			travel(tr.CFrame)
			act("free", {"free","save","rescue","help","unstun"}, best, 0.1)
			notify(T("n_rescuing", best.Name))
		else
			notify(T("n_nobody"))
		end
	end})
	tApe:CreateButton({Name = T("b_pass_weapon"), Callback = function()
		act("drop", {"drop","pass","give","transfer"}, nil, 0.1)
		press(Enum.KeyCode.G)
		notify(T("n_weapon_dropped"))
	end})

	tApe:CreateSection(T("sec_round"))
	ui.start = tApe:CreateToggle({Name = T("t_start"), CurrentValue = st.autoStart, Flag = "start", Callback = function(v) st.autoStart = v end})
	ui.vote = tApe:CreateToggle({Name = T("t_vote"), CurrentValue = st.autoVote, Flag = "vote", Callback = function(v) st.autoVote = v end})
	mkDrop(tApe, {Name = T("d_vote"), Options = {"Survival","Flee","Infection"}, CurrentOption = {fn.voto}, MultipleOptions = false, Flag = "votem", Callback = function(o)
		fn.voto = type(o) == "table" and o[1] or o
	end})

	tApe:CreateSection(T("sec_rewards"))
	ui.daily = tApe:CreateToggle({Name = T("t_daily"), CurrentValue = st.autoDaily, Flag = "daily", Callback = function(v) st.autoDaily = v end})
	ui.gift = tApe:CreateToggle({Name = T("t_gift"), CurrentValue = st.autoGift, Flag = "gift", Callback = function(v) st.autoGift = v end})
	ui.shop = tApe:CreateToggle({Name = T("t_shop"), CurrentValue = st.autoShop, Flag = "shop", Callback = function(v) st.autoShop = v end})
	ui.redeem = tApe:CreateToggle({Name = T("t_redeem"), CurrentValue = st.autoRedeem, Flag = "redeem", Callback = function(v) st.autoRedeem = v end})
	tApe:CreateButton({Name = T("b_claim"), Callback = function()
		act("claim", {"claim","reward","daily","quest"}, nil, 0.2)
		notify(T("n_claim"))
	end})
	tApe:CreateInput({Name = T("i_code"), PlaceholderText = "...", RemoveTextAfterFocusLost = false, Flag = "code", Callback = function(v) fn.code = v end})
	tApe:CreateButton({Name = T("b_redeem"), Callback = function()
		if not fn.code or fn.code == "" then notify(T("n_code_empty")) return end
		act("code", {"code","redeem","promo"}, nil, 0.1)
		notify(T("n_code_sent", fn.code))
	end})

	tMon:CreateSection(T("sec_detect"))
	tMon:CreateParagraph({Title = T("sec_detect"), Content = T("p_detect")})
	ui.lbScore = tMon:CreateLabel(T("lb_score"))
	tMon:CreateButton({Name = T("b_fix_monster"), Callback = function()
		local p = sv.Players:FindFirstChild(st.alvo) or topMonster()
		if p then
			fn.override = p
			clearESP()
			buildESP()
			notify(T("n_monster_set", p.Name))
		else
			notify(T("n_no_monster"))
		end
	end})
	tMon:CreateButton({Name = T("b_clear_fix"), Callback = function()
		fn.override = nil
		clearESP()
		buildESP()
		notify(T("n_fix_cleared"))
	end})
	tMon:CreateButton({Name = T("b_scan"), Callback = function()
		local lines = {}
		for _, p in ipairs(sv.Players:GetPlayers()) do
			if p ~= plr then table.insert(lines, p.Name .. "=" .. scoreOf(p)) end
		end
		if ui.lbScore then ui.lbScore:Set(#lines > 0 and table.concat(lines, "  ") or T("lb_score")) end
	end})

	tMon:CreateSection(T("sec_hunt"))
	ui.grab = tMon:CreateToggle({Name = T("t_grab"), CurrentValue = st.autoGrab, Flag = "grab", Callback = function(v) st.autoGrab = v end})
	mkDrop(tMon, {Name = T("d_mode_grab"), Options = MODES, CurrentOption = {fn.mode_grab or "Padrão"}, MultipleOptions = false, Flag = "mode_grab", Callback = function(o)
		fn.mode_grab = type(o) == "table" and o[1] or o
	end})
	tMon:CreateSlider({Name = T("s_grab"), Range = {6, 80}, Increment = 2, Suffix = " st", CurrentValue = st.grabRange, Flag = "grange", Callback = function(v) st.grabRange = v end})
	ui.catch = tMon:CreateToggle({Name = T("t_catch"), CurrentValue = st.autoCatch, Flag = "catch", Callback = function(v) st.autoCatch = v end})
	ui.stun = tMon:CreateToggle({Name = T("t_stun"), CurrentValue = st.autoStun, Flag = "stun", Callback = function(v) st.autoStun = v end})
	tMon:CreateSlider({Name = T("s_stun"), Range = {8, 60}, Increment = 2, Suffix = " st", CurrentValue = st.stunRange, Flag = "stunr", Callback = function(v) st.stunRange = v end})
	tMon:CreateSlider({Name = T("s_atk"), Range = {8, 60}, Increment = 2, Suffix = " st", CurrentValue = st.atkReach, Flag = "atkr", Callback = function(v) st.atkReach = v end})
	ui.freeze = tMon:CreateToggle({Name = T("t_freeze"), CurrentValue = st.freezeMon, Flag = "freeze", Callback = function(v) st.freezeMon = v end})
	tMon:CreateButton({Name = T("b_grab_manual"), Callback = function()
		local p = nearMonkey(st.grabRange)
		if p then act("grab", {"grab","catch","capture","snatch"}, p, 0.05) notify(T("n_grab", p.Name)) else notify(T("n_no_reach")) end
	end})
	tMon:CreateButton({Name = T("b_expand"), Callback = function()
		local n = 0
		for _, d in ipairs(workspace:GetDescendants()) do
			pcall(function()
				if d:IsA("ProximityPrompt") then
					d.MaxActivationDistance = math.max(d.MaxActivationDistance, st.grabRange + 20)
					n = n + 1
				end
			end)
		end
		notify(T("n_prompt_expand", n))
	end})

	tVis:CreateSection(T("sec_esp"))
	ui.espp = tVis:CreateToggle({Name = T("t_espp"), CurrentValue = st.espPlayers, Flag = "espp", Callback = function(v) st.espPlayers = v clearESP() buildESP() end})
	ui.espm = tVis:CreateToggle({Name = T("t_espm"), CurrentValue = st.espMonster, Flag = "espm", Callback = function(v) st.espMonster = v clearESP() buildESP() end})
	ui.espe = tVis:CreateToggle({Name = T("t_espe"), CurrentValue = st.espExit, Flag = "espe", Callback = function(v) st.espExit = v clearESP() buildESP() end})
	ui.espw = tVis:CreateToggle({Name = T("t_espw"), CurrentValue = st.espWeapon, Flag = "espw", Callback = function(v) st.espWeapon = v clearESP() buildESP() end})
	ui.espt = tVis:CreateToggle({Name = T("t_espt"), CurrentValue = st.espTask, Flag = "espt", Callback = function(v) st.espTask = v clearESP() buildESP() end})
	ui.espc = tVis:CreateToggle({Name = T("t_espc"), CurrentValue = st.espCoin, Flag = "espc", Callback = function(v) st.espCoin = v clearESP() buildESP() end})
	ui.esph = tVis:CreateToggle({Name = T("t_esph"), CurrentValue = st.espHide, Flag = "esph", Callback = function(v) st.espHide = v clearESP() buildESP() end})
	ui.tags = tVis:CreateToggle({Name = T("t_tags"), CurrentValue = st.tags, Flag = "tags", Callback = function(v) st.tags = v clearESP() buildESP() end})
	ui.tracer = tVis:CreateToggle({Name = T("t_tracer"), CurrentValue = st.tracer, Flag = "tracer", Callback = function(v) st.tracer = v clearESP() buildESP() end})
	tVis:CreateButton({Name = T("b_clear_esp"), Callback = function()
		clearESP()
		notify(T("n_esp_cleared"))
	end})

	tVis:CreateSection(T("sec_cam"))
	ui.cam = tVis:CreateToggle({Name = T("t_cam"), CurrentValue = st.camLock, Flag = "cam", Callback = function(v) st.camLock = v end})
	tVis:CreateSlider({Name = T("s_fov"), Range = {50, 120}, Increment = 2, Suffix = "°", CurrentValue = 70, Flag = "fov", Callback = function(v)
		cam.FieldOfView = v
	end})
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

	tTp:CreateSection(T("sec_short"))
	tTp:CreateButton({Name = T("b_tp_exit"), Callback = function() fn.tpExit() end})
	tTp:CreateButton({Name = T("b_tp_task"), Callback = function() fn.tpTask() end})
	tTp:CreateButton({Name = T("b_tp_gun"), Callback = function() fn.tpGun() end})
	tTp:CreateButton({Name = T("b_tp_monster"), Callback = function() fn.tpMonster() end})
	tTp:CreateButton({Name = T("b_tp_hide"), Callback = function() fn.tpHide() end})
	tTp:CreateButton({Name = T("b_tp_safe"), Callback = function() fn.tpSafe() end})
	tTp:CreateButton({Name = T("b_save_pos"), Callback = function() fn.savePos() end})
	tTp:CreateButton({Name = T("b_back_pos"), Callback = function() fn.backPos() end})

	tTp:CreateSection(T("sec_players"))
	ui.ddPlayers = mkDrop(tTp, {Name = T("d_target"), Options = {"Nenhum"}, CurrentOption = {st.alvo}, MultipleOptions = false, Flag = "alvo", Callback = function(o)
		st.alvo = type(o) == "table" and o[1] or o
	end})
	tTp:CreateButton({Name = T("b_refresh"), Callback = function()
		local list = {"Nenhum"}
		for _, p in ipairs(sv.Players:GetPlayers()) do
			if p ~= plr then table.insert(list, p.Name) end
		end
		if ui.ddPlayers then pcall(function() ui.ddPlayers:Refresh(list) end) end
	end})
	tTp:CreateButton({Name = T("b_tp_player"), Callback = function() fn.tpPlayer() end})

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
		pcall(function() sv.TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, plr) end)
	end})
	tX:CreateButton({Name = T("b_hop"), Callback = function()
		task.spawn(function()
			local ok, res = pcall(function()
				return sv.HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?limit=100"))
			end)
			if not ok or not res or not res.data then notify(T("n_hop_fail")) return end
			for _, s in ipairs(res.data) do
				if s.playing < s.maxPlayers and s.id ~= game.JobId then
					pcall(function() sv.TeleportService:TeleportToPlaceInstance(game.PlaceId, s.id, plr) end)
					return
				end
			end
			notify(T("n_hop_none"))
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
	if Window then pcall(function() Window:Destroy() end) Window = nil end
	ui = {}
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
	panel.Size = UDim2.fromOffset(470, 330)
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

	local hint = Instance.new("TextLabel")
	hint.Size = UDim2.new(1, 0, 0, 18)
	hint.Position = UDim2.fromOffset(0, 74)
	hint.BackgroundTransparency = 1
	hint.Font = Enum.Font.Gotham
	hint.TextSize = 11
	hint.TextColor3 = Color3.fromRGB(120, 118, 145)
	hint.Text = T("pick_lang_sub")
	hint.Parent = panel

	local grid = Instance.new("Frame")
	grid.Size = UDim2.new(1, -40, 0, 170)
	grid.Position = UDim2.fromOffset(20, 100)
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
		b.AutoButtonColor = true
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
	clearESP()
	pcall(function() if Window then Window:Destroy() end end)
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

keep(sv.Players.PlayerAdded:Connect(function(p)
	keep(p.CharacterAdded:Connect(function()
		task.wait(0.7)
		if not stop and (st.espPlayers or st.espMonster) then buildESP() end
	end))
end))

keep(plr.Idled:Connect(function()
	if not st.antiAfk or stop then return end
	press(Enum.KeyCode.Space)
end))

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
		local m = nearestMonster(500) or topMonster()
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
		if st.noclip then
			local c = plr.Character
			if c then
				for _, d in ipairs(c:GetDescendants()) do
					if d:IsA("BasePart") and d.CanCollide then d.CanCollide = false end
				end
			end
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
			for k, v in pairs(fn.stamAttr or {}) do pcall(function() plr:SetAttribute(k, v) end) end
		end
	end
end))

task.spawn(function()
	local acc = 0
	while not stop do
		task.wait(0.15)
		acc = acc + 0.15
		if acc >= 1.5 then
			acc = 0
			if st.espExit or st.espWeapon or st.espTask or st.espCoin or st.espHide or st.autoEscape or st.autoCoin or st.autoHide then refreshWorld() end
		end
	end
end)

task.spawn(function()
	while not stop do
		task.wait(0.1 * (2 - st.loopRate))
		local _, _, r = P()
		if r then
			if st.autoEscape then
				local e = pick(W_EXIT, 6000)
				if e then
					local d = dist(r, e)
					if fn.escMode == "Teleporte" then
						if d > 10 then travel(e.CFrame) end
					elseif fn.escMode == "Corrida" then
						if d > 8 then r.AssemblyLinearVelocity = r.AssemblyLinearVelocity + (e.Position - r.Position).Unit * 44 end
					else
						if d > 45 then travel(e.CFrame)
						elseif d > 8 then r.AssemblyLinearVelocity = r.AssemblyLinearVelocity + (e.Position - r.Position).Unit * 46 end
					end
					act("esc", {"escape","exit","door","gate","leave"}, nil, 0.6)
					if d < 12 then
						for _, dsc in ipairs(e:GetDescendants()) do
							pcall(function() if dsc:IsA("ProximityPrompt") then firePrompt(dsc) end end)
						end
					end
				else
					act("esc", {"escape","start"}, nil, 1)
				end
			end
			if st.autoTask then
				local t = pick(W_TASK, st.radius + 4)
				act("task", {"fuse","task","puzzle","valve","repair","fix","button","lever"}, nil, 0.8)
				if t and dist(r, t) > 12 then r.AssemblyLinearVelocity = r.AssemblyLinearVelocity + (t.Position - r.Position).Unit * 30 end
			end
			if st.autoPick then
				local w = pick(W_WEAPON, st.radius + 8)
				act("pick", {"pickup","pick","equip","take","interact"}, nil, 0.8)
				if w and dist(r, w) > 10 then r.AssemblyLinearVelocity = r.AssemblyLinearVelocity + (w.Position - r.Position).Unit * 26 end
			end
			if st.autoCoin then
				local k = pick(W_COIN, 60)
				if k then travel(k.CFrame) act("coin", {"coin","collect","pickup"}, nil, 0.5) end
			end
			if st.autoHide then
				local hb = pick(W_HIDE, st.hideRange)
				if hb then
					if dist(r, hb) > 6 then r.AssemblyLinearVelocity = r.AssemblyLinearVelocity + (hb.Position - r.Position).Unit * 34 end
					act("hide", {"hide","hiding","enter","climb","use"}, nil, 0.9)
				end
			end
			if st.autoAtk then
				local m = nearestMonster(st.atkReach + 4)
				local tr = m and rootOf(m)
				if tr then clickAt(tr.Position) else vclick() end
			end
			if st.autoStruggle and grabbed() then
				for _ = 1, 6 do press(Enum.KeyCode.Space, 0.015) end
				act("brk", {"struggle","break","mash","free"}, nil, 0.2)
			end
			if st.autoGrab then
				local p, d = nearMonkey(st.grabRange)
				if p then
					local tr = rootOf(p)
					act("grab", {"grab","catch","capture","snatch"}, p, 0.3)
					if tr then clickAt(tr.Position) end
					if st.autoCatch and d then
						if tr then r.AssemblyLinearVelocity = r.AssemblyLinearVelocity + (tr.Position - r.Position).Unit * math.min(d, 14) end
					end
				end
			elseif st.autoCatch then
				local p = nearMonkey(400)
				local tr = p and rootOf(p)
				if tr then r.AssemblyLinearVelocity = r.AssemblyLinearVelocity + (tr.Position - r.Position).Unit * 12 end
			end
			if st.autoStun then
				local m = nearestMonster(st.stunRange)
				local tr = m and rootOf(m)
				if tr then
					act("stun", {"attack","hit","stun","shoot","fire"}, m, 0.3)
					clickAt(tr.Position)
					r.AssemblyLinearVelocity = r.AssemblyLinearVelocity + (tr.Position - r.Position).Unit * 10
				end
			end
			if st.freezeMon then
				local m = nearestMonster(70)
				local tr = m and rootOf(m)
				if tr then tr.AssemblyLinearVelocity = Vector3.zero end
			end
			if st.autoSave then
				local best, bd = nil, st.saveRange
				for _, p in ipairs(sv.Players:GetPlayers()) do
					if p ~= plr and not isMonster(p) and grabbedOf(p) then
						local tr = rootOf(p)
						if tr then
							local dd = dist(r, tr)
							if dd < bd then best, bd = p, dd end
						end
					end
				end
				local tr = best and rootOf(best)
				if tr then
					travel(tr.CFrame)
					act("free", {"free","save","rescue","help","unstun"}, best, 0.4)
					clickAt(tr.Position)
				end
			end
			if st.autoDodge then
				local p, d = nearMonkey(st.dodgeRange)
				if p and d and d < st.dodgeRange then
					press(Enum.KeyCode.Space)
					local tr = rootOf(p)
					if tr then r.AssemblyLinearVelocity = r.AssemblyLinearVelocity + (r.Position - tr.Position).Unit * 22 + Vector3.new(0, 18, 0) end
				end
			end
			if st.autoQuest then act("quest", {"quest","whistle","objective","accept"}, nil, 1.5) end
			if st.autoAbility then act("abil", {"ability","skill","power","special"}, nil, 1) end
			if st.autoTalk then act("talk", {"talk","hand","emote","wave"}, nil, 3) end
			if st.autoStart then act("start", {"start","ready","begin","play"}, nil, 1.5) end
			if st.autoSkip then
				act("skip", {"skip","cutscene","tutorial","continue"}, nil, 1)
				press(Enum.KeyCode.Space)
			end
			if st.autoVote and fn.voto then act("vote", {"vote"}, nil, 2) end
			if st.autoDaily then act("daily", {"daily","login","claim","reward"}, nil, 4) end
			if st.autoGift then act("gift", {"group","gift","reward"}, nil, 5) end
			if st.autoShop then act("shop", {"buy","purchase","shop"}, nil, 3) end
			if st.autoRedeem and fn.code and fn.code ~= "" then act("code", {"code","redeem"}, nil, 5) end
		end
	end
end)

task.spawn(function()
	while not stop do
		task.wait(1)
		if st.espPlayers or st.espMonster or st.espExit or st.espWeapon or st.espTask or st.espCoin or st.espHide then buildESP() end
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
		local role, mode, mon, alive = T("st_monkey"), "--", T("st_none"), 0
		if isMonster(plr) then role = T("st_monster") end
		for _, p in ipairs(sv.Players:GetPlayers()) do
			local c = p.Character
			local hh = c and c:FindFirstChildOfClass("Humanoid")
			if hh and hh.Health > 0 then
				alive = alive + 1
				if isMonster(p) then mon = p.Name end
			end
		end
		local rv = plr:GetAttribute("Mode") or plr:GetAttribute("GameMode")
		if type(rv) == "string" then mode = rv end
		local exitObj = pick(W_EXIT, 6000)
		local phase = exitObj and T("st_exit") or T("st_preexit")
		if grabbed() then phase = T("st_dead") end
		local nm, nd = nearestMonster(500)
		local det = T("st_none")
		if fn.override then det = T("st_fixed", fn.override.Name)
		elseif nm then det = T("st_points", math.floor(scoreOf(nm)))
		else
			local t = topMonster()
			if t then det = T("st_probable", t.Name) end
		end
		local cur, max = staminaOf()
		local stamTxt = T("lb_stam")
		if cur then
			stamTxt = T("lb_stam"):gsub("%-%-", math.floor(cur) .. (max and ("/" .. math.floor(max)) or ""))
		end
		local statTxt = {}
		for k, v in pairs(stats) do table.insert(statTxt, k .. "=" .. v) end
		table.sort(statTxt)
		local _, _, rr = P()
		pcall(function()
			if ui.lbRole then ui.lbRole:Set(T("lb_role", role)) end
			if ui.lbPhase then ui.lbPhase:Set(T("lb_phase", phase)) end
			if ui.lbMon then ui.lbMon:Set(T("lb_monster", mon)) end
			if ui.lbAlive then ui.lbAlive:Set(T("lb_alive", alive)) end
			if ui.lbNear then ui.lbNear:Set(T("lb_near", nm and (nm.Name .. " " .. math.floor(nd) .. "m") or "--")) end
			if ui.lbDet then ui.lbDet:Set(T("lb_detect", det)) end
			if ui.lbStam then ui.lbStam:Set(stamTxt) end
			if ui.lbStat then ui.lbStat:Set(#statTxt > 0 and table.concat(statTxt, "  ") or T("lb_stats")) end
			if ui.lbExit then ui.lbExit:Set(exitObj and rr and (T("lb_exit") .. " " .. math.floor(dist(rr, exitObj)) .. "m") or T("lb_exit") .. " " .. T("st_searching")) end
			if ui.lbUp then ui.lbUp:Set(T("lb_uptime", math.floor(os.clock() - startedAt) .. "s")) end
			if ui.lbLang then ui.lbLang:Set(T("lb_lang") .. " " .. LOCALES[lang].label) end
		end)
	end
end)

refreshWorld()
getgenv().SUDO_MONKEY = {gui = nil, links = links, stop = false, unload = fn.unload}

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