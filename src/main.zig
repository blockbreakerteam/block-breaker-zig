//! Block Breaker Game Engine for Zig
//! Homepage: https://block-breaker-game.com
const std = @import("std");
pub const Block = struct { x: f32, y: f32, w: f32, h: f32, hp: i32, alive: bool };
pub const Ball = struct { x: f32, y: f32, dx: f32, dy: f32, r: f32 };
pub const Game = struct {
    score: i32 = 0, lives: i32 = 3, level: i32 = 1,
    ball: Ball = .{ .x = 240, .y = 615, .dx = 212, .dy = -212, .r = 5 },
    pub fn update(self: *Game, dt: f32) []const u8 {
        self.ball.x += self.ball.dx * dt;
        self.ball.y += self.ball.dy * dt;
        if (self.ball.y > 640) { self.lives -= 1; return if (self.lives <= 0) "game_over" else "life_lost"; }
        return "playing";
    }
};
