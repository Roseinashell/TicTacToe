extends GridContainer

@export var turn_label: Label

var is_x_turn := true
var board := []

func _ready():
	board.resize(9)
	for i in range(9):
		board[i] = ""


func register_move(cell: Button):
	var index := cell.get_index()

	if is_x_turn:
		cell.icon = cell.x_texture
		board[index] = "X"
		turn_label.text = "O Turn"
	else:
		cell.icon = cell.o_texture
		board[index] = "O"
		turn_label.text = "X Turn"

	if check_winner():
		end_game()
		return

	is_x_turn = not is_x_turn

func check_winner() -> bool:
	var wins = [
		[0,1,2], [3,4,5], [6,7,8],
		[0,3,6], [1,4,7], [2,5,8],
		[0,4,8], [2,4,6]
	]

	for line in wins:
		var a = board[line[0]]
		var b = board[line[1]]
		var c = board[line[2]]

		if a != "" and a == b and b == c:
			turn_label.text = a + " Wins!"
			return true

	return false

func end_game():
	for cell in get_children():
		cell.disabled = true
