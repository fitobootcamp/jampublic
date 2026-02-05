extends ItemList

func _ready() -> void:
	var counter = 0
	for key in Globals.Delementos:
		if Globals.Delementos[key]["cantidad"] !=0:
			$".".add_item(Globals.Delementos[key]["nombre"],load(Globals.Delementos[key]["icono"]),true)
			$".".set_item_metadata(counter,key)
		counter +=1
