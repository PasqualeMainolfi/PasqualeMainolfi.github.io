class Block {
  
  float x;
  float y;
  float w;
  float h;
  boolean is_visible;
  
  Block(float x_, float w_, float h_, boolean is_visible_) {
    this.x = x_;
    this.y = -h_;
    this.w = w_;
    this.h = h_;
    this.is_visible = is_visible_;
  }
  
  void update(float v) {
    if (this.is_visible) {
      this.y += v;
    }
    
    if (this.y >= height) {
      this.is_visible = random(1) > 0.5;
      this.y = -this.h;
      this.x = random(0, width);
      this.w = random(3, 10);
      this.h = random(3, 10);
    }
    
    if (!this.is_visible) {
      float r = random(1);
      if (r < 0.01) this.is_visible = true;
    }
  }
  
  void show() {
    fill(255);
    rect(this.x, this.y, this.w, this.h);
  }
  


}

int n = 700;
Block[] blocks = new Block[n];

void setup() {
    size(700, 700);
    for (int i = 0; i < n; i++) {
      blocks[i] = new Block(random(0, width), random(3, 10), random(3, 10), random(1) > 0.5);
    }
}

void draw() {
    background(0);
    
    for (int i = 0; i < n; i++) {
      blocks[i].update(random(0.5, 1.2));
    }
    
    for (int i = 0; i < n; i++) {
      blocks[i].show();
    }
}
