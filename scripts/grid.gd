extends GridContainer

const SLOT_SIZE = 32
@export var slot_texture: PackedScene
@export var empty_slot_texture: PackedScene
@export var dimensions: Vector2i
@export var grid_requirements: Array[int]
var grid_data: Array[Node] = []
# Make sure this is matching the position in the transform
var START_POS_X = 149
var START_POS_Y = 124

func _ready() -> void:
	create_grid()
	init_grid_data()

func get_index_from_grid_coords(pos: Vector2i) -> int:
	return pos.y + pos.x * columns

func get_index_from_mouse_coords(pos: Vector2) -> int:
	var top_left_x = START_POS_X - dimensions.x * SLOT_SIZE / 2
	var top_left_y = START_POS_Y - dimensions.y * SLOT_SIZE / 2
	global_position = Vector2(top_left_x, top_left_y)
	var column = int((pos.x - top_left_x) / SLOT_SIZE)
	var row = int((pos.y - top_left_y) / SLOT_SIZE)
	return get_index_from_grid_coords(Vector2i(row, column))

func get_item_from_coords(pos:Vector2i) -> Node:
	var index = get_index_from_mouse_coords(pos)
	if index >= len(grid_data):
		return null
	var domino = grid_data[index]
	grid_data[index] = null
	return domino

func create_grid() -> void:
	self.columns = dimensions.x
	for y in dimensions.y:
		for x in dimensions.x:
			if grid_requirements[get_index_from_grid_coords(Vector2i(x, y))] == -1:
				var grid_slot = empty_slot_texture.instantiate()
				add_child(grid_slot)
			else:
				var grid_slot = slot_texture.instantiate()
				add_child(grid_slot)

func init_grid_data() -> void:
	grid_data.resize(dimensions.x * dimensions.y)
	grid_data.fill(null)
