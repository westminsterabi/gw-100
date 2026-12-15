extends RichTextLabel

var resolution_dialog: Resource = preload("res://scenes/resolution.tscn")
var resolution_scene: Node2D

# make these JSON files
var event_details: Dictionary = {
	"title": "The Oceans are Polluted!",
	"body": "Lorem impsum dolor sit amet",
	"choices": {
		"resolve": "Clean the oceans",
	},
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect("meta_clicked", _on_meta_clicked)

func _on_meta_clicked(meta):
	if meta == "address_event":
		resolution_scene = resolution_dialog.instantiate()
		resolution_scene.populate_from_dict(event_details)
		resolution_scene.connect("fixed_crisis", _handle_fixed_crisis)
		# center
		add_child(resolution_scene)
		# when we click in, pop up a resolution dialogue
		pass

func _handle_fixed_crisis(fixed: bool):
	if fixed: 
		print("fixed the thing")
	else:
		print("did not fix it")
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
