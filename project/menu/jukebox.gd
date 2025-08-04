extends AudioStreamPlayer

var music = preload("res://rhinoceros_music.mp3")


func _ready() -> void:
	self.stream = music
	self.play()
	self.volume_db = -30
