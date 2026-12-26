extends PanelContainer

var gui

@onready var title_label = %Title
@onready var text_label = %Text


func display(score: float, had_highscore: bool) -> void:
	visible = true
	text_label.text = "[center]You managed to hike %.2f m[/center]" % score
	if had_highscore:
		text_label.text += "\n[center][b]New record![/b][/center]"


func _on_replay_button_pressed():
	gui.replay()


func _on_home_button_pressed():
	gui.home()