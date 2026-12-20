import std;
import perf_symbols from "..";

fn main() {
    let t = perf_symbols::SymTable { .. };
    let r = perf_symbols::symbolize(t, 4120);
    assert(r.ok && r.func_id == 10 && r.offset_in_func == 24);

    let end = perf_symbols::symbolize(t, 4160);
    assert(!end.ok && end.rc == 2);
    assert(perf_symbols::symbols_diagnostic(end.rc) == "sampled IP does not map to any known function");
    let e1 = perf_symbols::symbolize(t, -1);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
