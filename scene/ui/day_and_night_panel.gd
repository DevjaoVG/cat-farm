extends Control

@onready var day_label: Label = $DayPanel/MarginContainer/DayLabel
@onready var time_label: Label = $TimePanel/MarginContainer/TimeLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	DayAndNightManager.time_tick.connect(on_time_tick)


func on_time_tick(day: int, hour: int, minute: int) -> void:
	day_label.text = "day " + str(day)
	time_label.text = "%02d:%02d" % [hour, minute]
