```go
Godot คือ Node-based OOP
extends Node
extends Node2D
extends CharacterBody3D
extends Control
```

แกนหลัก
Class
│
├─ Node (scene)
├─ Script (logic)
├─ Resource (data)
└─ Signal (event)

🧠 จำประโยคนี้ให้ขึ้นใจ

Inheritance = “เป็นชนิดเดียวกัน”
Component = “ทำอะไรได้บ้าง”

extends Resource
สร้าง Feature / Data / Behavior ที่ไม่อยู่ใน scene
extends Node
ใช้ Feature / ควบคุม logic / ทำงานใน scene

👉 Resource = WHAT (ข้อมูล / ความสามารถ)
👉 Node = HOW / WHEN / WHERE (การใช้งานจริง)

เทียบกับ Go

```go
// resource
type Stats struct {
    Health int
}

// node
func (s *Stats) TakeDamage(d int) {
    s.Health -= d
}
```

## Part 3: สร้าง Custom Class แบบถูกต้อง

สร้างไฟล์ stats_component.gd

```go

extends Node
class_name StatsComponent

@export var max_health: int = 100
var health: int

signal died

func _ready():
    health = max_health

func take_damage(amount: int) -> void:
    health -= amount
    if health <= 0:
        health = 0
        died.emit()

func heal(amount: int) -> void:
    health = min(health + amount, max_health)

```

ใช้ StatsComponent ใน Player

```go

extends CharacterBody3D

@onready var stats: StatsComponent = $StatsComponent

func _ready():
    stats.died.connect(_on_died)

func _on_died():
    print("Player dead")

```

โครงสร้าง Scene:

```go

Player
 ├─ MeshInstance3D
 └─ StatsComponent
```

## 🧱 Part 4: Composition > Inheritance (แนวทางที่ Godot แนะนำ)

❌ อย่าทำ:

```java
class Player extends CharacterBody3D
class Enemy extends Player

✅ ทำ:
Player
 ├─ StatsComponent
 ├─ WeaponComponent
 └─ MovementComponent
```

## Part 5: Custom Resource (Data OOP)

สร้าง weapon_data.gd

```java
extends Resource
class_name WeaponData

@export var name: String
@export var damage: int
@export var fire_rate: float
```

Godot → Create Resource → WeaponData

### 5.2 ใช้ Resource กับ Component

```java
extends Node
class_name WeaponComponent

@export var data: WeaponData

func attack(target):
    if target.has_method("take_damage"):
        target.take_damage(data.damage)

```

ยังไม่ค่อยเข้าใจ

### Part 6: Inheritance (ใช้เฉพาะจำเป็น)

Inheritance = การ “สืบทอด”
เอาของพื้นฐานไปใช้ซ้ำ แล้วเพิ่ม/เปลี่ยนบางอย่าง

ถามตัวเอง 1 คำถาม:

❓ A คือ B ใช่ไหม

ถ้าตอบ ใช่ → Inheritance
ถ้าตอบ ไม่ใช่ → อย่าใช้

extends Node
class_name BaseEnemy

func attack():
pass

✅ ตัวอย่างที่ควรใช้
• Goblin คือ Enemy ✅
• Boss คือ Enemy ✅
• FlyingEnemy คือ Enemy ✅

```go

BaseEnemy (แม่แบบ)
extends Node
class_name BaseEnemy

@export var hp: int = 100
@export var damage: int = 10

func attack():
    print("Enemy attacks with", damage)

func take_damage(amount: int):
    hp -= amount
    if hp <= 0:
        die()

func die():
    print("Enemy died")
    queue_free()

    📌 นี่คือ “กฎกลาง”
	•	Enemy ทุกตัวมี hp
	•	Enemy ทุกตัวโดนตีได้
	•	Enemy ทุกตัวตายได้

BaseEnemy
 ├─ hp
 ├─ damage
 ├─ take_damage()
 ├─ die()
 │
 ├── Goblin
 │     └─ attack() (override)
 │
 └── Archer
       └─ attack() (override)

```

🧱 Part 7: Interface (Godot style)

Godot ไม่มี interface → ใช้ duck typing

```go
func deal_damage(target):
if target.has_method("take_damage"):
target.take_damage(10)

or

if target is StatsComponent:
```

Part 8: Signal = Event-driven OOP

```go
signal health_changed(value: int)
or
stats.health_changed.connect(ui.update_health)
```

🧱 Part 9: Folder Structure (Professional)
scripts/
├─ components/
│ ├─ stats_component.gd
│ ├─ weapon_component.gd
│ └─ movement_component.gd
├─ resources/
│ └─ weapon_data.gd
├─ entities/
│ ├─ player.gd
│ └─ enemy.gd

🧠 Part 10: Best Practices (สำคัญมาก)

✅ ทำ
• logic อยู่ใน component
• data อยู่ใน resource
• scene เป็น assembly

❌ หลีกเลี่ยง
• giant script
• inheritance ลึก
• hardcode ค่า
