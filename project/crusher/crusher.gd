extends CharacterBody2D

var speed = 50


func start(_position, _direction):
	rotation = _direction
	position = _position
	velocity = Vector2(speed, 0).rotated(rotation)


func _physics_process(delta):
	if velocity.y > 0:
		velocity.y = 300
	else:
		velocity.y = -50
	
	var collision = move_and_collide(velocity * delta)
	if collision:
		if collision.get_collider().name != "Player":
			velocity = velocity.bounce(collision.get_normal())
