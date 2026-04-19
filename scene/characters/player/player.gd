class_name Player
extends CharacterBody2D

@export var current_tool : DataTypes.Tools = DataTypes.Tools.None # Armazena ferramenta atual

@onready var hit_component: HitComponent = $HitComponent
@onready var hit_component_collision: CollisionShape2D = $HitComponent/HitComponentCollision


var player_direction: Vector2 # Vetor de direções
var is_used_tool: bool 

func _ready() -> void:
	ToolManager.tool_selected.connect(on_tool_selected)


func on_tool_selected(tool: DataTypes.Tools) -> void:
	current_tool = tool
	hit_component.current_tool = current_tool
	
	#Debug
	print(current_tool)
