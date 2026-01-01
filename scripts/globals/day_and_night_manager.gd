extends Node

const MINUTES_PER_DAY: int = 24 * 60
const MINUTES_PER_HOUR: int = 60
const GAME_MINUTE_DURATION: float = TAU / MINUTES_PER_DAY

var initial_day: int = 1
var initial_hour: int = 6
var initial_minute: int = 0

var current_day: int
var current_hour: int 
var current_minute: int

var time: float
var game_speed: float = 1000 # TESTE

signal game_time(time: float)
signal time_tick(day: int, hour: int, minute: int)
signal time_tick_day(day: int) 


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_initial_minutes()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time += delta * game_speed * GAME_MINUTE_DURATION
	game_time.emit(time)
	recalculate_time()


func set_initial_minutes() -> void:
	var initial_total_minutes = initial_day * MINUTES_PER_DAY + (initial_hour * MINUTES_PER_HOUR) + initial_minute

	time = initial_total_minutes * GAME_MINUTE_DURATION

func recalculate_time() -> void:
	var total_minutes: int = int(time / GAME_MINUTE_DURATION)
	var day: int = int(total_minutes / MINUTES_PER_DAY)
	var current_day_minutes: int = total_minutes % MINUTES_PER_DAY
	var hour: int = int(current_day_minutes / MINUTES_PER_HOUR)
	var minute: int = int(total_minutes % MINUTES_PER_HOUR)
	
	time_tick.emit(day, hour, minute)
	time_tick_day.emit(day)
