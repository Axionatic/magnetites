class Camera {
  private Quaternion rotation;
  private PVector eulers;
  private PVector rotateAround;
  private boolean rotApplied;
  private int zoomLevel;
  private float dragStartX, dragStartY;

  Camera() {
    rotation = new Quaternion();
    rotateAround = new PVector(0, 0);
    eulers = new PVector(0, 0, 0);
    rotApplied = true;
    zoomLevel = INITIAL_ZOOM;
  }

  void handleMousePressed(float mouseX, float mouseY) {
    dragStartX = mouseX;
    dragStartY = mouseY;
  }

  void handleMouseDragged(float mouseX, float mouseY) {
    if (dragStartX != mouseX || dragStartY != mouseY) {
      rotateAround = new PVector(mouseX - dragStartX, mouseY - dragStartY);
      dragStartX = mouseX;
      dragStartY = mouseY;
      rotApplied = false;
    }
  }

  void zoom(int amount) {
    zoomLevel = constrain(zoomLevel - amount, MIN_ZOOM, MAX_ZOOM);
  }

  void applyTransform() {
    if (!rotApplied) {
      float a = rotateAround.mag() * MOUSE_SENSITIVITY;
      rotateAround.rotate(HALF_PI);
      Quaternion rotNext = new Quaternion(a, rotateAround);
      rotation = rotation.mult(rotNext);
      eulers = rotation.eulers();
      rotApplied = true;
    }

    translate(width / 2, height / 2, 0);
    rotateZ(eulers.z);
    rotateY(eulers.y);
    rotateX(eulers.x);
    scale(zoomLevel * ZOOM_STEP);
  }
}
