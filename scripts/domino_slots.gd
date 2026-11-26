extends GridContainer

@export var empty_domino_slot_texture: PackedScene
@onready var num_dominoes: int
var slot_filled: Array[bool] = []
var dominoes_data: Array[domino_data] = []
var dominoes: Array[Node] = []
var SLOT_SIZE_X = 64
var SLOT_SIZE_Y = 32
var H_SEPERATION = 16
var V_SEPERATION = 16
# Make sure this is matching the position in the transform
var START_POS_X = 149
var START_POS_Y = 377

func set_starting_global_position() -> void:
	var rows = ceil(float(num_dominoes) / columns)
	var x_coord = columns * SLOT_SIZE_X + (columns-1) * H_SEPERATION
	var y_coord = rows * SLOT_SIZE_Y + (rows-1) * V_SEPERATION
	global_position = Vector2(START_POS_X - (x_coord/2), START_POS_Y - (y_coord/2))

func create_slots(domino_list) -> void:
	dominoes_data = domino_list
	self.num_dominoes = len(dominoes_data)
	self.columns = ceil(sqrt(num_dominoes))
	set_starting_global_position()
	for i in range(num_dominoes):
		var empty_domino_slot = empty_domino_slot_texture.instantiate()
		add_child(empty_domino_slot)
		slot_filled.append(true)

func add_domino_to_list(domino: Node) -> void:
	dominoes.append(domino)
	return

func get_index_from_slot_coords(pos: Vector2i) -> int:
	return pos.y + pos.x * columns

func get_slots_coords_from_domino(domino) -> Vector2i:
	var index = dominoes_data.find(domino.data)
	var row = index / columns
	var column = index % columns
	var x_coord = column * SLOT_SIZE_X + column * H_SEPERATION
	var y_coord = row * SLOT_SIZE_Y + row * V_SEPERATION
	return Vector2i(global_position) + Vector2i(x_coord, y_coord)

func get_item_from_coords(pos: Vector2) -> Node:
	var relative_pos_x = pos.x - global_position.x
	var relative_pos_y = pos.y - global_position.y
	var column = int(relative_pos_x / (SLOT_SIZE_X + H_SEPERATION))
	var row = int(relative_pos_y / (SLOT_SIZE_Y + V_SEPERATION))
	var lower_bound_x = column * (SLOT_SIZE_X + H_SEPERATION)
	var upper_bound_x = column * (SLOT_SIZE_X + H_SEPERATION) + SLOT_SIZE_X
	var lower_bound_y = row * (SLOT_SIZE_Y + V_SEPERATION)
	var upper_bound_y = row * (SLOT_SIZE_Y + V_SEPERATION) + SLOT_SIZE_Y
	if relative_pos_x > lower_bound_x and relative_pos_x < upper_bound_x:
		if relative_pos_y > lower_bound_y and relative_pos_y < upper_bound_y:
			var index = get_index_from_slot_coords(Vector2i(row, column))
			if index >= len(dominoes):
				return null
			return dominoes[index] if slot_filled[index] else null
	return null
