# a convenience dataclass to hold event data
class_name WorldEvent

const TITLE_KEY: String = "event"
const BODY_KEY: String = "Description"
const COUNTDOWN_ADJUSTMENT_KEY: String = "countdown adjustment"
const APPEAR_DATE_KEY: String = "appear date"
const DISAPPEAR_DATE_KEY: String = "disappear date"
const CLIMATE_ADJUSTMENT_KEY: String = "climate adjustment"
const POLLUTION_ADJUSTMENT_KEY: String = "pollution adjustment"
const CAPITALISM_ADJUSTMENT_KEY: String = "capitalism adjustment"

var event_title: String
var event_body: String
var countdown_adjustment: int
var appear_date: int
var disappear_date: int
var climate_adjustment: int
var pollution_adjustment: int
var capitalism_adjustment: int


func setup_from_dict(event_dict: Dictionary):
	event_title = event_dict[TITLE_KEY]
	event_body = event_dict[BODY_KEY]
	countdown_adjustment = int(event_dict[COUNTDOWN_ADJUSTMENT_KEY])
	appear_date = int(event_dict[APPEAR_DATE_KEY])
	disappear_date = int(event_dict[DISAPPEAR_DATE_KEY])
	climate_adjustment = int(event_dict[CLIMATE_ADJUSTMENT_KEY])
	capitalism_adjustment = int(event_dict[CAPITALISM_ADJUSTMENT_KEY])
	pollution_adjustment = int(event_dict[POLLUTION_ADJUSTMENT_KEY])
