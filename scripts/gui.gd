extends CanvasLayer

@onready var lives_progress = %LivesProgress
@onready var score_label = %ScoreLabel
@onready var best_label = %BestLabel
@onready var end_dialog = %EndDialog

func _ready() -> void:
	end_dialog.gui = self
	best_label.text = "[center]Best: %.2f m[/center]" % Globals.get_best()
	

func update_lives(lives: int) -> void:
	lives_progress.value = float(lives / 3.0) * 100
	lives_progress.get_node("Label").text = str(lives)


func update_score(score: float, best: bool) -> void:
	score_label.text = "[center]%.2f m[/center]" % score
	if best:
		best_label.text = "[center]Best: %.2f m[/center]" % score


func show_end_dialog(score: float, had_highscore: bool) -> void:
	end_dialog.display(score, had_highscore)


func _on_player_lives_changed(lives:int):
	update_lives(lives)


func home() -> void:
	replay()


func replay() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene.call_deferred()