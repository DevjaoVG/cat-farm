extends Node

@export var player: Player
@export var dirt_tile_map: TileMapLayer

#cenas da plantações
var tomato_plant_scene = preload("res://scene/objects/plants/tomato.tscn")
var wheat_plant_scene = preload("res://scene/objects/plants/wheat.tscn")

#config terrenos
var terrain_set: int = 0
var terrain: int = 1

#config logica
var mouse_position: Vector2
var cell_position: Vector2i
var dirt_cell_source_id: int
var local_cell_position: Vector2
var distance: float


#Verificando ferramenta
func _unhandled_input(event: InputEvent) -> void: 
	if event.is_action_pressed("hit"):
		if ToolManager.selected_tool == DataTypes.Tools.AxeWood:
			get_cell() 
			add_plant_scene()


# Calculando o local do terreno
func get_cell() -> void:
	#verificando posição da celula (Tile) com base no mouse
	mouse_position = dirt_tile_map.get_local_mouse_position()
	cell_position = dirt_tile_map.local_to_map(mouse_position)
	
	#verificando o id com base na posição da celula
	dirt_cell_source_id = dirt_tile_map.get_cell_source_id(cell_position)
	
	#distancia do jogador com base na posição da celula
	local_cell_position = dirt_tile_map.map_to_local(cell_position)
	distance = player.global_position.distance_to(local_cell_position)
	
	#Debug
	#print("mousePosition: ", mouse_position, " local_cell_position", local_cell_position)
	#print("cellSourdIDGrass: ", grass_cell_source_id, " Distance", distance)
	#print("cellSourdIDDirt: ", dirt_cell_source_id, " Distance", distance)


# adiciona terreno labrado
func add_plant_scene() -> void:
	if dirt_cell_source_id > 0:
		dirt_tile_map.set_cells_terrain_connect([cell_position], terrain_set, terrain, true)
		var wheat_instance = wheat_plant_scene.instantiate() as Node2D
		wheat_instance.global_position = local_cell_position
		get_parent().find_child("CropsFields").add_child(wheat_instance)
