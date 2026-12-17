extends CharacterBody2D


const SPEED = 100.0
const JUMP_VELOCITY = -450.0
const BOOST = 1.5
const ACCELERATION = 200
const FRICTION = 500

func _physics_process(delta: float):
	apply_gavity(delta)
	is_jumping(delta)
	
	var m_input := Input.get_axis("ui_left", "ui_right")
	var m_boost := Input.is_action_pressed("ui_paste")
	is_moving(m_input, m_boost, delta)
	move_and_slide()
	
func apply_gavity(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta

func is_jumping(delta):
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	elif Input.is_action_just_released("ui_accept"):
		velocity.y = JUMP_VELOCITY * delta

func is_moving(m_input, m_boost, delta):
	if m_input != 0 :
		velocity.x = move_toward(velocity.x, SPEED * m_input, ACCELERATION * delta)
		if m_boost and is_on_floor():
			velocity.x *= BOOST
	else:
		velocity.x = move_toward(velocity.x, 0, FRICTION * delta)
	
	
