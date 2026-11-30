libmetal_spec_blocks.a: blocks.o
	ar rcs $@ $^
blocks.o: blocks.m
	xcrun clang -fobjc-arc -fblocks -c $< -o $@
