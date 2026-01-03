extends Node

@export var player: Player
@export var grass_tile_map: TileMapLayer
@export var dirt_tile_map: TileMapLayer

#config terrenos
var terrain_set: int = 0
var terrain: int = 1

#config logica
var mouse_position: Vector2
var cell_position: Vector2i
var grass_cell_source_id: int
var dirt_cell_source_id: int
var local_cell_position: Vector2
var distance: float


#Verificando ferramenta
func _unhandled_input(event: InputEvent) -> void: 
	if event.is_action_pressed("hit"):
		if ToolManager.selected_tool == DataTypes.Tools.TillGround:
			get_cell() 
			remove_tilled_dirt()
			add_tilled_dirt()


# Calculando o local do terreno
func get_cell() -> void:
	#verificando posição da celula (Tile) com base no mouse
	mouse_position = grass_tile_map.get_local_mouse_position()
	cell_position = grass_tile_map.local_to_map(mouse_position)
	
	#verificando o id com base na posição da celula
	grass_cell_source_id = grass_tile_map.get_cell_source_id(cell_position)
	dirt_cell_source_id = dirt_tile_map.get_cell_source_id(cell_position)
	
	#distancia do jogador com base na posição da celula
	local_cell_position = grass_tile_map.map_to_local(cell_position)
	distance = player.global_position.distance_to(local_cell_position)
	
	#Debug
	#print("mousePosition: ", mouse_position, " local_cell_position", local_cell_position)
	#print("cellSourdIDGrass: ", grass_cell_source_id, " Distance", distance)
	#print("cellSourdIDDirt: ", dirt_cell_source_id, " Distance", distance)


# remove terreno labrado
func remove_tilled_dirt() -> void:
	if dirt_cell_source_id > 0:
		if grass_cell_source_id > 0 && distance < 20.0:
			dirt_tile_map.erase_cell(cell_position)

# adiciona terreno labrado
func add_tilled_dirt() -> void:
	if dirt_cell_source_id < 0:
		if grass_cell_source_id > 0 && distance < 20.0:
			dirt_tile_map.set_cells_terrain_connect([cell_position], terrain_set, terrain, true)
