#include <stdio.h>
#include <stdlib.h>
int main() {
  void* p = malloc(24);
  free(p);
  getchar();
}
