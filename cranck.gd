
extends VBoxContainer
@onready var player: CharacterBody2D = $"../../.."

@export var cranck_1: Button
@export var cranck_2: Button
@export var cranck_3: Button
@export var cranck_4: Button
@export var cranck_5: Button
@export var cranck_6: Button
@export var cranck_7: Button
@export var cranck_8: Button
@export var cranck_9: Button
@export var cranck_10: Button
@export var cranck_11: Button

var dificulty: int = 0
var delay: float = 2.0
var running: bool = false
const JUMP_VELOCITY = -400.0
const SPEED = 300.0


func _ready() -> void:
	randomize()

	cranck_1.pressed.connect(_on_cranck_1_pressed)
	cranck_2.pressed.connect(_on_cranck_2_pressed)
	cranck_3.pressed.connect(_on_cranck_3_pressed)
	cranck_4.pressed.connect(_on_cranck_4_pressed)
	cranck_5.pressed.connect(_on_cranck_5_pressed)
	cranck_6.pressed.connect(_on_cranck_6_pressed)
	cranck_7.pressed.connect(_on_cranck_7_pressed)
	cranck_8.pressed.connect(_on_cranck_8_pressed)
	cranck_9.pressed.connect(_on_cranck_9_pressed)
	cranck_10.pressed.connect(_on_cranck_10_pressed)
	cranck_11.pressed.connect(_on_cranck_11_pressed)


func _on_cranck_1_pressed():
	dificulty = 1



func _on_cranck_2_pressed():
	dificulty = 2



func _on_cranck_3_pressed():
	dificulty = 3



func _on_cranck_4_pressed():
	dificulty = 4



func _on_cranck_5_pressed():
	dificulty = 5



func _on_cranck_6_pressed():
	dificulty = 6



func _on_cranck_7_pressed():
	dificulty = 7



func _on_cranck_8_pressed():
	dificulty = 8



func _on_cranck_9_pressed():
	dificulty = 9



func _on_cranck_10_pressed():
	dificulty = 10



func _on_cranck_11_pressed():
	dificulty = 11






	#print("Random move: ", random_move)
