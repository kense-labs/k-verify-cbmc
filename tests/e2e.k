import std;
import verify_cbmc from "..";
import os;

fn main() {
    var good: u8[>..] = []; var bad: u8[>..] = [];
    assert(read_file("tests/baseline.txt", good) && read_file("tests/mutant.txt", bad));
    assert(verify_cbmc::verdict(10, good, 9) && !verify_cbmc::verdict(10, bad, 9) && !verify_cbmc::verdict(124, good, 9) && !verify_cbmc::verdict(10, good, 10));
    print("E2E OK");
}
