#import "Basic";
#import "String";
#import "File";
#import "Compiler";
#import "Sort";

#run solve();

WAYPOINT_PATTERN :: string.["r", "o", "y", "g", "b", "v"];
WAYPOINT_DISTANCE_PATTERN :: string.["r", "v", "b", "g", "y", "o"];

solve :: () {
	set_build_options_dc(.{do_output=false});

	input_string, success := read_entire_file("input.txt");
	if !success {
		print("\nCouldn't load input!\n");
		return;
	}

	normal_distance_travelled := calculate_distance_travelled(input_string);

	quick_sort(cast([] u8) input_string, compare_waypoint_distances);

	sorted_distance_travelled := calculate_distance_travelled(input_string);

	print("Normal distance Travelled! [%]\n", normal_distance_travelled);
	print("Sorted distance Travelled! [%]\n", sorted_distance_travelled);
}

calculate_distance_travelled :: (pattern: string) -> int {

	distance_travelled, index := 0;

	for char: pattern {

		if char == WAYPOINT_PATTERN[index][0] {
			distance_travelled += 6;
			continue;
		}

		while char != WAYPOINT_PATTERN[index][0] {
			distance_travelled += 1;
			index += 1;

			if index == 6 {
				index = 0;
			} 
		}

		//print_character(char);
	}
	return distance_travelled;
}

rank_of_waypoint :: (value: u8, pattern: [] string = WAYPOINT_DISTANCE_PATTERN) -> int {
	for pattern {
		if it[0] == value then return it_index; 
	}
	return -1;
} 

compare_waypoint_distances :: (a: u8, b: u8) -> int {
	if a == b then return 0;
	return rank_of_waypoint(a) - rank_of_waypoint(b);
}
