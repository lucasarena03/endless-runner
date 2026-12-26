extends Node

var save = {
    "best": 0
}

func _ready() -> void:
    load_game()


func load_game() -> void:
    var save_file = FileAccess.open("user://save.json", FileAccess.READ)
    if save_file:
        save = JSON.parse_string(save_file.get_as_text())
        save_file.close()
    else:
        save = {
            "best": 0
        }


func save_game() -> void:
    var save_file = FileAccess.open("user://save.json", FileAccess.WRITE)
    save_file.store_string(JSON.stringify(save))
    save_file.close()


func get_best() -> float:
    return save.get("best", 0)


func set_best(score: float) -> void:
    save["best"] = score
