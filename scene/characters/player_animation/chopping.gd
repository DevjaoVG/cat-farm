extends NodeState

@export var player: Player
@export var animationTree: AnimationTree

@export var animation_player: AnimationPlayer


var animation_finished: bool

func on_animation_finished(): # Funçao chamado por AnimationPlayer
	animation_finished = true


func _on_process(_delta : float) -> void:
	animationTree.set("parameters/chopping/blend_position", player.player_direction)


func _on_physics_process(_delta : float) -> void:
	pass


func _on_next_transitions() -> void:
	if animation_finished:
		transition.emit('walk')


func _on_enter() -> void:
	player.is_used_tool = true


func _on_exit() -> void:
	player.is_used_tool = false
	animation_finished = false
