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
    print("E2E OK");
}
