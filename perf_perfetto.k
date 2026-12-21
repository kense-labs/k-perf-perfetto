namespace perf_perfetto;

import std;
import .internal.perf_perfetto_core;

struct PerfettoPacket {
    ok:           bool = false,
    rc:           i64  = 0,
    packet_count: i64  = 0,
    span_ns:      i64  = 0,
}

inline fn perfetto_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid track UUID or empty packet stream"; }
    return "non-monotonic Perfetto packet timestamps";
}

inline fn convert_trace(track_uuid: i64, timestamps: const i64[:]) -> PerfettoPacket {
    if !perf_perfetto_core::track_ok(track_uuid) || timestamps.len == 0 {
        return PerfettoPacket { ok: false, rc: 1, .. };
    }
    for i in 0..timestamps.len {
        if timestamps[i] < 0 {
            return PerfettoPacket { ok: false, rc: 2, .. };
        }
        if i > 0 && timestamps[i] < timestamps[i - 1] {
            return PerfettoPacket { ok: false, rc: 2, .. };
        }
    }
    let span = timestamps[timestamps.len - 1] - timestamps[0];
    return PerfettoPacket { ok: true, rc: 0, packet_count: timestamps.len, span_ns: span };
}
