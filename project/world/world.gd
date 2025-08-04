extends Node2D

signal movement_pressed

const  SPEED := 600
var _picked_up := false;
var _paused := false;
var _completed := false;
var _in_elevator_area := false;
var _alive := true;
var _movement_time_start := 0.0
var _time_now := 0.0
var _left_input_events
var _right_input_events
var _jump_input_events
var _crouch_input_events


func _process(delta: float) -> void:
	if $Crusher.crushed == true and _alive:
		$Crusher.crushed = false
		_alive = false
		_time_stopped()
		$Player.queue_free()
		$Camera2D/Button.visible=true
	
	
	if Input.is_action_just_pressed("reset"):
		_on_button_pressed()
	
	if Input.is_action_just_pressed("pause"):
		if _paused == true:
			_paused = false
			_renable_movement()
			$Camera2D/ControlsLabel.text = "P to Pause"
			if _completed == false:
				$Camera2D/Label.visible=false
				$Camera2D/Button.visible=false
				$Camera2D/MainMenu.visible=false
		else:
			_paused = true
			_disable_movement()
			$Camera2D/Label.visible=true
			$Camera2D/Label.text = "Paused!"
			$Camera2D/MainMenu.visible=true
			$Camera2D/Button.visible=true
			$Camera2D/ControlsLabel.text = "P to Unpause
					W, Up, Space to Jump
					A, Left for left
					D, Right for right
					S, Down, Ctrl to crouch"
					
	var _direction := Input.get_axis("go_left", "go_right")
	if _in_elevator_area == false and _alive:
		if _direction:
			if Input.is_action_just_pressed("go_left") or Input.is_action_just_pressed("go_right"):
				movement_pressed.emit()
			if(_time_now - _movement_time_start > .5):
				$Camera2D.position.x += SPEED * _direction * delta
		else:
			$Camera2D.position.x = move_toward($Camera2D.position.x, $Player.position.x, 10)
		$Camera2D.position.x = clamp($Camera2D.position.x, $Player.position.x - 96, $Player.position.x + 96)
		$Camera2D.position.y = $Player.position.y
	else:
		if _alive:
			$Camera2D.position.x = lerp($Camera2D.position.x,\
			$ElevatorArea/ElevatorCameraTarget.global_position.x, 0.1)
			$Camera2D.position.y = $Player.position.y


func _on_area_2d_body_entered(_body: Node2D) -> void:
	if _picked_up == true:
		_time_stopped()
		_goal_reached()
		_completed = true


func _on_button_pressed() -> void:
	if _paused == true:
		_renable_movement()
	get_tree().reload_current_scene()


func _on_pickup_body_entered(_body: Node2D) -> void:
	if not _picked_up:
		$PickUp/AudioStreamPlayer.play()
	_picked_up = true
	$"PickUp".visible=false


func _disable_movement() -> void:
	_left_input_events = InputMap.action_get_events("go_left")
	_right_input_events = InputMap.action_get_events("go_right")	
	_jump_input_events = InputMap.action_get_events("jump")
	_crouch_input_events = InputMap.action_get_events("crouch")
	InputMap.action_erase_events("go_left")
	InputMap.action_erase_events("go_right")	
	InputMap.action_erase_events("jump")
	InputMap.action_erase_events("crouch")


func _renable_movement() -> void:
	for input_event in _left_input_events:
		InputMap.action_add_event("go_left",input_event)
	for input_event in _right_input_events:
		InputMap.action_add_event("go_right",input_event)
	for input_event in _jump_input_events:
		InputMap.action_add_event("jump",input_event)
	for input_event in _crouch_input_events:
		InputMap.action_add_event("crouch",input_event)


func _on_movement_pressed() -> void:
	_movement_time_start = Time.get_unix_time_from_system()


func _on_elevator_area_body_entered(body: Node2D) -> void:
	if _alive:
		if body == $Player:
			print("in elevator")
			_in_elevator_area = true


func _on_elevator_area_body_exited(body: Node2D) -> void:
	if _alive:
		if body == $Player:
			print("left elevator")
			_in_elevator_area = false


func _time_stopped() -> void:
	get_tree().call_group("scoring", "on_time_stopped")


func _goal_reached() -> void:
	get_tree().call_group("scoring", "goal_reached")


func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://menu/main_menu.tscn")
