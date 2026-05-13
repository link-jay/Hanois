#include <stdio.h>

void hanoi(char source, char target, char mid, size_t layers) {
  if (layers == 1) {
    printf("move %c to %c.\n", source, target);
  } else {
    hanoi(source, mid, target, layers - 1);
    printf("move %c to %c.\n", source, target);
    hanoi(mid, target, source, layers - 1);
  }
}

int main() {
  hanoi('A', 'C', 'B', 5);
  return 0;
}
