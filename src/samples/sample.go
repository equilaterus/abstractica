package main

import (
	"fmt"
	"strings"
)

const defaultColor = "#AAAEB3"

type Theme struct {
	Name   string
	Colors map[string]string
}

func (theme Theme) Resolve(token string) string {
	if color, ok := theme.Colors[token]; ok {
		return strings.ToUpper(color)
	}
	return defaultColor
}

func main() {
	theme := Theme{Name: "Abstractica", Colors: map[string]string{"keyword": "#dc7c57"}}
	fmt.Printf("%s: %s\n", theme.Name, theme.Resolve("keyword"))
}
