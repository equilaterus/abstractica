use std::collections::HashMap;

const DEFAULT_COLOR: &str = "#AAAEB3";

#[derive(Debug, Clone)]
struct Theme {
    name: String,
    colors: HashMap<String, String>,
}

impl Theme {
    fn resolve(&self, token: &str) -> &str {
        self.colors
            .get(token)
            .map(String::as_str)
            .unwrap_or(DEFAULT_COLOR)
    }
}

fn main() {
    let theme = Theme {
        name: "Abstractica".to_owned(),
        colors: HashMap::from([("keyword".into(), "#DC7C57".into())]),
    };
    println!("{}: {}", theme.name, theme.resolve("keyword"));
}
