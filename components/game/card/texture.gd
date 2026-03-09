extends TextureRect

const TARGET_BG = Color("6b6b6b")
const TARGET_SHADOW = Color("454545")

@export var card_ui: CardUi
var card: Card

func _on_card_ready() -> void:
	if card_ui.show_back:
		self.texture = load("res://art/card/card_template_back.png")
		return
	card = card_ui.card
	self.texture = load("res://art/card/card_template_%s.png" % card.rank.index)
	re_color(card.color.background, card.color.shadow)

	
func re_color(background_color: Color, shadow_color: Color):
	var image: Image = self.texture.get_image()
	
	for y in image.get_height():
		for x in image.get_width():
			var current_color = image.get_pixel(x, y)
			
			if current_color.is_equal_approx(TARGET_BG):
				image.set_pixel(x, y, background_color)
			elif current_color.is_equal_approx(TARGET_SHADOW):
				image.set_pixel(x, y, shadow_color)
	
	var new_texture = ImageTexture.create_from_image(image)
	
	self.texture = new_texture
