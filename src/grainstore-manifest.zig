//! grainstore-manifest: declarative workspace specification
//!
//! What should exist in your grainstore? This tool helps you
//! declare and manage the external content you want to mirror.

const std = @import("std");

// hey, what's "std", short for "standard"? great question!
//
// The Zig standard library gives us tools we need without
// any hidden magic. Everything is explicit and clear.
// Does this make sense?

// Re-export our modules for external use.
//
// Why re-export? This pattern creates a clean public API.
// Users import "grainstore-manifest" and get everything,
// but internally we keep concerns separated into modules.
pub const types = @import("types.zig");
pub const format = @import("format.zig");

// Re-export commonly used types for convenience.
pub const MirrorRepo = types.MirrorRepo;
pub const Manifest = types.Manifest;
pub const format_manifest = format.format_manifest;

test "grainstore-manifest module" {
    const testing = std.testing;
    _ = testing;
    
    // This test just ensures all modules compile and link.
    // Individual functionality is tested in their respective
    // module files.
}

