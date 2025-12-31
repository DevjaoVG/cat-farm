class_name GroundCycleComponent
extends Node

@export var current_ground_state: DataTypes.GroundStates = DataTypes.GroundStates.Seed
@export_range(5, 10) var days_until_harvest = 5

var watering: bool
var starting_day: int
var current_day: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	DayAndNightManager.time_tick_day.connect(on_time_tick_day)


func on_time_tick_day(day: int) -> void:
	if watering:
		if current_day == 0:
			starting_day = day
	
	ground_states(starting_day, day)

func ground_states(starting_day: int, current_day: int) -> void:
	if current_ground_state == DataTypes.GroundStates.Maturity:
		return
	
	var num_states: int = 5
	var ground_days_passed: int = (current_day - starting_day)
	var ground_state_index: int = ground_days_passed
	
	current_ground_state = ground_state_index 
	
	#print("StartDay: ", starting_day, "currentDay: ", current_day)
	print("daysPassed: ", ground_days_passed, " groundIndex: ", current_ground_state)


func get_current_ground_state() -> DataTypes.GroundStates:
	return current_ground_state
