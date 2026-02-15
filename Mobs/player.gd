extends CharacterBody2D

@export var normal_speed: int = 200
@export var boost_speed: int = 300

var can_boost: bool = true
var boosting: bool = false
var boost_timer: float = 0.0

func _process(delta):
	if boosting:
		boost_timer -= delta
		if boost_timer <= 0:
			boosting = false
			print("Boost ended")

func _physics_process(delta):
	# Получаем направление движения
	var direction_x = Input.get_axis("move_left", "move_right")
	var direction_y = Input.get_axis("move_up", "move_down")
	
	# Выбираем текущую скорость
	var current_speed = boost_speed if boosting else normal_speed
	
	# Применяем скорость
	velocity.x = direction_x * current_speed
	velocity.y = direction_y * current_speed
	
	move_and_slide()

func _input(event):
	if event.is_action_pressed("shift") and can_boost and not boosting:
		start_boost()

func start_boost():
	boosting = true
	boost_timer = 1.0
	can_boost = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	# Проверяем, что в финиш вошел именно игрок
	if body.name == "Player": # или используйте группы: body.is_in_group("player")
		# Перезагружаем текущую сцену
		await get_tree().create_timer(2.0)
		get_tree().change_scene_to_file("res://Lavels/menu.tscn")
