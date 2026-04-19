extends NodeState

@export var player: Player
@export var animationTree: AnimationTree

@export var animation_player: AnimationPlayer
@export var hit_component_collision: CollisionShape2D

var animation_finished: bool


func on_animation_finished(): # Funçao chamado por AnimationPlayer
	animation_finished = true


func _on_process(_delta : float) -> void:
	animationTree.set("parameters/chopping/blend_position", player.player_direction)


func _on_physics_process(_delta : float) -> void:
	# Reposicionando colisão com base na direação
	if player.player_direction == Vector2.UP:
		hit_component_collision.position = Vector2(0,-16)
	elif player.player_direction == Vector2.RIGHT:
		hit_component_collision.position = Vector2(7,-3)
	elif player.player_direction == Vector2.DOWN:
		hit_component_collision.position = Vector2(0,2)
	elif player.player_direction == Vector2.LEFT:
		hit_component_collision.position = Vector2(-7,-3)


func _on_next_transitions() -> void:
	if animation_finished:
		transition.emit('walk')


func _on_enter() -> void:
	player.is_used_tool = true


func _on_exit() -> void:
	player.is_used_tool = false
	animation_finished = false
