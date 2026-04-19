extends PanelContainer

@onready var stone_label: Label = $MarginContainer/VBoxContainer/Stone/StoneLabel
@onready var log_label: Label = $MarginContainer/VBoxContainer/Log/LogLabel
@onready var wheat_label: Label = $MarginContainer/VBoxContainer/Wheat/WheatLabel
@onready var tomato_label: Label = $MarginContainer/VBoxContainer/Tomato/TomatoLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	InventoryManager.inventory_changed.connect(on_inventory_changed)
	
func on_inventory_changed() -> void:
	var inventory: Dictionary = InventoryManager.inventory
	print(inventory)

	if inventory.has("stone"):
		stone_label.text = str(inventory["stone"])
	if inventory.has("log"):
		log_label.text = str(inventory["log"])
	if inventory.has("wheat"):
		wheat_label.text = str(inventory["wheat"])
	if inventory.has("tomato"):
		tomato_label.text = str(inventory["tomato"])
