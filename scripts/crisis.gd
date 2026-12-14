extends RichTextLabel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect("meta_clicked", _on_meta_clicked)
	_get_earth_pos()
	pass # Replace with function body.

func _on_meta_clicked(meta):
	if meta == "address_event":
		Dialogic.start("fix_polluted_oceans")
		print("addressing_event")

func _get_earth_pos():
	var portrait_containers = Dialogic.PortraitContainers
	var earth_portrait = portrait_containers.container_info["earth"]
	print(earth_portrait["position"])

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
