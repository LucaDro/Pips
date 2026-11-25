extends VBoxContainer

@export var dominoes: Array[domino_data] = []
@export var domino_scene: PackedScene
@onready var grid: GridContainer = %Grid
@onready var slots: GridContainer = %DominoSlots

func _ready() -> void:
	slots.create_slots(dominoes)
	for domino in dominoes:
		add_domino(domino)

func add_domino(data) -> void:
	var domino = domino_scene.instantiate()
	domino.data = data
	add_child.call_deferred(domino)
	domino.get_placed(slots.get_slots_coords_from_domino(domino))

func pick_item_from_mouse_pos() -> Node:
	var pos = get_global_mouse_position()
	if pos.y > 250:
		return slots.get_item_from_coords(pos)
	else:
		return grid.get_item_from_coords(pos)

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT && event.is_pressed():
			var held_item = get_tree().get_first_node_in_group("held_item")
			if !held_item:
				pass
				
