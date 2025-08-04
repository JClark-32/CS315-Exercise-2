extends Control

signal completed

var _file_name = "res://leaderboard/leaderboard.JSON"
var _json_as_text = FileAccess.get_file_as_string(_file_name)
var _json_as_dict = JSON.parse_string(_json_as_text)
var _leaderboard = _json_as_dict
var _name_input := ""
var _final_time := 0.0
var _time_now := 0.0
var _time_stored := 0.0
var _total_paused := 0.0
var _time_start := 0.0
var _timer_stop := false;
var _started := false;


func _ready() -> void:
	print(_leaderboard)
	_get_leaderboard()
	
	
func _process(_delta: float) -> void:
	if not _started:
		if Input.is_action_just_pressed("go_left") or Input.is_action_just_pressed("go_right") or \
		Input.is_action_just_pressed("jump") or Input.is_action_just_pressed("crouch"):
			_time_start = Time.get_unix_time_from_system()
			_started = true
	
	_time_now = Time.get_unix_time_from_system()
	if Input.is_action_just_pressed("pause") and not _timer_stop:
		_time_stored = _time_now
		print(_time_stored)
		_timer_stop = true
	elif Input.is_action_just_pressed("pause") and _timer_stop:
		if _started:
			_time_stored = _time_now - _time_stored
			_total_paused += _time_stored
			_time_now = _time_stored
		_timer_stop = false
	
	if not _timer_stop and _started:
		var time_elapsed := _time_now - _time_start - _total_paused
		$TimerLabel.text = "%.3f" % time_elapsed
	
	
func _get_leaderboard() -> void:
	for i in _leaderboard:
		$Leaderboard/ScrollContainer/VBoxContainer/Label.text += str(i["User"], " ", i["Time"],"\n")


func on_time_stopped() -> void:
	_timer_stop = true


func goal_reached() -> void:
	_final_time = float($TimerLabel.text)
	completed.emit()
	$NameInput.visible=true
	

func _on_submit_button_pressed() -> void:
	$TimerLabel.visible = false
	_name_input = str($NameInput/Letter1.text,$NameInput/Letter2.text,$NameInput/Letter3.text)
	$NameInput.visible=false
	print(_name_input)
	_dict_to_json()
	$Leaderboard.visible=true


func _on_skip_button_pressed() -> void:
	$TimerLabel.visible=false
	$Leaderboard.visible=true


func _dict_to_json() -> void:
	var _dict_input = {"User": _name_input, "Time": _final_time, "Bonus": false}
	_leaderboard.append(_dict_input)
	var jstr = JSON.stringify(_leaderboard)
	var _file = FileAccess.open(_file_name, FileAccess.WRITE)
	_file.store_string(jstr)
	_file.close()


func _on_continue_button_pressed() -> void:
	get_tree().change_scene_to_file("res://menu/main_menu.tscn")
