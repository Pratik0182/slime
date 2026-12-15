extends TileMapLayer
signal obstacle_hit

func obstacle():
	obstacle_hit.emit()
