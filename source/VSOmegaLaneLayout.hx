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

	public static inline function laneFromRaw(rawLane:Int):Int
	{
		return ((rawLane % LANE_COUNT) + LANE_COUNT) % LANE_COUNT;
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
}
