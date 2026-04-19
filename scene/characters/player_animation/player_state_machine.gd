class_name PlayerStateMachine
extends Node

# ──────────────────────────────────────────────
# Estados possíveis do jogador
# ──────────────────────────────────────────────
enum State {
	IDLE,
	WALK,
	USE_TOOL,
}

# ──────────────────────────────────────────────
# Referências
# ──────────────────────────────────────────────
var player: Player
var animation_tree: AnimationTree

# ──────────────────────────────────────────────
# Estado atual
# ──────────────────────────────────────────────
var current_state: State = State.IDLE
var previous_state: State = State.IDLE

# ──────────────────────────────────────────────
# Inicialização
# ──────────────────────────────────────────────
func setup(p: Player, anim_tree: AnimationTree) -> void:
	player = p
	animation_tree = anim_tree
	_enter_state(State.IDLE)

# ──────────────────────────────────────────────
# Chamado a cada frame pelo Player
# ──────────────────────────────────────────────
func update(delta: float) -> void:
	var next_state := _resolve_state()
	if next_state != current_state:
		_transition(next_state)
	_update_state(delta)

# ──────────────────────────────────────────────
# Decide qual estado deve estar ativo
# ──────────────────────────────────────────────
func _resolve_state() -> State:
	if player.is_used_tool and player.current_tool != DataTypes.Tools.None:
		return State.USE_TOOL
	if GameInputsEvents.is_movement_inputs():
		return State.WALK
	return State.IDLE

# ──────────────────────────────────────────────
# Executa a transição entre estados
# ──────────────────────────────────────────────
func _transition(new_state: State) -> void:
	_exit_state(current_state)
	previous_state = current_state
	current_state = new_state
	_enter_state(new_state)

# ──────────────────────────────────────────────
# Lógica de entrada em cada estado
# ──────────────────────────────────────────────
func _enter_state(state: State) -> void:
	match state:
		State.IDLE:
			animation_tree.set("parameters/state/transition_request", "idle")
		State.WALK:
			animation_tree.set("parameters/state/transition_request", "walk")
		State.USE_TOOL:
			_enter_use_tool_state()

func _enter_use_tool_state() -> void:
	match player.current_tool:
		DataTypes.Tools.TillGround:
			animation_tree.set("parameters/state/transition_request", "tilling")
		#DataTypes.Tools.WaterCrops:
			#animation_tree.set("parameters/state/transition_request", "watering")
		#DataTypes.Tools.AxeWood:
			#animation_tree.set("parameters/state/transition_request", "axe")
		#DataTypes.Tools.Sword:
			#animation_tree.set("parameters/state/transition_request", "sword")
		_:
			animation_tree.set("parameters/state/transition_request", "idle")

# ──────────────────────────────────────────────
# Lógica de saída de cada estado
# ──────────────────────────────────────────────
func _exit_state(state: State) -> void:
	match state:
		State.USE_TOOL:
			# Reseta o flag de uso ao sair do estado de ferramenta
			player.is_used_tool = false

# ──────────────────────────────────────────────
# Lógica de atualização contínua por estado
# ──────────────────────────────────────────────
func _update_state(_delta: float) -> void:
	match current_state:
		State.IDLE:
			_sync_blend_position("parameters/idle/blend_position")
		State.WALK:
			_sync_blend_position("parameters/walk/blend_position")
		State.USE_TOOL:
			_sync_blend_position(_tool_blend_path())

# ──────────────────────────────────────────────
# Utilitários
# ──────────────────────────────────────────────
func _sync_blend_position(param_path: String) -> void:
	animation_tree.set(param_path, player.player_direction)

func _tool_blend_path() -> String:
	match player.current_tool:
		DataTypes.Tools.TillGround:        return "parameters/tilling/blend_position"
		#DataTypes.Tools.WateringCan: return "parameters/watering/blend_position"
		#DataTypes.Tools.Axe:        return "parameters/axe/blend_position"
		#DataTypes.Tools.Sword:      return "parameters/sword/blend_position"
		_:                          return "parameters/idle/blend_position"

func get_state_name() -> String:
	return State.keys()[current_state]
