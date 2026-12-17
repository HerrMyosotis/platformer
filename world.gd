extends Node2D

@onready var collision_polygon_2d = $StaticBody2D/CollisionPolygon2D
@onready var polygon_2d = $StaticBody2D/CollisionPolygon2D/Polygon2D
@onready var Coll2D2 = $StaticBody2D/CollisionPolygon2D2
@onready var Pol2D2 = $StaticBody2D/CollisionPolygon2D2/Polygon2D

func _ready():
	polygon_2d.polygon = collision_polygon_2d.polygon
	Pol2D2.polygon = Coll2D2.polygon
