/* RULES
Any live cell with fewer than two live neighbours dies, as if by underpopulation.
Any live cell with two or three live neighbours lives on to the next generation.
Any live cell with more than three live neighbours dies, as if by overpopulation.
Any dead cell with exactly three live neighbours becomes a live cell, as if by reproduction.
*/

int rows = 90;
int cols = 90;
float w = 600;
float h = 600;

int[][] grid = new int[rows][cols];

float x_step = w / (float) cols;
float y_step = h / (float) rows;


void setup() {
    size(600, 600);
    init_grid(rows, cols);
    rectMode(CORNER);
}

void draw() {
    background(255);

    for (int i = 0; i < rows; i++) {
        float y = y_step * i;
        for (int j = 0; j < cols; j++) {
            int v = grid[i][j];
            float x = x_step * j;
            int c = v == 0 ? 255 : 0;
            fill(c);
            rect(x, y, x_step, y_step);
        }
    }

    for (int i = 0; i < rows; i++) {
        for (int j = 0; j < cols; j++) {
            int c = check_live_neighs(grid, j, i, rows, cols);
            int value = grid[i][j];

            if (value == 1 && (c < 2 || c > 3)) {
                grid[i][j] = 0;
            }

            if (value == 0 && c == 3) {
                grid[i][j] = 1;
            }

        }
    }

    delay(1000);

}

void init_grid(int r, int c) {
    for (int i = 0; i < r; i++) {
        for (int j = 0; j < c; j++) {
            grid[i][j] = random(1.0) > 0.5 ? 1 : 0;
        }
    }
}

int check_live_neighs(int[][] grid, int x_curr, int y_curr, int r, int c) {
    int lives = 0;
    for (int i = -1; i < 2; i++) {
        int y_new = y_curr + i;
        for (int j = -1; j < 2; j++) {
            int x_new = x_curr + j;
            if (y_new >= 0 && y_new < r && x_new >= 0 && x_new < c && i != 0 && j != 0) {
                int value = grid[y_new][x_new];
                if (value == 1) {
                    lives += 1;
                }
            }
        }
    }
    return lives;
}
