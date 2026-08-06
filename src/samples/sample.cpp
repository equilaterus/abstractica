#pragma once
#include <cstddef>
#include <stdio.h>
#ifndef NON_EDITOR_BUILD
 #define NON_EDITOR_BUILD 0
#endif

#define GAME_RES_HALF_W     160.0

//
// CORE
//

typedef struct {
    float parallax;      // Parallax factor (1.0f = camera locked)
    float scale;
} Game_Element;

typedef enum {
    EGUI_Font_Default,
    EGUI_Font_GUI,
    EGUI_Font_ShareTech,
    EGUI_Font_Count
} EGUI_Font;

Game_Element Make_GameElement() {
    Game_Element element = {
        .parallax   =   GAME_RES_HALF_W,
        .scale      =   GAME_RES_HALF_W
    };
    return element;
}

int main() {
    Game_Element element = Make_GameElement();
    // Check parallax
    if (element.parallax == 0) {
        printf("zero parallax");
        return 1;
    }
    return 0;
}
