Quaternion rot;
PVector rotateAround, eulers;
boolean rotApplied;
int sketchScale;
float baseX, baseY;
float deltaX, deltaY;
Magnetite[] magnetites;
NoiseStrategy noiseStrategy;

void setup() {
  size(1600, 900, P3D);
  frameRate(60);
  colorMode(HSB, 360, 100, 100, 100);
  rot = new Quaternion();
  rotateAround = new PVector(0,0);
  eulers = new PVector(0,0,0);
  rotApplied = true;
  sketchScale = INIT_ZOOM;

  noiseStrategy = new MultiAxisNoise();

  // Build sphere geometry
  Icosphere ico = new Icosphere(SPHERE_DETAIL);
  magnetites = new Magnetite[ico.faces.length];
  for (int i = 0; i < ico.faces.length; i++) {
    magnetites[i] = new Magnetite(ico.faces[i][0], ico.faces[i][1], ico.faces[i][2], i);
  }
}

void draw() {
  background(BACKGROUND);
  lights();
  lightSpecular(SPEC,SPEC,SPEC);
  specular(SPEC,SPEC,SPEC);

  if (!rotApplied) {
    float a = rotateAround.mag() * MOUSE_SENSITIVITY;
    rotateAround.rotate(HALF_PI);
    Quaternion rotNext = new Quaternion(a, rotateAround);
    rot = rot.mult(rotNext);
    eulers = rot.eulers();
    rotApplied = true;
  }

  pushMatrix();
    translate(width/2, height/2, 0);
    rotateZ(eulers.z);
    rotateY(eulers.y);
    rotateX(eulers.x);
    scale(sketchScale * ZOOM_STEP);

    stroke(0, 0, 0, 100);
    strokeWeight(1);
    for (int i = 0; i < magnetites.length; i++) {
      magnetites[i].update();
      magnetites[i].display();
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
  baseX = mouseX;
  baseY = mouseY;
}

void mouseDragged() {
  if ((baseX != mouseX) || (baseY != mouseY)) {
    deltaX = mouseX - baseX;
    deltaY = mouseY - baseY;
    rotateAround = new PVector(deltaX, deltaY);

    baseX = mouseX;
    baseY = mouseY;
    rotApplied = false;
  }
}

void keyPressed() {
  switch (key) {
    case '1': noiseStrategy = new PerlinWaveNoise(); break;
    case '2': noiseStrategy = new MultiAxisNoise(); break;
    case '3': noiseStrategy = new DomainWarpNoise(); break;
    case '4': noiseStrategy = new MultiOctaveNoise(); break;
  }
}

void mouseWheel(MouseEvent event) {
  float e = event.getCount();
  sketchScale = constrain(sketchScale - int(e), MIN_ZOOM, MAX_ZOOM);
}
