class_name CardContainer extends Control

#func reorder() -> void:
	#var container_width = self.size.x
	#
	#while container_width == 0:
		#await get_tree().physics_frame
		#container_width = self.size.x
	#
	#var card_count: int = self.get_child_count()
	#
	#
	#const card_width: float = 22
	#var seperation: float = 10
	#
	#var hand_width: float = card_width * card_count
	#var offset = container_width / 2 - hand_width / 2 - card_width / 2
	#
	#print("card_count", card_count)
	#print("container_width", container_width)
	#print("hand_width", hand_width)
	#print("offset", offset)
	#
	#for i in card_count:
		#var child = get_children()[i]
		#child.position.x = offset + (card_width + seperation) * i
		#print("child.position.x", child.position.x)
		#child.position.y = 0

const transition_speed: float = 0.25

@export var player: Player

enum SortType {
	RANDOM,
	COLOR,
	RANK
}

#func reorder() -> void:
	#await get_tree().process_frame
	#var container_width: float = self.size.x
	#
	## Wait for size if it's currently zero
	#if container_width == 0:
		#await get_tree().process_frame
		#container_width = self.size.x
	#
	#var children = get_children()
	#var card_count: int = children.size()
	#if card_count == 0:
		#return
	#
	## --- SORTING LOGIC ---
	#if sort_type == SortType.RANK:
		#print("Sort Rank")
		#children.sort_custom(func(a, b):
			#var rank_a = a.card.rank.texture_index
			#var rank_b = b.card.rank.texture_index
			#return rank_a < rank_b
		#)
	#elif sort_type == SortType.COLOR:
		## You can implement color sorting here similarly
		#pass
	#
	#const card_width: float = 22.0
	#var separation: float = 5.0 # Your desired spacing
	#
	## 1. Calculate how much space we WANT to take
	#var total_hand_width: float = (card_count * card_width) + ((card_count - 1) * separation)
	#
	## 2. If we exceed the container, recalculate separation to "shrink" the hand
	#if total_hand_width > container_width:
		## Formula: (container_width - (total_card_widths)) / (number_of_gaps)
		## This will result in a smaller or even negative separation (overlap)
		#var calculated_seperation = (container_width - (card_count * card_width)) / (card_count - 1)
		#separation = clamp(calculated_seperation, -10, card_width)
		## Update the total width to match the container exactly
		#total_hand_width = container_width
	#
	## 3. Calculate the starting X position to center the group
	#var start_x: float = (container_width - total_hand_width) / 2.0
	#
	#for i in card_count:
		#var child: CardUi = children[i]
		#var tween = create_tween()
		#child.z_index = i
		#self.size.x = total_hand_width
		#
		#var final_x: float = start_x + (i * (card_width + separation))
		#tween.tween_property(child, "position", Vector2(final_x, 0), transition_speed)

func sort_rank(a: Card, b: Card) -> bool:
	return a.rank.index < b.rank.index

func sort_color(a: Card, b: Card) -> bool:
	return a.color.index < b.color.index

func sort_cards(children):
	if player.sort_type == SortType.RANK:
		#print("Sorting by rank")
		children.sort_custom(func(a, b): return sort_color(a.card, b.card))
		children.sort_custom(func(a, b): return sort_rank(a.card, b.card))
	elif player.sort_type == SortType.COLOR:
		#print("Sorting by color")
		children.sort_custom(func(a, b): return sort_rank(a.card, b.card))
		children.sort_custom(func(a, b): return sort_color(a.card, b.card))
	else:
		#print("Sorting by random")
		pass

func reorder() -> void:
	await get_tree().process_frame
	
	# We check the ScrollContainer's width (the parent) 
	# to know how much visible space we have.
	var viewport_width: float = get_parent().size.x
	
	var children = get_children()
	var card_count: int = children.size()
	if card_count == 0:
		return
	
	if player.is_user:
		sort_cards(children)
	
	for i in range(card_count):
		move_child(children[i], i)
	
	const card_width: float = 16.5
	var separation: float = 5.0 
	const min_sep: float = -8.0
	
	# 1. Calculate ideal width with default spacing
	var total_hand_width: float = (card_count * card_width) + ((card_count - 1) * separation)
	
	# 2. Handle Overflow and Clamping
	if total_hand_width > viewport_width:
		var calculated_separation = (viewport_width - (card_count * card_width)) / (card_count - 1)
		
		if calculated_separation < min_sep:
			# If we hit the clamp, we stop shrinking and let the container GROW
			separation = min_sep
			total_hand_width = (card_count * card_width) + ((card_count - 1) * separation)
		else:
			# Otherwise, we fit exactly to the viewport
			separation = calculated_separation
			total_hand_width = viewport_width
	
	# 3. Apply the width to the container so ScrollContainer sees it
	self.custom_minimum_size.x = total_hand_width
	
	# 4. Calculate starting X
	# If hand is smaller than viewport, center it. 
	# If hand is larger (scrolling), start at 0.
	var start_x: float = max(0.0, (viewport_width - total_hand_width) / 2.0)
	
	# 5. Position children
	for i in card_count:
		var child: CardUi = children[i]
		var final_x: float = start_x + (i * (card_width + separation))
		
		# Set Z-Index so cards overlap correctly (right over left)
		child.z_index = i
		
		var tween = create_tween()
		tween.tween_property(child, "position", Vector2(final_x, 0), transition_speed)
