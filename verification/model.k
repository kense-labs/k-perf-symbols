import std;
import perf_symbols from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let t = perf_symbols::SymTable { .. };
    let ips = [0, 4095, 4096, 4159, 4160, 4199, 4200, 4299, 4300];
    for rep in 0..2 {
        for i in 0..9 {
            let ip = ips[i];
            let exp = (ip >= 4096 && ip < 4160) || (ip >= 4200 && ip < 4300);
            let wf = if ip >= 4096 && ip < 4160 { 10 } else { 20 };
            let r = perf_symbols::symbolize(t, ip);
            let post = if exp { r.rc == 0 && r.func_id == wf && r.offset_in_func >= 0 } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
