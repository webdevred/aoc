#include "stdio.h"
#include "stdlib.h"

int main(void) {
  FILE *file;
  char *line = NULL;
  size_t len = 0;
  size_t line_len = 0;
  unsigned int jolts[2] = {0};
  unsigned  int new_jolt = 0;
  unsigned int total_jolts;
  char jolt_char[2];
  file = fopen("data.txt", "r");
  while ((line_len = getline(&line, &len, file)) != -1) {
    jolts[1] = 0;
    jolts[0] = 0;
    for (int i = 0; i < line_len - 1; i++) {
      jolt_char[0] = line[i];
      new_jolt = atoi(jolt_char);
      if (! jolts[0] || line_len - 2 != i  && jolts[0] < new_jolt) {
        jolts[0] = new_jolt;
        jolts[1] = 0;
      } else if (! jolts[1] || jolts[1] == 0 || jolts[1] < new_jolt) {
        jolts[1] = new_jolt;
      }
      printf("i: %d l: %ld stored jolts: %d %d current jolt: %d\n", i, line_len, jolts[0], jolts[1], new_jolt);
    }

    total_jolts += jolts[0] * 10;
    total_jolts += jolts[1];

  }
  printf("total jolts: %d", total_jolts);

  fclose(file);
  if (line) {
    free(line);
  }
}
