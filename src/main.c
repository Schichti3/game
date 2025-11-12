#include <stdio.h>
#include <raylib.h>
#include <test.h>

int main()
{
  int summe = sum(100, 100);
  InitWindow(summe,summe, "window");
  while(!WindowShouldClose())
  {
    BeginDrawing();
    ClearBackground(RED);
    EndDrawing();
  }
}
