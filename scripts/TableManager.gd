extends TextureRect

# позиции для писем на столе
var slot_positions: Array[Vector2] = [
	Vector2(612, 506),   # Центр
	Vector2(882, 506),   # Справа 
	Vector2(346, 506)    # Слева
]

#смещение вверх при открытии
var open_offset: Vector2 = Vector2(0, -170)
# занятость слотов
var slot_occupied: Array[bool] = [false, false, false]
# письма на столе (ключ - индекс слота, значение - письмо)
var letters_on_table: Dictionary = {}

# Сигнал
signal table_changed

func add_letter(letter: Letter) -> int:
	#Добавляет письмо на стол возвращает индекс слота (0, 1, 2


	if letters_on_table.values().has(letter):
#
		return -1
	

	var slot_index = -1
	for i in range(3):  # 0, 1, 2 — сначала центр, потом право, потом лево
		if not slot_occupied[i]:
			slot_index = i
			break
	
	if slot_index == -1:
		push_warning("Стол полон! Максимум 3 письма")
		return -1
	
	slot_occupied[slot_index] = true
	letters_on_table[slot_index] = letter
	
	var target_pos = slot_positions[slot_index]
	letter.table_position = target_pos
	letter.table_slot_index = slot_index
	
	# базовый порядок слоёв: центр выше боковых писем
	match slot_index:
		0: letter.base_z_index = 60 # Центр
		1: letter.base_z_index = 40 # Справа
		2: letter.base_z_index = 40 # Слева

	letter.z_index = letter.base_z_index

	
	table_changed.emit()
	return slot_index

func remove_letter(letter: Letter):
	#Убирает письмо со стола

	var slot_to_free = -1
	for slot in letters_on_table.keys():
		if letters_on_table[slot] == letter:
			slot_to_free = slot
			break
	
	if slot_to_free == -1:
		push_error("Письмо не найдено в letters_on_table!")
		
		slot_to_free = letter.table_slot_index

	slot_occupied[slot_to_free] = false
	letters_on_table.erase(slot_to_free)
	
	table_changed.emit()
	
	
func _recalculate_positions():
	#Пересчитывает позиции для оставшихся писем
	for i in range(letters_on_table.size()):
		var letter = letters_on_table[i]
		var new_position = slot_positions[i]
		
		letter.table_position = new_position
		letter.table_slot_index = i
		
		# Если письмо открыто — двигаем вверх от новой позиции
		if letter.current_state == letter.LetterState.OPENED:
			letter.reading_position = slot_positions[i] + open_offset
			letter.move_to_reading_position()
			
		elif letter.current_state == letter.LetterState.ON_TABLE:
			# Если письмо на столе — анимируем перемещение
			letter.animate_to_new_table_position(new_position)

func get_open_offset(letter: Letter) -> Vector2:
	#возвращает позицию для открытого письма над его слотом
	for slot in letters_on_table.keys():
		if letters_on_table[slot] == letter:
			return slot_positions[slot] + open_offset
	return letter.table_position + open_offset


func has_space() -> bool:
	return false in slot_occupied

func get_free_slots() -> int:
	# возвращает кол-во свободных слотов
	var count = 0
	for occupied in slot_occupied:
		if not occupied:
			count += 1
	return count

func get_occupied_slots_sorted() -> Array:
	var occupied = []
	for i in range(slot_occupied.size()):
		if slot_occupied[i]:
			occupied.append(i)
	return occupied

func debug_state():
	for slot in letters_on_table:
		print("  Слот ", slot, ": ", letters_on_table[slot])

func force_free_slot(slot_index: int):
	slot_occupied[slot_index] = false
	letters_on_table.erase(slot_index)
