Signal คือหัวใจของ Godot และถ้าคุณเข้าใจมันดี คุณจะเขียนเกมได้ “สะอาด-ยืดหยุ่น-ไม่ผูกกัน” แบบมืออาชีพ

Signal = การส่งข่าว

Node หนึ่ง “ประกาศเหตุการณ์”
Node อื่น “รับฟังและตอบสนอง”

✅ วิธีที่ดี (ใช้ Signal)
player.health -= 10
emit_signal("health_changed", health)

```go
func _on_player_health_changed(value)
    update_health(value)

```

```go
🔹 สร้าง Signal (พื้นฐาน)
extend Node
    signal died
    signal health_changed(value)


🔹 ส่ง Signal (emit)
died.emit()
health_changed.emit(health)


🔹 รับ Signal (connect)
วิธีที่ 2: ใน Editor (นิยมมาก)
	•	เลือก Node
	•	Tab Node
	•	Signals → double click → connect
```

🧠 Use Case ที่ใช้บ่อยมาก (สำคัญ)
1️⃣ Player HP → UI
signal health_changed(hp)

# Player.gd

func take_damage(dmg):
health -= dmg
health_changed.emit(health)

# UI.gd

func \_ready():
player.health_changed.connect(update_hp)

func update_hp(hp):
hp_bar.value = hp

2️⃣ Button → Game Logic
button.pressed.connect(\_on_pressed)

func \_on_pressed():
start_game()

3️⃣ Enemy ตาย → Score เพิ่ม

# Enemy.gd

signal died

func die():
died.emit()
queue_free()

enemy.died.connect(add_score)

4️⃣ Animation จบ → ทำอย่างอื่นต่อ
anim.animation_finished.connect(\_on_anim_done)

🔥 Pattern ระดับโปร (ใช้จริง)

📦 Event Bus (Global Signal)

# EventBus.gd (Autoload)

signal player_died
signal score_changed(value)

EventBus.player_died.emit()
EventBus.score_changed.emit(100)

🧩 Signal vs Function Call

Function    logic ตรง ๆ
Signal      event / notify
Signal      หลาย node ฟัง
Signal      ไม่อยากผูกกัน


🧠 จำสูตรนี้ไว้

Game Logic = Function
Game Event = Signal