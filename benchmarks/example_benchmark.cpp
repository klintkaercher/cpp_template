#include "lib.h"
#include <benchmark/benchmark.h>

static void BM_Add(benchmark::State& state) {
    for (auto _ : state) {
        benchmark::DoNotOptimize(MyProject::add(123, 456));
    }
}
BENCHMARK(BM_Add);

BENCHMARK_MAIN();
