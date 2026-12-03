const std = @import("std");
const utils = @import("utils.zig");
const Entry = std.AutoHashMap(i32, i32).Entry;

pub fn main(init: std.process.Init) !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const allocator = arena.allocator();

    var line_bytes = try utils.readAllFileLines(init.io, "inputs/day01.txt", allocator);

    var numbers: std.ArrayList(i32) = .empty;
    while (line_bytes.next()) |bytes| {
        if (bytes.len == 0) continue;
        const n = try std.fmt.parseInt(i32, bytes, 10);
        try numbers.append(allocator, n);
    }

    const p1 = part1(allocator, numbers);
    std.debug.print("Part 1: {any}\n", .{p1});

    const p2 = part2(allocator, numbers);
    std.debug.print("Part 2: {any}\n", .{p2});
}

fn part1(allocator: std.mem.Allocator, numbers: std.ArrayList(i32)) !i32 {
    const counts = try tallyNumbers(allocator, numbers);
    const entries = try sortedEntries(allocator, counts);

    var product: i32 = 1;
    for (entries[0..3]) |entry| {
        product *= entry.key_ptr.*;
    }

    return product;
}

fn part2(allocator: std.mem.Allocator, numbers: std.ArrayList(i32)) !i32 {
    const counts = try tallyNumbers(allocator, numbers);
    const entries = try sortedEntries(allocator, counts);

    var product: i32 = 1;
    for (entries[entries.len - 3 .. entries.len]) |entry| {
        product *= entry.key_ptr.*;
    }

    return product;
}

fn tallyNumbers(allocator: std.mem.Allocator, numbers: std.ArrayList(i32)) !std.AutoHashMap(i32, i32) {
    var counts = std.AutoHashMap(i32, i32).init(allocator);
    for (numbers.items) |n| {
        if (counts.contains(n)) {
            counts.getPtr(n).?.* += @as(i32, 1);
        } else {
            try counts.put(n, 1);
        }
    }
    return counts;
}

fn sortedEntries(allocator: std.mem.Allocator, counts: std.AutoHashMap(i32, i32)) ![]Entry {
    var entries: std.ArrayList(Entry) = try .initCapacity(allocator, counts.count());
    var iterator = counts.iterator();
    while (iterator.next()) |entry| {
        try entries.append(allocator, entry);
    }

    std.mem.sort(Entry, entries.items, {}, sortEntry);
    return entries.items;
}

fn sortEntry(_: void, lhs: Entry, rhs: Entry) bool {
    if (lhs.value_ptr.* > rhs.value_ptr.*) return true;
    return false;
}
