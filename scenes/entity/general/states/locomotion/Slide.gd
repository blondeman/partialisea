extends LocomotionStateParticles

func enter():
	create_particles()


func exit():
	stop_particles()


func default_lifecycle(input: InputPackage) -> String:
	if not character.is_on_floor_or_coyote():
		return "midair"
		
	if input.actions.has("jump"):
		return "jump"
		
	var horizontal_speed = Vector3(character.frame_velocity.x, 0, character.frame_velocity.z).length()
	if horizontal_speed < character.speed:
		return best_input_that_can_be_paid(input)
		
	return "okay"


func update(delta: float, input: InputPackage):
	process_slide(delta, input)
	process_rotation(delta, input.get_input_direction())
	character.frame_velocity.y -= character.gravity * delta
	
	set_particle_position(character.global_position)

func process_slide(delta: float, input: InputPackage):
	var horizontal_vel = Vector3(character.frame_velocity.x, 0, character.frame_velocity.z)
	horizontal_vel = horizontal_vel.lerp(Vector3.ZERO, character.slide_friction * delta)

	var rotated_input = input.get_rotated_input()
	if rotated_input.length_squared() > 0.001:
		var steer_dir = Vector3(rotated_input.x, 0, rotated_input.y).normalized()
		horizontal_vel += steer_dir * character.slide_steer_strength * horizontal_vel.length() * delta
		if horizontal_vel.length() > horizontal_vel.length():
			horizontal_vel = horizontal_vel.normalized() * horizontal_vel.length()
	
	character.frame_velocity.x = horizontal_vel.x
	character.frame_velocity.z = horizontal_vel.z
