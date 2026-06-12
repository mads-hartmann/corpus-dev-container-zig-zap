const std = @import("std");
const zap = @import("zap");

fn portFromEnv(allocator: std.mem.Allocator) !u16 {
    const value = std.process.getEnvVarOwned(allocator, "PORT") catch |err| switch (err) {
        error.EnvironmentVariableNotFound => return 3000,
        else => return err,
    };
    defer allocator.free(value);

    return std.fmt.parseInt(u16, value, 10);
}

fn onRequest(request: zap.Request) !void {
    if (request.path) |path| {
        if (std.mem.eql(u8, path, "/healthz")) {
            try request.sendBody("{\"status\":\"ok\",\"framework\":\"zap\"}");
            return;
        }
    }

    try request.sendBody("Hello from Zig Zap");
}

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();

    const port = try portFromEnv(gpa.allocator());
    var listener = zap.HttpListener.init(.{
        .port = port,
        .on_request = onRequest,
        .log = true,
    });
    try listener.listen();

    std.debug.print("Listening on 0.0.0.0:{d}\n", .{port});

    zap.start(.{
        .threads = 2,
        .workers = 2,
    });
}
