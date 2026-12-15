extends Node3D

@onready var car = $FamilyCar
@onready var enemy_car = $EnemyCar
@onready var subtitle_label = $UI/DialogueBox/SubtitleLabel
@onready var speaker_label = $UI/DialogueBox/SpeakerLabel

var speed := 18.0
var steer_dir := 0.0
var dialogue_index := 0

var dialogues = [
{"speaker": "آراد", "text": "بابا جواد! نگاه کن اون ابره شبیه یه اژدهای بزرگه! کی می‌رسیم به دریا؟"},
{"speaker": "جواد", "text": "خیلی نمونده پسرم! فقط کمربندت رو باز نکن قهرمان."},
{"speaker": "محدثه", "text": "رها هم از هوای جاده خوشش اومده. خیلی وقت بود همچین سفر آرامی نداشتیم."},
{"speaker": "محدثه", "text": "جواد... اون ماشین مشکیه چرا اینطوری میاد؟! انگار دنبال ماست!"},
{"speaker": "جواد", "text": "محدثه سر رها رو پایین نگه دار! آراد دستت رو محکم بگیر، الان از دستشون فرار می‌کنیم!"}
]

func _ready():
show_next_dialogue()
var timer = Timer.new()
timer.wait_time = 4.5
timer.autostart = true
timer.timeout.connect(show_next_dialogue)
add_child(timer)

func show_next_dialogue():
if dialogue_index < dialogues.size():
speaker_label.text = dialogues[dialogue_index]["speaker"] + ":"
subtitle_label.text = dialogues[dialogue_index]["text"]
dialogue_index += 1

func _physics_process(delta):
car.position.z -= speed * delta
car.position.x = clamp(car.position.x + steer_dir * 8.0 * delta, -4.5, 4.5)
$Camera3D.position.z = car.position.z + 7.5
enemy_car.position.z = lerpf(enemy_car.position.z, car.position.z + 9.0, 2.0 * delta)
enemy_car.position.x = lerpf(enemy_car.position.x, car.position.x, 1.5 * delta)

func _on_left_button_down(): steer_dir = -1.0
func _on_left_button_up(): steer_dir = 0.0
func _on_right_button_down(): steer_dir = 1.0
func _on_right_button_up(): steer_dir = 0.0
