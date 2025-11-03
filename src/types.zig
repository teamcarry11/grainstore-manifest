//! types: grainstore manifest data structures
//!
//! What should exist in your grainstore? This module defines
//! the declarative specification for mirrored content.

const std = @import("std");

// A repository to mirror into the grainstore.
//
// This declarative specification tells grainmirror what
// external content should be available in your workspace.
pub const MirrorRepo = struct {
    // Source platform (github, gitlab, codeberg)
    platform: []const u8,
    
    // Organization or user name
    org: []const u8,
    
    // Repository name
    repo: []const u8,
    
    // Target path in grainstore (relative to grainstore/)
    // Example: "github/tigerbeetle/tigerbeetle"
    target: []const u8,
    
    // Optional: specific branch or tag to mirror
    ref: ?[]const u8 = null,
};

// The complete grainstore manifest.
//
// This is the single source of truth for what external
// content should exist in your grainstore.
pub const Manifest = struct {
    // Developer name (normalized)
    devname: []const u8,
    
    // List of repositories to mirror
    repos: []const MirrorRepo,
    
    // Version of manifest format
    version: u32 = 1,
};

// Construct target path for a mirrored repository.
//
// Pattern: {platform}/{org}/{repo}
// Example: github/tigerbeetle/tigerbeetle
pub fn repo_target_path(
    allocator: std.mem.Allocator,
    repo: MirrorRepo,
) ![]const u8 {
    return std.fmt.allocPrint(
        allocator,
        "{s}/{s}/{s}",
        .{ repo.platform, repo.org, repo.repo },
    );
}

