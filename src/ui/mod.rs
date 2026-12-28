//! Native graphical shell (egui / eframe).

mod app;
pub mod launch;

pub use app::run_gui;

pub const APP_NAME: &str = "QuickGitRust";
pub const APP_TAGLINE: &str = "Native Git client — Rust rewrite of QuickGit";
pub mod chrome_icons;
pub mod chromebook_shell;
pub mod theme;
mod theme_data;
