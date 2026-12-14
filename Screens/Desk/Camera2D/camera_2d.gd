extends Camera2D

enum Direction{
	CENTER = 0,
	DOWN,
	LEFT,
	RIGHT,
}


var can_move_camera : bool = false
var looking : Direction = Direction.CENTER


func _ready() -> void:
	GlobalGameEvents.confirm_button.connect(turn_moment)
	GlobalGameEvents.skip_button.connect(turn_moment)
	GlobalGameEvents.turn_finalized.connect(can_move)


func can_move() -> void:
	can_move_camera = true


func lock_camera() -> void:
	can_move_camera = false


# Called when an Input is detected
func _input(event: InputEvent) -> void:
	if can_move_camera:
		match looking:
			Direction.CENTER:
				if event.is_action_pressed("ui_down"):
					move(Direction.DOWN)
					looking = Direction.DOWN
				if event.is_action_pressed("ui_left"):
					move(Direction.LEFT)
					looking = Direction.LEFT
				if event.is_action_pressed("ui_right"):
					move(Direction.RIGHT)
					looking = Direction.RIGHT
			Direction.LEFT:
				if event.is_action_pressed("ui_right"):
					move(Direction.RIGHT)
					looking = Direction.CENTER
			Direction.RIGHT:
				if event.is_action_pressed("ui_left"):
					move(Direction.LEFT)
					looking = Direction.CENTER
			Direction.DOWN:
				if event.is_action_pressed("ui_up"):
					move(Direction.CENTER)
					looking = Direction.CENTER


func move(direction : Direction) -> void:
	match direction:
		Direction.CENTER:
			position.y -= 2160
		Direction.DOWN:
			position.y += 2160
		Direction.LEFT:
			position.x -= 640
		Direction.RIGHT:
			position.x += 640


func turn_moment() -> void:
	lock_camera()
	move(Direction.CENTER)
	looking = Direction.CENTER
