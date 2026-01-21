snake_case → function, variable
PascalCase → class
UPPER_CASE → constant

ตัวอย่าง
var player_speed = 10
const MAX_HP = 100

class_name PlayerController

🔹 แล้วทำไม _input มี _ นำหน้า?

คำตอบสั้น:

\_input() คือ callback จาก engine

คำตอบจริง:

Godot แยก function เป็น 2 ประเภท

```go
func move()     เราเรียกเอง
func _input()   Engine เรียกให้

🧠 _ = reserved lifecycle callback

  _ หมายถึง:

⚙️ “อย่าเรียกเอง — engine จะเรียกให้”

 ตัวอย่าง lifecycle functions (จำเป็นต้องจำ)
_ready() #main
_process(delta)
_physics_process(delta)
_input(event)
_unhandled_input(event)
_enter_tree()
_exit_tree()
```

📌 ถ้าคุณตั้งชื่อผิด → engine ไม่เรียก

```go
func input(event): # ❌ ไม่ทำงาน
func _input(event): # ✅ ทำงาน`
```
