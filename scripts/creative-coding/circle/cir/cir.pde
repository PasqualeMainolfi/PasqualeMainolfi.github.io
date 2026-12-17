int N_POINTS =  1024;
float step = (float) N_POINTS / TWO_PI;

void setup() {
    size(500, 500);
}

void draw() {
    background(0);

    pushMatrix();
    beginShape();
    noFill();
    strokeWeight(1);
    stroke(255);
    translate(width / 2, height / 2);
    for (int i = 0; i < N_POINTS; i++) {
        float r = random(0.7, 1.0) * (width * 0.7) / 2.0;
        float theta = step * (float) i;
        float x = r * cos(theta);
        float y = r * sin(theta);
        vertex(x, y);
    }
    endShape();
    popMatrix();

    delay(50);

}
