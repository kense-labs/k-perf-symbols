namespace perf_symbols;

import std;
import .internal.perf_symbols_core;

struct SymTable {
    count:    i64    = 2,
    starts:   i64[8] = [4096, 4200, 0, 0, 0, 0, 0, 0],
    ends:     i64[8] = [4160, 4300, 0, 0, 0, 0, 0, 0],
    func_ids: i64[8] = [10, 20, 0, 0, 0, 0, 0, 0],
}

struct SymbolizedIp {
    ok:             bool = false,
    rc:             i64  = 0,
    func_id:        i64  = 0,
    offset_in_func: i64  = 0,
}

inline fn symbols_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid sampled instruction pointer"; }
    return "sampled IP does not map to any known function";
}

inline fn symbolize(t: const SymTable&, ip: i64) -> SymbolizedIp {
    if !perf_symbols_core::ip_valid(ip) {
        return SymbolizedIp { ok: false, rc: 1, .. };
    }
    for i in 0..8 {
        if i >= t.count { break; }
        if ip >= t.starts[i] && ip < t.ends[i] {
            return SymbolizedIp { ok: true, rc: 0, func_id: t.func_ids[i], offset_in_func: ip - t.starts[i] };
        }
    }
    return SymbolizedIp { ok: false, rc: 2, .. };
}
