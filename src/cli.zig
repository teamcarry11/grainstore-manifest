//! cli: command line interface for grainstore-manifest
//!
//! This tool helps you create and manage grainstore manifests
//! interactively or from command line arguments.

const std = @import("std");
const manifest = @import("grainstore-manifest.zig");

// Command line options for manifest management.
//
// We use full word names internally for clarity, but support
// short options on the command line for convenience.
const Options = struct {
    interactive: bool = false, // -i or --interactive
    devname: ?[]const u8 = null, // -n or --devname
    add_repo: bool = false, // -a or --add
    platform: ?[]const u8 = null, // -p or --platform
    org: ?[]const u8 = null, // -o or --org
    repo: ?[]const u8 = null, // -r or --repo
    show: bool = false, // -s or --show
};

// Print usage information.
fn print_usage() !void {
    const stdout = std.io.getStdOut().writer();
    try stdout.print(
        \\grainstore-manifest - declarative workspace specification
        \\
        \\Usage:
        \\  grainstore-manifest [options]
        \\  grainstore-manifest --interactive
        \\
        \\Options:
        \\  -i, --interactive    Interactive mode (prompts for values)
        \\  -n, --devname NAME   Developer name (e.g. kae3g, jorangreef)
        \\  -a, --add            Add a repository to mirror
        \\  -p, --platform NAME  Source platform (github, gitlab, codeberg)
        \\  -o, --org NAME       Organization or user name
        \\  -r, --repo NAME      Repository name
        \\  -s, --show           Show current manifest
        \\      --help           Show this help
        \\
        \\Examples:
        \\  grainstore-manifest --interactive
        \\  grainstore-manifest -n kae3g -a -p github -o tigerbeetle -r tigerbeetle
        \\  grainstore-manifest --show
        \\
        \\
    , .{});
}

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    const stdout = std.io.getStdOut().writer();
    
    try stdout.print("grainstore-manifest (work in progress)\n\n", .{});
    try stdout.print("This tool will help you declare what external repos\n", .{});
    try stdout.print("should be mirrored into your grainstore.\n\n", .{});
    try stdout.print("Pattern: grainstore/{{platform}}/{{org}}/{{repo}}\n", .{});
    try stdout.print("Example: grainstore/github/tigerbeetle/tigerbeetle\n\n", .{});
    
    _ = allocator;
}

