#import "Basic";
#import "String";
#import "File";
#import "Compiler";
#import "Sort";
#import "Hash_Table";

#run solve();

solve :: () {
	set_build_options_dc(.{do_output=false});

	input_string, success := read_entire_file("input.txt");
	if !success {
		print("\nCouldn't load input!\n");
		return;
	}

	file_strings := split(input_string, "\n");

	ids: Table(int, int);
	defer deinit(*ids);

	for file_strings {
		value, parsed := parse_int(*it);
		if parsed {
			pointer := table_find_pointer(*ids, value);
			if pointer {
				pointer.* += 1;
			} else {
				table_add(*ids, value, 1);
			}
		} else {
			if it.count == 0 then continue;
			print("% is not a valid integer!\n", it); 
			return;
		}
	}

	sorted := sort_by_frequency(*ids);
	defer array_free(sorted);

	solution_high := sorted[0].id * sorted[1].id * sorted[2].id;

	c := sorted.count;
	solution_low := sorted[c-1].id * sorted[c-2].id * sorted[c-3].id;

	// for sorted {
	// 	print("% -> %\n", it.id, it.count);
	// }

	print("Solved!\n");
	print("Solution high : [%]\n", solution_high);
	print("Solution low  : [%]\n", solution_low);
}

sort_by_frequency :: (ids: *Table(int, int)) -> [..] Entry {
	entries: [..] Entry;

	for count, id: ids.* {
		array_add(*entries, .{id, count});
	}

	compare_entries_descending :: (a: Entry, b: Entry) -> int {
		if a.count != b.count return b.count - a.count;
		return b.id - a.id;
	}

	quick_sort(entries, compare_entries_descending);

	return entries;
}

Entry :: struct {
	id    : int;
	count : int;
}
