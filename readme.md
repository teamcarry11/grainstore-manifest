# grainstore-manifest

declarative workspace specification for grain network

## what is grainstore-manifest?

grainstore-manifest is the single source of truth for what external
content should exist in your grainstore. it declares which repositories
to mirror without actually storing them in git.

## philosophy

instead of committing external repos (which creates nested .git
folders and bloats the monorepo), we declare what should exist
and let grainmirror realize it.

this is like nix: declarative specification + imperative realization.

## structure

mirrors are organized by platform and ownership:

```
grainstore/
  github/
    tigerbeetle/
      tigerbeetle/
    matklad/
      rust-analyzer/
```

pattern: `grainstore/{platform}/{org}/{repo}`

## architecture

grainstore-manifest is decomplected into focused modules:

- `types.zig` - manifest data structures
- `format.zig` - display and serialization
- `grainstore-manifest.zig` - public API and re-exports
- `cli.zig` - command line interface

each module has one clear responsibility. this makes the code
easier to understand, test, and extend.

## usage

```zig
const std = @import("std");
const manifest = @import("grainstore-manifest");

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    const repos = [_]manifest.MirrorRepo{
        .{
            .platform = "github",
            .org = "tigerbeetle",
            .repo = "tigerbeetle",
            .target = "github/tigerbeetle/tigerbeetle",
        },
    };
    
    const m = manifest.Manifest{
        .devname = "kae3g",
        .repos = &repos,
    };
    
    const stdout = std.io.getStdOut().writer();
    try manifest.format_manifest(stdout, m);
}
```

## command line

```bash
# Interactive mode
grainstore-manifest --interactive

# Add repository
grainstore-manifest -n kae3g -a -p github -o tigerbeetle -r tigerbeetle

# Show current manifest
grainstore-manifest --show
```

## integration

grainstore-manifest declares what should exist.
grainmirror reads the manifest and makes it real.

together they provide reproducible workspace content without
committing external code to your repository.

## team

**teamcarry11** (Aquarius ♒ / XVII. The Star)

the wisdom carriers who preserve knowledge and pour it forward.
the star brings external waters (repos) into internal pools
(grainstore) for study and learning.

## dependencies

- teamtreasure02/grain-foundations (graindevname, grainspace)

## license

triple licensed: MIT / Apache 2.0 / CC BY 4.0

choose whichever license suits your needs.

