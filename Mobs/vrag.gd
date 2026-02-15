extends CharacterBody2D
var max_speed=150 + randi() % 50
func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	var direction =get_direction_to_player()
	velocity= max_speed*direction
	move_and_slide()
	
func get_direction_to_player():
	var finish=get_tree().get_first_node_in_group("finish") as Node2D
	if finish!= null:
		var y =(finish.global_position.y -global_position.y)
		return Vector2(0,y).normalized()
		# return (finish.global_position - self.global_position).normalized()
	return Vector2.ZERO
