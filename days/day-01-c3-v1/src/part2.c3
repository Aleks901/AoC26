module aoc::part2;
import std::io;
import std::collections::map;
alias CrateMap = HashMap{String, int};

fn String process(Allocator allocator, String input)
{
	CrateMap crates;
	crates.init(allocator);
	defer crates.free();

	Splitter ids = input.trim_right("\n").tokenize_all("\n");
	while (try raw = ids.next())
	{
		String id = raw.trim();
		int count = crates.get(id) ?? 0;
		crates.set(id, count + 1);
	}

	long product = 1;
	for (int round = 0; round < 3; round++)
	{
		String best_id;
		int best_count = 99999;

		crates.@each(; String key, int value)
		{
			if (value < best_count)
			{
				best_count = value;
				best_id = key;
			}
		};

		product *= best_id.to_long()!!;
		crates.remove(best_id);
	}

	return string::format(allocator, "%d", product);
}

fn void example() @test
{
	String answer = process(mem, $embed("../example2.txt"));
	defer free(answer);
	test::eq(answer, "193050");
}