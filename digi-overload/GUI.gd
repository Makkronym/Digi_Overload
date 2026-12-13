extends Control

#set_texture()

func _start_game():
	visible = false
	$"../../../game/palyer".global_position = Vector2.ZERO


func _open_options():
	$"options".visible = true


func _red_button():
	$options/BackMenueRed.visible = true
	

func _defult():
	$options/BackMenueRed.visible = false


func _exit_options():
	$options.visible = false


func _exit():
	get_tree().quit()

func _help_menu():
	pass
