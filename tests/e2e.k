import std;
import perf_perfetto from "..";

fn main() {
    let ts = [100, 120, 120, 250];
    let r = perf_perfetto::convert_trace(77, ts[..]);
    assert(r.ok && r.packet_count == 4 && r.span_ns == 150);

    let back = [100, 90, 200];
    let bad = perf_perfetto::convert_trace(77, back[..]);
    assert(!bad.ok && bad.rc == 2);
    assert(perf_perfetto::perfetto_diagnostic(bad.rc) == "non-monotonic Perfetto packet timestamps");
    let e1 = perf_perfetto::convert_trace(0, ts[..]);
    assert(!e1.ok && e1.rc == 1);
    let neg = [-1, 10, 20];
    let e2 = perf_perfetto::convert_trace(77, neg[..]);
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
