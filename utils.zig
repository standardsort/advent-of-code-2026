const std = @import("std");
const mem = std.mem;
const Io = std.Io;

pub fn readAllFileLines(io: Io, path: []const u8, gpa: mem.Allocator) !mem.SplitIterator(u8, .sequence) {
    const data = try readAllFileContents(io, path, gpa);
    return std.mem.splitSequence(u8, data, "\n");
}

pub fn readAllFileContents(io: Io, path: []const u8, gpa: mem.Allocator) ![]u8 {
    return Io.Dir.cwd().readFileAlloc(io, path, gpa, Io.Limit.unlimited);
}
