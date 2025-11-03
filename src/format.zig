//! format: manifest serialization and display
//!
//! How do we display and save grainstore manifests? This module
//! handles formatting for human readability.

const std = @import("std");
const types = @import("types.zig");

// Format a manifest as human-readable text.
//
// This creates a simple, clear representation showing all
// mirrored repositories.
pub fn format_manifest(
    writer: anytype,
    manifest: types.Manifest,
) !void {
    try writer.print("grainstore manifest\n", .{});
    try writer.print("===================\n\n", .{});
    try writer.print("devname: {s}\n", .{manifest.devname});
    try writer.print("version: {d}\n\n", .{manifest.version});
    try writer.print("mirrored repositories:\n\n", .{});
    
    for (manifest.repos) |repo| {
        try writer.print("  {s}/{s}/{s}\n", .{
            repo.platform,
            repo.org,
            repo.repo,
        });
        
        if (repo.ref) |ref| {
            try writer.print("    ref: {s}\n", .{ref});
        }
        
        try writer.print("    → grainstore/{s}\n\n", .{repo.target});
    }
}

