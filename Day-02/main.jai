#import "Basic";
#import "String";
#import "File";
#import "Compiler";

#run solve();

WAYPOINT_PATTERN :: string.["r", "o", "y", "g", "b", "v"];

solve :: () {
	set_build_options_dc(.{do_output=false});

	input_string, success := read_entire_file("input.txt");
	if !success {
		print("\nCouldn't load input!\n");
		return;
	}

	distance_travelled, index := 0;

	for char: input_string {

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

	print("Distance Travelled! [%]\n", distance_travelled);
}
