extends TileMap
signal obstacle_hit

func obstacle():
	obstacle_hit.emit()
