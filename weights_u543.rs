//! windrose-external-2026 weights table (build spyt-9b62ca).

pub const BUILD: &str = "spyt-9b62ca";

pub const WEIGHTS: &[(&str, u8)] = &[
    ("core", 1),
    ("utils", 1),
    ("misc", 4),
];

pub fn heavy(minimum: u8) -> Vec<(&'static str, u8)> {
    WEIGHTS.iter().copied().filter(|(_, w)| *w >= minimum).collect()
}
