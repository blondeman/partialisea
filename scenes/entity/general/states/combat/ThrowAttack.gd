extends CombatState

@export var throwable: PackedScene
@export var throw_speed: float = 20.0


func update(delta: float, input: InputPackage):
	process_attack(input)


func process_attack(input: InputPackage):
	if works_longer_than(attack_timing) and works_less_than(animation_length) and not attacked:
		attacked = true
		var direction: Vector3
		if character.lock_target:
			direction = (character.lock_target.global_position - character.global_position).normalized()
		else:
			direction = character.global_transform.basis.z
		state_machine.visual.spawn_throwable(throwable, self, direction, throw_speed)
