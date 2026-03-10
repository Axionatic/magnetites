Camera cam;
Magnetite[] magnetites;
NoiseStrategy noiseStrategy;

void setup() {
  size(1600, 900, P3D);
  frameRate(60);
  colorMode(HSB, 360, 100, 100, 100);
  cam = new Camera();

  noiseStrategy = new MultiAxisNoise();

  // Build sphere geometry
  Icosphere ico = new Icosphere(SPHERE_DETAIL);
  PVector[][] faces = ico.getFaces();
  magnetites = new Magnetite[faces.length];
  for (int i = 0; i < faces.length; i++) {
    magnetites[i] = new Magnetite(faces[i][0], faces[i][1], faces[i][2], noiseStrategy, frameCount);
  }
}

void draw() {
  background(BACKGROUND);
  lights();
  lightSpecular(SPECULAR, SPECULAR, SPECULAR);
  specular(SPECULAR, SPECULAR, SPECULAR);

  pushMatrix();
    cam.applyTransform();

    stroke(0, 0, 0, 100);
    strokeWeight(1);
    for (Magnetite magnetite : magnetites) {
      magnetite.update(frameCount);
      magnetite.display();
    }

  popMatrix();

  // HUD: show current noise mode
  hint(DISABLE_DEPTH_TEST);
  noLights();
  camera();
  noStroke();
  fill(0, 0, 100);
  textSize(14);
  textAlign(LEFT, BOTTOM);
  text(noiseStrategy.label(), 10, height - 10);
  hint(ENABLE_DEPTH_TEST);
}

void mousePressed() {
  cam.handleMousePressed(mouseX, mouseY);
}

void mouseDragged() {
  cam.handleMouseDragged(mouseX, mouseY);
}

void keyPressed() {
  switch (key) {
    case '1': setNoiseStrategy(new PerlinWaveNoise()); break;
    case '2': setNoiseStrategy(new MultiAxisNoise()); break;
    case '3': setNoiseStrategy(new DomainWarpNoise()); break;
    case '4': setNoiseStrategy(new MultiOctaveNoise()); break;
  }
}

void setNoiseStrategy(NoiseStrategy strategy) {
  noiseStrategy = strategy;
  for (Magnetite magnetite : magnetites) {
    magnetite.setNoiseStrategy(strategy);
  }
}

void mouseWheel(MouseEvent event) {
  cam.zoom(int(event.getCount()));
}
