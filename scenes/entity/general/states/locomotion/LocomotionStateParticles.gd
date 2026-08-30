class_name LocomotionStateParticles
extends LocomotionState

@export var particles: PackedScene
@export var offset: Vector3 = Vector3(0, 0.5, 0)
var active_particles: CPUParticles3D = null

func create_particles(direction: Vector3 = Vector3.ZERO):
	active_particles = particles.instantiate() as CPUParticles3D
	get_tree().root.add_child(active_particles)
	active_particles.global_position = character.global_position + offset
	active_particles.direction = direction
	active_particles.emitting = true


func set_particle_position(position: Vector3  = Vector3.ZERO):
	if active_particles:
		active_particles.global_position = position


func stop_particles():
	if active_particles:
		active_particles.emitting = false
