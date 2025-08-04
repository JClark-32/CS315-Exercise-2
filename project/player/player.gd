extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const WALL_PUSHBACK = -90000
const ACCEL_RATE = 1500
var _is_crouching := false
var _is_moving := false
var _wall_jump := false
var _is_sliding := false
var _jump_slide_check := false
var _last_wall := ""


func _physics_process(delta: float) -> void:
	if not is_on_floor() and not is_on_wall():
		$Running.stop()
		if _is_crouching:
			if _jump_slide_check==false:
				$AnimatedSprite2D.play("jump_slide")
				_jump_slide_check=true
		else:
			_jump_slide_check=false
			$AnimatedSprite2D.play("jump")
		velocity += get_gravity() * delta
	if Input.is_action_just_pressed("jump"):
		if is_on_floor():
			velocity.y = JUMP_VELOCITY
			_last_wall = ""

	if Input.is_action_pressed("crouch"):
		if is_on_floor():
			if _is_moving == false:
				$AnimatedSprite2D.play("crouch")
			else:
				if _is_sliding:
					$AnimatedSprite2D.play("slide")
				else:
					$AnimatedSprite2D.play("crouch_walk")
		_is_crouching = true
		$StandingCollision.visible=false
		$StandingCollision.disabled=true
		$CrouchingCollision.visible=true
		$CrouchingCollision.disabled=false
	else:
		if _is_moving == false and is_on_floor():
			$AnimatedSprite2D.play("default")
			$Running.stop()
		else:
			if is_on_floor():
				$AnimatedSprite2D.play("run")
				if not $Running.playing:
					$Running.play()
		_is_crouching = false
		$CrouchingCollision.visible=false
		$CrouchingCollision.disabled=true
		$StandingCollision.visible=true
		$StandingCollision.disabled=false
	
	var _direction := Input.get_axis("go_left", "go_right")
	if _direction:
		if _direction > 0:
			$AnimatedSprite2D.scale.x = 1
		else:
			$AnimatedSprite2D.scale.x = -1
		_is_moving = true
		if _is_crouching and is_on_floor():
			if velocity.x > SPEED/2:
				_is_sliding=true
				velocity.x -= 7.5
			elif velocity.x < -SPEED/2:
				_is_sliding=true
				velocity.x += 7.5
			else:
				_is_sliding=false
				velocity.x += _direction * SPEED/2
				velocity.x = clamp(velocity.x, -SPEED/2, SPEED/2)
		else:
		
			velocity.x += _direction * ACCEL_RATE * delta
			velocity.x = clamp(velocity.x, -SPEED, SPEED)
	else:
		_is_moving = false
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	if is_on_wall():
		$AnimatedSprite2D.play("wall_hold")
		$Running.stop()
		if not is_on_floor():
			if Input.is_action_pressed("crouch"):
				velocity += (get_gravity()) * delta
			if velocity.y > 0:
				velocity += (get_gravity()/8) * delta
			else:
				velocity += (get_gravity()) * delta
		if Input.is_action_just_pressed("jump"):
			if $RightCast.is_colliding() == true and not _last_wall == "right":
				velocity.y = JUMP_VELOCITY * 1.2
				_last_wall = "right"
				_wall_jump = true
			if $LeftCast.is_colliding() == true and not _last_wall == "left":
				velocity.y = JUMP_VELOCITY * 1.2
				_last_wall = "left"
				_wall_jump = true

	move_and_slide()
