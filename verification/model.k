import std;
import perf_perfetto from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let t1s = [50, 100, 150];
    let t2s = [90, 150, 200];
    for uid in 0..2 {
        for i1 in 0..3 {
            for i2 in 0..3 {
                let ts = [100, t1s[i1], t2s[i2]];
                let exp = uid > 0 && t1s[i1] >= 100 && t2s[i2] >= t1s[i1];
                let r = perf_perfetto::convert_trace(uid, ts[..]);
                let post = if exp { r.rc == 0 && r.packet_count == 3 && r.span_ns == t2s[i2] - 100 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
