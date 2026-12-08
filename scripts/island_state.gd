extends Node

const DAY_LENGTH := 120.0
const SPLIT_MARGIN := 0.4

var kids := []
var kid_count := 0
var time := 0.0
var fire_size := 0.0
var shelters := 0
var shelter_target := 3
var pigs := 0.0
var pig_cap := 0.0
var fruit := 0.0
var fruit_cap := 0.0
var fruit_regen := 0.0
var meat := 0.0
var jack_prestige := 0.0
var ralph_authority := 0.2
var authority_challenged := false
var punishment_present := true # true while rules still deter violence
var threat_level := 0.05 # fear of the beast, from 0 to 1
var escalation := 0.0 # how violent things have become
var raids := 0
var rescue_pending := false # true if fire is spotted
var rescue_left := 0.0 # seconds until rescue arrives
var ended := false # true once the run is over


func reset(n: int, jungle: int) -> void:
	kids.clear()
	
	kid_count = n
	time = 0.0
	fire_size = 0.0
	shelters = 0
	
	shelter_target = maxi(2, roundi(n/4.0))
	# maxi picks the larger of two whole numbers
	# roundi rounds a decimal to a whole number
	
	var fruit_per_day := jungle * 0.003
	fruit_cap = fruit_per_day * 2.0
	fruit = fruit_cap * 0.5
	fruit_regen = fruit_per_day/DAY_LENGTH
	
	pig_cap = jungle * 0.0015
	pigs = pig_cap
	meat = 0.0
	
	jack_prestige = 0.0
	ralph_authority = 0.2
	authority_challenged = false
	punishment_present = true
	threat_level = 0.05
	escalation = 0.0
	raids = 0
	rescue_pending = false
	rescue_left = 0.0
	ended = false

func day() -> int:
	return int((time / DAY_LENGTH) + 1)

func tick(delta: float) -> void:
	time += delta
	fire_size = maxf(0.0, fire_size - 0.0025 * delta)
	pigs = minf(pig_cap, pigs + pig_cap / (DAY_LENGTH * 4.0) * delta)
	fruit = minf(fruit_cap, fruit + fruit_regen * delta)
	threat_level = minf(1.0, threat_level + 0.0005 * delta)
	
	if fire_size < 0.1:
		ralph_authority = maxf(0.0, ralph_authority - 0.0008 * delta)
