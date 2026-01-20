# 🎮 Godot Input Cheatsheet (Common Game Usage)

## 1. Action-based Input (RECOMMENDED)

ใช้ร่วมกับ Input Map (Project Settings → Input Map)

### Press / Release

```gdscript
Input.is_action_just_pressed("my_action")   # กดครั้งเดียว
Input.is_action_pressed("my_action")        # กดค้าง
Input.is_action_just_released("my_action")  # ปล่อย
```

### Strength / Axis (Movement)

Input.get_action_strength("move_right")
Input.get_action_strength("move_left")

Input.get_axis("move_left", "move_right") # -1 → 1

## 2. Event-based Input (\_input)

```go
func _input(event):
    if event.is_action_pressed("my_action"):
        do_something()

```

Action Events
event.is_action_pressed("jump")
event.is_action_released("jump")
event.is_action("jump")

ใช้เฉพาะกรณีที่ Action Map ไม่พอ
Keyboard Events (Low-level)

```go
if event is InputEventKey:
    if event.pressed and event.keycode == KEY_SPACE:
        jump()

```

Mouse Button

```go

if event is InputEventMouseButton:
    if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
        shoot()
```

Mouse Motion

```go
if event is InputEventMouseMotion:
    rotate_y(-event.relative.x * sensitivity)
```

Gamepad / Joystick

```go
Button
if event is InputEventJoypadButton:
   if event.pressed:
       print(event.button_index)

Axis
var move_x = Input.get_joy_axis(0, JOY_AXIS_LEFT_X)
```

# 6. Most Used Gameplay Pattern (BEST PRACTICE)

```go
func _physics_process(delta):
    if Input.is_action_just_pressed("jump"):
        jump()

    var move = Input.get_axis("move_left", "move_right")
    velocity.x = move * speed

```

# 7. Common Built-in Actions

ui_accept
ui_cancel
ui_left
ui_right
ui_up
ui_down

# 8. Concept Mapping (For Go / C Devs)

```go
Godot               Concept
just_pressed        rising edge
pressed             level
just_released       falling edge
Input Map           abstraction layer
_physics_process    fixed tick loop
```

⸻

9. Recommended Usage
   • ✅ Use Input Map
   • ❌ Avoid hardcoded keys
   • ✅ Use Input.is*action*\* for gameplay
   • ❌ Use \_input only for raw input

10. Good Action Naming
    move_left
    move_right
    move_forward
    move_back
    jump
    shoot
    interact
    pause

🎯 Rule of Thumb

If it moves, use Input.is*action*\*
If it clicks, use \_input(event)

---

ถ้าคุณต้องการ:

- 📱 **Mobile touch cheatsheet**
- 🎯 **Pangya-style golf control mapping**
- 🌐 **Multiplayer input sync design**
- 🧠 **State-machine + input architecture**

บอกมาได้เลยครับ ผมจัดให้ระดับ production 👍
