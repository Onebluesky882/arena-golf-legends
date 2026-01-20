extends Node


var health = 1200
func _ready() -> void:
   
    $Label.text = "wansing"
 

func _input(event):
    # print(health)
    if event.is_action_pressed("my_action"):
        health -= 20
        $Label.modulate = Color.RED
      

    if event.is_action_released("my_action"):
        $Label.modulate = Color.BLUE

    