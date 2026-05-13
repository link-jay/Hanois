#include <iostream>
using namespace std;

void hanoi(char source, char target, char mid, size_t layers) {
  if (layers == 1) {
    cout << "move " << source << " to " << target << '.' << endl;
  } else {
    hanoi(source, mid, target, layers-1);
    cout << "move " << source << " to " << target << '.' << endl;
    hanoi(mid, target, source, layers-1);
  }
}

int main() {
  hanoi('A', 'C', 'B', 5);
  return 0;
}
