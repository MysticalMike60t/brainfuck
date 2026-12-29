/* bfenc.c - Text to Brainfuck Encoder
 *
 * Usage: bfenc [-s] text...
 *        bfenc [-s] < file
 *
 *   -s   Safe mode: never relies on cells wrapping at 8 bits
 */
#include <stdio.h>
#include <string.h>
#include <unistd.h>

#define MAXSTEP 12
#define INF (1 << 20)
#define WIDTH 76

/* A direct edge between two byte values:
 *   t == 0, u == 0   [-]          clear the cell
 *   t == 0, u != 0   + or -       plain change
 *   t != 0           [t>u<]>      multiply into the neighbouring cell */
struct op {
  signed char t, u;
};

static struct op edge[256][256];
static int cost[256][256];
static unsigned char hop[256][256];
static int safe, dir, col;

static void put(char c) {
  putchar(c);
  if (++col == WIDTH) {
    putchar('\n');
    col = 0;
  }
}

static void change(int n) {
  for (; n > 0; n--)
    put('+');
  for (; n < 0; n++)
    put('-');
}

static void add_edge(int x, int y, int c, int t, int u) {
  if (c < cost[x][y]) {
    cost[x][y] = c;
    hop[x][y] = (unsigned char)y;
    edge[x][y].t = (signed char)t;
    edge[x][y].u = (signed char)u;
  }
}

static int mag(int n) { return n < 0 ? -n : n; }

static void build(void) {
  for (int x = 0; x < 256; x++)
    for (int y = 0; y < 256; y++)
      cost[x][y] = x == y ? 0 : INF;

  for (int x = 0; x < 256; x++) {
    /* Single + and - */
    for (int s = -1; s <= 1; s += 2) {
      int y = x + s;
      if (safe && (y < 0 || y > 255))
        continue;
      add_edge(x, y & 255, 1, 0, s);
    }

    if (!x)
      continue;              /* Loops do nothing on a zero cell */
    add_edge(x, 0, 3, 0, 0); /* [-] */

    /* Multiplication loops */
    for (int t = -MAXSTEP; t <= MAXSTEP; t++) {
      int k = x, n = 0;
      if (!t)
        continue;

      /* n = iterations until the counter reaches zero */
      for (; k && n < 256; n++) {
        k += t;
        if (safe && (k < 0 || k > 255))
          break;
        k &= 255;
      }
      if (k)
        continue; /* Never terminates, or would wrap */

      for (int u = -MAXSTEP; u <= MAXSTEP; u++) {
        int y = n * u;
        if (!u || (safe && (y < 0 || y > 255)))
          continue;
        add_edge(x, y & 255, 5 + mag(t) + mag(u), t, u);
      }
    }
  }

  /* Floyd-Warshall: cheapest route between every pair of bytes */
  for (int k = 0; k < 256; k++)
    for (int i = 0; i < 256; i++)
      for (int j = 0; j < 256; j++)
        if (cost[i][k] + cost[k][j] < cost[i][j]) {
          cost[i][j] = cost[i][k] + cost[k][j];
          hop[i][j] = hop[i][k];
        }
}

static void emit(struct op o) {
  if (!o.t) {
    if (o.u)
      change(o.u);
    else {
      put('[');
      put('-');
      put(']');
    }
    return;
  }

  /* Alternate direction so only two cells are ever used */
  char out = dir ? '<' : '>', back = dir ? '>' : '<';
  put('[');
  change(o.t);
  put(out);
  change(o.u);
  put(back);
  put(']');
  put(out);
  dir = !dir;
}

static void encode(int c) {
  static int cur;

  while (cur != c) {
    int next = hop[cur][c];
    emit(edge[cur][next]);
    cur = next;
  }
  put('.');
}

static void usage(FILE *f) {
  fputs("Brainfuck Text Encoder\n"
        "\n"
        "Usage:\n"
        "  bfenc [-s] [--] text...\n"
        "  bfenc [-s] < file\n"
        "\n"
        "Options:\n"
        "  -s           Safe mode: never relies on 8-bit cell wrapping\n"
        "  -h, --help   Show this help\n"
        "  --           End of options (for text that starts with '-')\n"
        "\n"
        "Examples:\n"
        "  bfenc 'Hello, World!' > hello.bf\n"
        "  bfenc -s < notes.txt > notes.bf\n"
        "  bfenc -- '-5 degrees'\n",
        f);
}

static int fail(const char *msg, const char *arg) {
  fprintf(stderr, "bfenc: %s%s\n\n", msg, arg);
  usage(stderr);
  return 2;
}

int main(int argc, char **argv) {
  int i = 1, c = EOF;

  for (; i < argc && argv[i][0] == '-' && argv[i][1]; i++) {
    if (!strcmp(argv[i], "--")) {
      i++;
      break;
    }
    if (!strcmp(argv[i], "-h") || !strcmp(argv[i], "--help")) {
      usage(stdout);
      return 0;
    }
    if (strcmp(argv[i], "-s"))
      return fail("unknown option: ", argv[i]);
    safe = 1;
  }

  /* Validate the input before doing any work */
  if (i < argc) {
    if (i + 1 == argc && !*argv[i])
      return fail("text is empty", "");
  } else {
    if (isatty(STDIN_FILENO))
      return fail("no input given", "");
    c = getchar();
    if (c == EOF && !ferror(stdin))
      return fail("stdin is empty", "");
  }

  build();

  if (i < argc) {
    for (; i < argc; i++) {
      for (const char *p = argv[i]; *p; p++)
        encode((unsigned char)*p);
      if (i + 1 < argc)
        encode(' ');
    }
  } else {
    for (; c != EOF; c = getchar())
      encode(c);
    if (ferror(stdin)) {
      perror("bfenc: stdin");
      return 1;
    }
  }

  if (col)
    putchar('\n');
  return 0;
}
