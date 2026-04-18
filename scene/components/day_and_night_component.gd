extends CanvasModulate

@export var gradient_day_and_night: GradientTexture1D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	DayAndNightManager.game_time.connect(on_game_time)

# Tem magica aq (nao rela)
func on_game_time(time: float):
	var sample_value: float = 0.5 * (sin(time - PI * 0.5) + 1)
	color = gradient_day_and_night.gradient.sample(sample_value)
	
	#print(sample_value,color)
