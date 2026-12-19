extends Node

@onready var label_3: Label = $Label3
 
var puntos = 0 

func  agregarPuntos():
	puntos += 1
	label_3.text ="tienes " + str(puntos) + " /11 monedas "
	print(puntos)
