class_name GroundCycleComponent
extends Node

@export var current_ground_state: DataTypes.GroundStates = DataTypes.GroundStates.Germination
@export_range(5, 10) var days_until_harvest = 5
@export var initial_index_sprite: int

var starting_day: int
var current_day: int

var watering: bool
var ground_state_index: int

signal maturity
signal harvesting

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	DayAndNightManager.time_tick_day.connect(on_time_tick_day)
	ground_state_index += initial_index_sprite


func on_time_tick_day(day: int) -> void:
	if watering:
		if starting_day == 0:
			starting_day = day

		grow_plant()
		watering = false


func grow_plant() -> void:
	if current_ground_state == DataTypes.GroundStates.Harvesting:
		return
	
	current_ground_state += 1
	ground_state_index = initial_index_sprite + (current_ground_state - 1) #GAMBIARRA! TENHA VERGONHA
	
	if current_ground_state == DataTypes.GroundStates.Harvesting:
		harvesting.emit()

	# Debug
	var name = DataTypes.GroundStates.keys()[current_ground_state]
	print("GroundState: ", name)
	print("CurrentGroundState: ", current_ground_state)
	print("GroundStateIndex: ", ground_state_index)


func get_current_ground_state() -> DataTypes.GroundStates:
	return ground_state_index



## Estados da plantação
#func ground_states(starting_day: int, current_day: int) -> void:
	#if current_ground_state == DataTypes.GroundStates.Maturity:
		#return
	#if current_ground_state == DataTypes.GroundStates.Harvesting: # Gambiarra! Tenha vergonha
		#return
#
	#var num_states: int = 5
#
	##var ground_days_passed: int = (current_day - starting_day)
	##var ground_state_index: int = ground_days_passed % num_states
#
	#ground_state_index += 1
	#current_ground_state = initial_index_sprite + ground_state_index
#
	#if current_ground_state == DataTypes.GroundStates.Maturity:
		#maturity.emit() # emite sinal


## Estado de colheita 
#func harvest_state(starting_day: int, current_day: int) -> void:
	#if current_ground_state == DataTypes.GroundStates.Harvesting:
		#return
#
	#var days_passed = (current_day - starting_day) % days_until_harvest
	#
	#if days_passed == days_until_harvest - 1:
		#current_ground_state = DataTypes.GroundStates.Harvesting
		#harvesting.emit() # Emite sinal
