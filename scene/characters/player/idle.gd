extends NodeState

@export var player: Player
@export var animationTree: AnimationTree


func _on_process(_delta : float) -> void:
	animationTree.set("parameters/idle/blend_position", player.player_direction)


func _on_physics_process(_delta : float) -> void:
	pass


func _on_next_transitions() -> void:
	GameInputsEvents.movement_inputs()
	
	if GameInputsEvents.is_movement_inputs():
		transition.emit("walk")
	
	if player.current_tool == DataTypes.Tools.AxeWood && GameInputsEvents.is_used_tool():
		transition.emit("chopping")
		
	if player.current_tool == DataTypes.Tools.TillGround && GameInputsEvents.is_used_tool():
		transition.emit("tilling")
		
	if player.current_tool == DataTypes.Tools.WaterCrops && GameInputsEvents.is_used_tool():
		transition.emit("watering")

func _on_enter() -> void:
	pass


func _on_exit() -> void:
	pass
