extends Node3D

@onready var player: AudioStreamPlayer = $AudioStreamPlayer
var playback: AudioStreamGeneratorPlayback

var sample_hz: float = 44100.0
var pulse_hz: float = 440.0
var phase: float = 0.0
var amplitude: float = 0.0


@onready var pivot = $pivot
var rotation_speed = 8

func _ready() -> void:
	player.stream.mix_rate = sample_hz
	player.play()
	playback = player.get_stream_playback()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pivot.rotation_degrees.y+= delta * rotation_speed
	fill_buffer()
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		pulse_hz = randf_range(220.0,880.0)
		amplitude = 0.5
	
	
func fill_buffer() -> void:
	var increment: float = pulse_hz/sample_hz
	var frames_available: int = playback.get_frames_available()
	
	for i in range(frames_available):
		var sample: float = sin(phase * TAU) * amplitude
		playback.push_frame(Vector2.ONE*sample)
		phase = fmod(phase + increment, 1.0)
		
		amplitude = max(0.0, amplitude - 0.0003)
		pulse_hz += 0.01
		
		
