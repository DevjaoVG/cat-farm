extends NodeState

@export var player: Player
@export var animationTree: AnimationTree


func _on_process(_delta : float) -> void:
	player.move_and_slide()
	animationTree.set("parameters/walk/blend_position", player.player_direction)


func _on_physics_process(_delta : float) -> void:
	var direction: Vector2 = GameInputsEvents.movement_inputs()
	
	if direction != Vector2.ZERO:
		player.player_direction = direction

	player.velocity = direction.normalized() * 50


func _on_next_transitions() -> void:
	if !GameInputsEvents.is_movement_inputs():
		transition.emit("idle")


func _on_enter() -> void:
	pass


func _on_exit() -> void:
	pass
