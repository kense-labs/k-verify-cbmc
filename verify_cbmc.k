namespace verify_cbmc;

import std;
import os;

fn execute(args: const u8[:][:], timeout: i64, log: u8[>..]&) -> i64 {
    if timeout <= 0 { return -1; }
    var argv: u8[>..] = []; for arg in args { if arg.len == 0 || contains(arg, 0) { return -1; } argv.append(arg); argv.push(0); } argv.push(0);
    let path = str("check-", random_seed(), ".log"); if file_exists(path) { return -1; }
    let id = spawn(argv, path, "", timeout); if id <= 0 { return -1; }
    let status = wait(id as u64); child_close(id as u64);
    let ok = read_file(path, log); delete_file(path); return if ok { status as i64 } else { -1 };
}

fn verdict(code: i64, log: const u8[:], required: i64) -> bool {
    if code != 10 || required < 1 || !ends_with(trim(log), "VERIFICATION FAILED") { return false; }
    var reached = 0; var checked = 0;
    for line in split(log, '\n') {
        if !starts_with(line, "[") { continue; }
        if find(line, " cover: ") >= 0 {
            if !ends_with(line, ": FAILURE") { return false; } reached += 1; }
        else if ends_with(line, ": SUCCESS") { checked += 1; } else { return false; } }
    return reached == required && checked > 0;
}
fn check_bounds(binary: const u8[:], target: const u8[:], unwind: i64, required: i64, ms: i64, log: u8[>..]&) -> bool {
    if unwind < 1 || log.len > 0 || starts_with(target, "-") { return false; }
    let n = str(unwind); let code = execute([binary, target, "--function", "harness", "--unwind", n, "--unwinding-assertions"], ms, log);
    return verdict(code, log, required);
}
