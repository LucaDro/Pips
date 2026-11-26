extends VBoxContainer

@export var dominoes_data: Array[domino_data] = []
@export var domino_scene: PackedScene
@onready var grid: GridContainer = %Grid
@onready var slots: GridContainer = %DominoSlots

func _ready() -> void:
	slots.create_slots(dominoes_data)
	for domino in dominoes_data:
		add_domino(domino)

func add_domino(data) -> void:
	var domino = domino_scene.instantiate()
	domino.data = data
	add_child.call_deferred(domino)
	slots.add_domino_to_list(domino)
	domino.get_placed(slots.get_slots_coords_from_domino(domino))

func pick_item_from_mouse_pos() -> Node:
	var pos = get_global_mouse_position()
	if pos.y > 250:
		print("its doing a thing here")
		return slots.get_item_from_coords(pos)
	else:
		return grid.get_item_from_coords(pos)

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT && event.is_pressed():
			#var mouse_coords = get_global_mouse_position()
			#print(mouse_coords)
			#print(grid.get_index_from_mouse_coords(mouse_coords))
			#print()
			var held_item = get_tree().get_first_node_in_group("held_item")
			if !held_item:
				print("mouse pos: ", get_global_mouse_position())
				var item = pick_item_from_mouse_pos()
				if !item:
					return
				item.get_picked_up()
			else:
				pass
