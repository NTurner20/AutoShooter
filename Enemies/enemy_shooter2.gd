extends CharacterBody2D
class_name EnemyShooter2

@export var health: float = 8
@export var damage: int = 5
@export var health_drop_scene = preload("res://health_drop.tscn")
@export var xp_square_scene = preload("res://xp_particle.tscn")
@export var min_xp_squares: int = 3
@export var max_xp_squares: int = 8

func _ready():
	$HealthBar.max_value = health
	$HealthBar.value = health
	$HealthBar.visible = false

func _physics_process(delta):
	move_and_slide()

func take_hit(taken_damage: float) -> void:
	health -= taken_damage
	$HealthBar.value = health
	$HealthBar.visible = true
	if health <= 0:
		die()

func die() -> void:
	var num_xp_squares = randi_range(min_xp_squares, max_xp_squares)
	for i in range(num_xp_squares):
		var xp_square = xp_square_scene.instantiate()
		get_tree().get_root().call_deferred("add_child", xp_square)
		xp_square.position = position
		var direction = Vector2(randf_range(-1, 1), randf_range(-1, 1)).normalized()
		var distance = randf_range(50, 100)
		xp_square.target_position = position + direction * distance
	var healthdrop = randi_range(0, 9)
	if healthdrop == 0:
		var health_drop = health_drop_scene.instantiate()
		get_tree().get_root().call_deferred("add_child", health_drop)
		health_drop.position = position
	queue_free()
