extends Area2D

func _on_Finish_body_entered(body):
	# Проверяем, что в финиш вошел именно игрок
	if body.name == "Player":
		# Перезагружаем текущую сцену
		return
