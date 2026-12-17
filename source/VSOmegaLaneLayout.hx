package;

/**
 * VSOmega's native six-lane chart layout.
 *
 * Raw chart lanes 0-5 belong to one side and 6-11 to the other.
 * The order is intentionally not a conventional 6K order:
 * LEFT, DOWN, RIGHT, LEFT2, UP, RIGHT2.
 *
 * This class only describes the source chart semantics. Gameplay code must
 * still choose the correct side using the chart section/opponent mode.
 */
class VSOmegaLaneLayout
{
	public static inline var LANE_COUNT:Int = 6;
	public static inline var RAW_LANE_COUNT:Int = 12;

	public static final laneNames:Array<String> = [
		'LEFT',
		'DOWN',
		'RIGHT',
		'LEFT2',
		'UP',
		'RIGHT2'
	];

	// Character animations intentionally reuse directions for the duplicate
	// left/right lanes, matching the original VSOmega implementation.
	public static final noteColorPrefixes:Array<String> = ['purple', 'blue', 'red', 'yellow', 'lavender', 'navy'];

	public static final receptorPressedPrefixes:Array<String> = ['left press', 'down press', 'right press', 'left2 press', 'up press', 'right2 press'];
	public static final receptorConfirmPrefixes:Array<String> = ['left confirm', 'down confirm', 'right confirm', 'left2 confirm', 'up confirm', 'right2 confirm'];

	public static final characterAnimations:Array<String> = [
		'singLEFT',
		'singDOWN',
		'singRIGHT',
		'singLEFT',
		'singUP',
		'singRIGHT'
	];

	public static inline function isValidRawLane(rawLane:Int):Bool
	{
		return rawLane >= 0 && rawLane < RAW_LANE_COUNT;
	}

	public static inline function laneFromRaw(rawLane:Int, layoutLaneCount:Int = LANE_COUNT):Int
	{
		return ((rawLane % layoutLaneCount) + layoutLaneCount) % layoutLaneCount;
	}

	public static inline function sideFromRaw(rawLane:Int):Int
	{
		return rawLane >= LANE_COUNT ? 1 : 0;
	}

	public static inline function getCharacterAnimation(lane:Int):String
	{
		return characterAnimations[(lane % LANE_COUNT + LANE_COUNT) % LANE_COUNT];
	}

	public static inline function getLaneName(lane:Int):String
	{
		return laneNames[(lane % LANE_COUNT + LANE_COUNT) % LANE_COUNT];
	}

	public static inline function getNoteColorPrefix(lane:Int):String
	{
		return noteColorPrefixes[(lane % LANE_COUNT + LANE_COUNT) % LANE_COUNT];
	}
}
