extends Node

@export var follow_force: float = 15.0
@export var max_distance: float = 3.0
@onready var hold_point: Marker3D = get_parent().get_node("HoldPoint")
@onready var ray_cast: RayCast3D = get_parent().get_node("Ray") 

@export var held_object: RigidBody3D

func _process(delta: float) -> void:
	if Input.is_action_pressed("pi_grab"): 
		print("init grab")
		_handle_hold()
	pass

func _physics_process(delta: float) -> void:
	if held_object: 
		print("held object initiated")
		var target_pos = hold_point.global_position
		var current_pos = held_object.global_position
		var direction = current_pos.direction_to(target_pos)
		var distance = current_pos.distance_to(target_pos)
		# Spring-like velocity pull
		var pull_velocity = direction * distance * follow_force
		held_object.linear_velocity = pull_velocity
		# Optional: damp angular velocity to keep object upright or controllable
		held_object.angular_velocity *= 0.9
	pass
	
func _handle_hold():
	print("try pickup...")
	if not held_object && ray_cast.get_collider() is RigidBody3D:
		print("pickup up object: ray_cast.get_collider()",  )
		#GameEvents.held_object_changed.emit(held_object.name)
		held_object = ray_cast.get_collider()
	#if held_object:
		#held_object = null
	else:
		print ("pickup failed")
	 #GameEvents.held_object_changed.emit("")
	pass
