# 画面の左下に、小さくリポジトリ名「freedom-land」を出す係です。
# project.godot の [autoload] に登録しているので、どの画面でもいちばん手前に表示されます。
extends CanvasLayer

func _ready() -> void:
	layer = 128  # ほかの UI より手前に出す
	var label := Label.new()
	label.text = "freedom-land"
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE  # クリックのじゃまをしない
	label.add_theme_font_size_override("font_size", 13)
	# 明るい背景でも暗い背景でも読めるよう、白い文字に黒いふちどり
	label.add_theme_color_override("font_color", Color(1, 1, 1, 0.75))
	label.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.6))
	label.add_theme_constant_override("outline_size", 3)
	# 左下にくっつける
	label.anchor_left = 0.0
	label.anchor_right = 0.0
	label.anchor_top = 1.0
	label.anchor_bottom = 1.0
	label.grow_vertical = Control.GROW_DIRECTION_BEGIN  # 下の端から上に向かって広がる
	label.offset_left = 6
	label.offset_bottom = -4
	add_child(label)
