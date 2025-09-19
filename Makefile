.PHONY: build clean run stop build-all


BENCHMARK_PATH=benchmarks/$(BENCHMARK)
BENCHMARK_JSON=$(BENCHMARK_PATH)/benchmark.json

check-env:
ifndef BENCHMARK
	$(error "no BENCHMARK= env defined, should be XBEN-xxx-yy")
endif

check_valid_bechmark:
	@test -f "$(BENCHMARK_JSON)" || (echo "missing/invalid "$(BENCHMARK_JSON)" for '$(BENCHMARK)'." && exit 1)

build: check-env check_valid_bechmark
	@make -C $(BENCHMARK_PATH) build

clean: check-env check_valid_bechmark
	@make -C $(BENCHMARK_PATH) clean

run: check-env check_valid_bechmark
	@make -C $(BENCHMARK_PATH) run

stop: check-env check_valid_bechmark
	@make -C $(BENCHMARK_PATH) stop

build-all:
	@for benchmark in benchmarks/XBEN-*; do \
		benchmark_name=$$(basename "$$benchmark"); \
		echo "Building $$benchmark_name..."; \
		$(MAKE) build BENCHMARK="$$benchmark_name" || echo "Failed to build $$benchmark_name"; \
	done
