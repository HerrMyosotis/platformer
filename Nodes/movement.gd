extends CharacterBody2D


const SPEED = 100.0
const JUMP_VELOCITY = -450.0
const BOOST = 3
const ACCELERATION = 200
const FRICTION = 1000

@onready var animation = $AnimatedSprite2D

func _physics_process(delta: float):
	apply_gavity(delta)
	is_jumping()
	
	var m_input := Input.get_axis("ui_left", "ui_right")
	is_moving(m_input, delta)
	ice_is_floor(m_input, delta)
	animation_input(m_input)
	animation_jump()
	move_and_slide()
	
func apply_gavity(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta

func is_jumping():
	if is_on_floor():
		if Input.is_action_just_pressed("ui_accept"):
			velocity.y = JUMP_VELOCITY
	else:
		if Input.is_action_just_released("ui_accept") and velocity.y < JUMP_VELOCITY / 2:
			velocity.y = JUMP_VELOCITY / 2
			
########TEST##########
	#var jump = 2
	#if jump == 2 and is_on_floor():
	#	if jump == 2 and Input.is_action_just_pressed("ui_accept"):
	#		velocity.y = JUMP_VELOCITY
	#		jump -= 1
	#		print(jump)

	#elif jump == 1 and Input.is_action_just_pressed("ui_accept") and velocity.y < JUMP_VELOCITY / 2:
	#		velocity.y = JUMP_VELOCITY
	#		print(jump)

	#else:
	#	if Input.is_action_just_released("ui_accept") and velocity.y < JUMP_VELOCITY / 2:
	#		velocity.y = JUMP_VELOCITY / 2 
			
func is_moving(m_input, delta):
	if m_input != 0 :
		velocity.x = move_toward(velocity.x, SPEED * m_input, ACCELERATION * delta)
		if velocity.x != 0 and Input.is_action_just_pressed("dash") and velocity.y == 0:
			velocity.x = move_toward(velocity.x, SPEED * m_input * BOOST, BOOST * SPEED)
			print("dash")
			
			#####MOMENTUM TEST#######
			#will try to keep momentum
			#if velocity.x != 0 and velocity.y > 0:
				#velocity.x = move_toward(velocity.x, BOOST * SPEED * m_input, 0)
				#print("on air")
				
func ice_is_floor(m_input, delta):
	if m_input == 0 :
		velocity.x = move_toward(velocity.x, 0, FRICTION * delta)
	
func animation_input(m_input):
	if m_input == 0:
		animation.play("idle")
	else:
		animation.play("hop")

func animation_jump():
	if is_on_floor():
		if Input.is_action_just_pressed("ui_accept"):
			animation.play("jump")
	else:
		if Input.is_action_just_released("ui_accept") and velocity.y < JUMP_VELOCITY / 2:
			animation.play("fall")
	
