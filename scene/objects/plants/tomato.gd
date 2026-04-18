extends Node2D

var wheat_scene = preload("res://scene/objects/collectable/tomato.tscn")

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var gpu_particles_2d: GPUParticles2D = $GPUParticles2D
@onready var ground_cycle_component: GroundCycleComponent = $GroundCycleComponent
@onready var hurt_component: HurtComponent = $HurtComponent

var ground_state: DataTypes.GroundStates = DataTypes.GroundStates.Seed

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ground_cycle_component.maturity.connect(on_maturity) # sinal "atingiu maturidade"
	ground_cycle_component.harvesting.connect(on_harvesting) # sinal "pronto para colheita"

	hurt_component.hurt.connect(on_hurt)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	sprite_2d.frame = ground_cycle_component.get_current_ground_state()


func on_maturity() -> void:
	pass

func on_harvesting() -> void:
	var wheat_instance = wheat_scene.instantiate() as Node2D
	wheat_instance.global_position = global_position
	get_parent().add_child(wheat_instance)
	queue_free()

func on_hurt(hit_damage: int) -> void:
	ground_cycle_component.watering = true
	gpu_particles_2d.emitting = true
