#import "Basic";
#import "String";
#import "File";
#import "Compiler";

#run solve();

solve :: () {
	set_build_options_dc(.{do_output=false});

	input_string, success := read_entire_file("input.txt");
	if !success {
		print("Couldn't load input!\n");
		return;
	}

	file_strings := split(input_string, "\n");
	tree_positions: [..] Vector2;

	for row, y: file_strings {
		for char, x: row {
			if char == cast(u8) #char "#" then array_add(*tree_positions, .{x, y});
		}
	}

	for position: tree_positions {
		print("%\n", position);
	}

	print("Time to solve the map!\n");
}

Vector2 :: struct {
    x, y: int;

	#place x;
    component: [2] int = ---;
}
