extends Area2D

@onready var timer: Timer = $Timer
@export var enemy: bool = true
@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"

func _on_body_entered(body):
	if enemy and body.velocity.y > 0:
		print("Enemy died!")
		animation_player.play("DeathSound")
		return
		
	print("You died!")
	Engine.time_scale = 0.5
	body.get_node("CollisionShape2D").queue_free()
	timer.start()

func _on_timer_timeout() -> void:
	Engine.time_scale = 1.0
	get_tree().reload_current_scene()
