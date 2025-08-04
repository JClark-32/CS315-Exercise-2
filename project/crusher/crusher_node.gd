extends Node2D

@export var crushed = false;


func _ready() -> void:
	$Crusher.start($Position1.position,PI/2)
	$Crusher2.start($Position2.position,(3 * PI)/2)
	$Crusher3.start($Position3.position,PI/2)
	
	
func _process(_delta: float) -> void:
	if $Base/CPUParticles2D.emitting == true:
		$Base/SparkLight.visible=true
		$Base/SparkLight2.visible=true
	else:
		$Base/SparkLight.visible=false
		$Base/SparkLight2.visible=false
		
	if $Base2/CPUParticles2D.emitting == true:
		$Base2/SparkLight.visible=true
		$Base2/SparkLight2.visible=true
	else:
		$Base2/SparkLight.visible=false
		$Base2/SparkLight2.visible=false
		
	if $Base3/CPUParticles2D.emitting == true:
		$Base3/SparkLight.visible=true
		$Base3/SparkLight2.visible=true
	else:
		$Base3/SparkLight.visible=false
		$Base3/SparkLight2.visible=false
	
	
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Base":
		$Base/CPUParticles2D.emitting=true
		$Base/CPUParticles2D2.emitting=true
		$Base/AudioStreamPlayer2D.play()
	if body.name == "Base2":
		$Base2/CPUParticles2D.emitting=true
		$Base2/CPUParticles2D2.emitting=true
		$Base2/AudioStreamPlayer2D.play()
	if body.name == "Base3":
		$Base3/CPUParticles2D.emitting=true
		$Base3/CPUParticles2D2.emitting=true
		$Base3/AudioStreamPlayer2D.play()
	
	if body.name == "Player" and $Crusher.velocity.y > 0 \
	or body.name == "Player" and $Crusher2.velocity.y > 0 \
	or body.name == "Player" and $Crusher3.velocity.y > 0:
		print(body.name)
		crushed = true
