extends Node

var dialogue_active = false

var movement_allowed = true

var position_map: Dictionary = {
	"initial-witch_house": Vector2(127, 389),
	"witch_house-village": Vector2(-841, 133),
	"witch_table-witch_house": Vector2(-400, 375),
	"village-witch_house": Vector2(580, 450),
	"village-seamstress_house": Vector2(705, 458),
	"seamstress_house-village": Vector2(-260, -40),
	"farm-village": Vector2(645, 430),
}

var special_missing = 4

var items = {
	"fabric": false,
	"needle": false,
	"smith": false,
	"sawyer": false,
	"regina": false,
	"patty": false
}
