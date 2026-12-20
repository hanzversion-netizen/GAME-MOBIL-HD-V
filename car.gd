extends VehicleBody3D

@export var max_engine_force: float = 300.0
@export var max_steer_angle: float = 0.4
@export var steer_speed: float = 5.0

func _physics_process(delta: float) -> void:
    # Input gas dan rem (ui_up = gas, ui_down = rem/mundur)
    var acceleration := Input.get_axis("ui_down", "ui_up") * max_engine_force
    engine_force = acceleration

    # Input belok (ui_right = kanan, ui_left = kiri) dengan interpolasi halus
    var steer_target := Input.get_axis("ui_right", "ui_left") * max_steer_angle
    steering = lerp(steering, steer_target, steer_speed * delta)
