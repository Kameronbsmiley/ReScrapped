extends CanvasLayer

@onready var v_box_container: VBoxContainer = $VBoxContainer

var player: Player

func _ready() -> void:
	player = get_owner()
	player.upgrades_changed.connect(_update_labels)

func _update_labels():
	var upgrades = player.upgrades
	print(upgrades)
	for child in v_box_container.get_children():
		child.queue_free()
	
	for idx in range(upgrades.size()):
		var new_hbox = HBoxContainer.new()
		var new_label = Label.new()
		var new_button = Button.new()
		
		v_box_container.add_child(new_hbox)
		
		new_hbox.add_child(new_label)
		new_hbox.add_child(new_button)
		
		new_label.text = upgrades[idx].upgrade_text
		
		new_button.text = 'X'
		new_button.pressed.connect(_remove_upgrade.bind(idx))

func _remove_upgrade(upgrade_index):
	print(upgrade_index)
	player.upgrades.pop_at(upgrade_index)
	self._update_labels()
