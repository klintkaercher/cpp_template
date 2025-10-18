const std = @import("std");
const zcc = @import("compile_commands");

const exe_files = &[_][]const u8{"main.cpp"};
const lib_files = &[_][]const u8{"lib.cpp"};
const flags = &[_][]const u8{ "-Wall", "-Wextra", "-O3", "-std=c++23" };

pub fn build(b: *std.Build) !void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const lib = b.addLibrary(.{
        .root_module = b.addModule("my_lib", .{
            .link_libc = true,
            .link_libcpp = true,
            .target = target,
            .optimize = optimize,
        }),
        .linkage = .dynamic,
        .name = "my_lib",
    });

    lib.addIncludePath(b.path("include"));
    lib.addCSourceFiles(.{ .root = b.path("src"), .files = lib_files, .flags = flags });
    lib.installHeadersDirectory(b.path("include"), "", .{});
    b.installArtifact(lib);

    const static_lib = b.addLibrary(.{
        .root_module = b.addModule("my_lib", .{
            .link_libc = true,
            .link_libcpp = true,
            .target = target,
            .optimize = optimize,
        }),
        .linkage = .static,
        .name = "my_lib",
    });
    static_lib.addIncludePath(b.path("include"));
    static_lib.addCSourceFiles(.{ .root = b.path("src"), .files = lib_files, .flags = flags });
    static_lib.installHeadersDirectory(b.path("include"), "", .{});
    b.installArtifact(static_lib);

    const exe = b.addExecutable(.{
        .root_module = b.addModule("a.out", .{
            .link_libc = true,
            .link_libcpp = true,
            .target = target,
            .optimize = optimize,
        }),
        .name = "a.out",
        .optimize = optimize,
    });

    exe.addCSourceFiles(.{ .root = b.path("src"), .files = exe_files, .flags = flags });
    exe.linkLibrary(lib);

    b.installArtifact(exe);

    // make a list of targets that have include files and c source files
    var targets = std.ArrayList(*std.Build.Step.Compile).init(b.allocator);
    targets.append(exe) catch @panic("OOM");
    zcc.createStep(b, "cdb", targets.toOwnedSlice() catch @panic("OOM"));

    const run_cmd = b.addRunArtifact(exe);

    run_cmd.step.dependOn(b.getInstallStep());

    if (b.args) |args| {
        run_cmd.addArgs(args);
    }

    const run_step = b.step("run", "Run the app");
    run_step.dependOn(&run_cmd.step);
}
