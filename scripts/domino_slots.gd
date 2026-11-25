extends GridContainer

@export var empty_domino_slot_texture: PackedScene
@onready var num_dominoes: int
var dominoes: Array[domino_data] = []
var SLOT_SIZE_X = 64
var SLOT_SIZE_Y = 32
var H_SEPERATION = 16
var V_SEPERATION = 16
# Make sure this is matching the position in the transform
var START_POS_X = 149
var START_POS_Y = 377

func set_starting_global_position() -> void:
	var rows = ceil(num_dominoes / columns)
	var x_coord = columns * SLOT_SIZE_X + (columns-1) * H_SEPERATION
	var y_coord = rows * SLOT_SIZE_Y + (rows-1) * V_SEPERATION
	global_position = Vector2(START_POS_X - (x_coord/2), START_POS_Y - (y_coord/2))

func create_slots(dominoes_data) -> void:
	print(dominoes_data)
	dominoes = dominoes_data
	self.num_dominoes = len(dominoes)
	self.columns = ceil(sqrt(num_dominoes))
	set_starting_global_position()
	for i in range(num_dominoes):
		var empty_domino_slot = empty_domino_slot_texture.instantiate()
		add_child(empty_domino_slot)

func get_slots_coords_from_domino(domino) -> Vector2i:
	var index = dominoes.find(domino.data)
	var row = index / columns
	var column = index % columns
	var x_coord = column * SLOT_SIZE_X + column * H_SEPERATION
	var y_coord = row * SLOT_SIZE_Y + row * V_SEPERATION
	return Vector2i(global_position) + Vector2i(x_coord, y_coord)
