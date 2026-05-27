const std = @import("std");
const STDOUT = std.Io.File.stdout();

fn hanoi(output: *std.Io.File.Writer, source: u8, target: u8, mid: u8, layers: i32) !void {
    if (layers == 1) {
        try output.interface.print("move {c} to {c}.\n", .{ source, target });
    } else {
        try hanoi(output, source, mid, target, layers - 1);
        try output.interface.print("move {c} to {c}.\n", .{ source, target });
        try hanoi(output, mid, target, source, layers - 1);
    }
}

pub fn main(init: std.process.Init) !void {
    var stdout = STDOUT.writer(init.io, &.{});
    try hanoi(&stdout, 'A', 'C', 'B', 5);
}
