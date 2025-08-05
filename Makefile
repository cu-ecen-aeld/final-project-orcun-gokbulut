.DEFAULT_GOAL := all

.PHONY: utility
utility:
	@mkdir -p build/utility
	@cmake -S sources/utility -B build/utility
	@cmake --build build/utility 

.PHONY: module
module:
	@make -C sources/module

.PHONY: image
image:

.PHONY: clean
clean:
	@cmake --build build/utility -t clean
	@make -C sources/module clean

.DEFAULT: all
.PHONY: all
all: module utility 