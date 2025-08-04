extends Control

@export var name_string := ""
var _uppercase_alphabet = [
		"A", "B", "C", "D", "E", "F", "G", "H", "I",
		"J", "K", "L", "M", "N", "O", "P", "Q", "R",
		"S", "T", "U", "V", "W", "X", "Y", "Z", "1",
		"2", "3", "4", "5", "6", "7", "8", "9", "0", " "]
var _current_list = _uppercase_alphabet
var _active_letter = 0
var _current_character = 0
var _completed = false;


func _process(_delta: float) -> void:
	if _active_letter == 0:
		$Letter1.text = _current_list[_current_character]
		$UpButton.position.x = $Letter1.position.x
		$DownButton.position.x = $Letter1.position.x
	elif _active_letter == 1:
		$Letter2.text = _current_list[_current_character]
		$UpButton.position.x = $Letter2.position.x
		$DownButton.position.x = $Letter2.position.x
	else:
		$Letter3.text = _current_list[_current_character]
		$UpButton.position.x = $Letter3.position.x
		$DownButton.position.x = $Letter3.position.x


func _on_down_button_pressed() -> void:
	if _current_character == 0:
		_current_character = 36
	else:
		_current_character -= 1


func _on_up_button_pressed() -> void:
	if _current_character == 36:
		_current_character = 0
	else:
		_current_character += 1


func _on_right_button_pressed() -> void:
	if _active_letter == 2:
		_active_letter = 0
	else:
		_active_letter += 1


func _on_left_button_pressed() -> void:
	if _active_letter == 0:
		_active_letter = 2
	else:
		_active_letter -= 1


func _on_scoring_completed() -> void:
	_completed = true
