class Magnetite {
  private final PVector centroid;       // face center on unit sphere (for noise sampling)
  private final float[] innerX, innerY, innerZ;  // precomputed baseVerts * SPHERE_RAD
  private NoiseStrategy noiseStrategy;
  private float curHeight, maxHeight;

  private final int[][] EDGES = {{0, 1}, {1, 2}, {2, 0}};

  Magnetite(PVector v0, PVector v1, PVector v2, NoiseStrategy noiseStrategy, int frameCount) {
    this.noiseStrategy = noiseStrategy;
    PVector[] baseVerts = new PVector[] { v0, v1, v2 };

    // Compute centroid (average of 3 verts, re-normalized to unit sphere)
    centroid = PVector.add(PVector.add(v0, v1), v2);
    centroid.div(3.0);
    centroid.normalize();

    // Precompute inner vertex positions (on sphere surface)
    innerX = new float[3];
    innerY = new float[3];
    innerZ = new float[3];
    for (int i = 0; i < 3; i++) {
      innerX[i] = baseVerts[i].x * SPHERE_RAD;
      innerY[i] = baseVerts[i].y * SPHERE_RAD;
      innerZ[i] = baseVerts[i].z * SPHERE_RAD;
    }

    maxHeight = calculateMaxHeight(frameCount);
    curHeight = maxHeight;
  }

  void setNoiseStrategy(NoiseStrategy noiseStrategy) {
    this.noiseStrategy = noiseStrategy;
  }

  void update(int frameCount) {
    maxHeight = calculateMaxHeight(frameCount);
    float heightDiff = maxHeight - curHeight;
    curHeight += (heightDiff * HEIGHT_LERP_FACTOR);
  }

  void display() {
    // Compute outer vertex positions (translate along face normal for uniform prism width)
    float cx = centroid.x * curHeight;
    float cy = centroid.y * curHeight;
    float cz = centroid.z * curHeight;
    float[] outerX = new float[3];
    float[] outerY = new float[3];
    float[] outerZ = new float[3];
    for (int i = 0; i < 3; i++) {
      outerX[i] = innerX[i] + cx;
      outerY[i] = innerY[i] + cy;
      outerZ[i] = innerZ[i] + cz;
    }

    fill(calculateColour());
    beginShape(TRIANGLES);

    // Inner cap (reversed winding for inward-facing normal)
    vertex(innerX[0], innerY[0], innerZ[0]);
    vertex(innerX[2], innerY[2], innerZ[2]);
    vertex(innerX[1], innerY[1], innerZ[1]);

    // Outer cap
    vertex(outerX[0], outerY[0], outerZ[0]);
    vertex(outerX[1], outerY[1], outerZ[1]);
    vertex(outerX[2], outerY[2], outerZ[2]);

    // Side quads
    for (int[] e : EDGES) {
      drawSideQuad(e[0], e[1], outerX, outerY, outerZ);
    }

    endShape();
  }

  private void drawSideQuad(int a, int b, float[] outerX, float[] outerY, float[] outerZ) {
    vertex(innerX[a], innerY[a], innerZ[a]);
    vertex(innerX[b], innerY[b], innerZ[b]);
    vertex(outerX[b], outerY[b], outerZ[b]);

    vertex(innerX[a], innerY[a], innerZ[a]);
    vertex(outerX[b], outerY[b], outerZ[b]);
    vertex(outerX[a], outerY[a], outerZ[a]);
  }

  private float calculateMaxHeight(int frameCount) {
    return this.noiseStrategy.calculateHeight(centroid, frameCount);
  }

  private color calculateColour() {
    float lowThreshold = MAX_HEIGHT * LOW_COLOR_THRESHOLD;
    float highThreshold = MAX_HEIGHT * HIGH_COLOR_THRESHOLD;

    if (curHeight <= lowThreshold) {
      return MAGNETITE_COLORS[0];
    }
    if (curHeight >= highThreshold) {
      return MAGNETITE_COLORS[MAGNETITE_COLORS.length - 1];
    }

    float colorSegmentSize = (highThreshold - lowThreshold) / float(MAGNETITE_COLORS.length - 1);
    int fromIndex = int((curHeight - lowThreshold) / colorSegmentSize);
    int toIndex = fromIndex + 1;
    float lerpAmount = map(curHeight - lowThreshold, fromIndex * colorSegmentSize, toIndex * colorSegmentSize, 0, 1);
    return lerpColor(MAGNETITE_COLORS[fromIndex], MAGNETITE_COLORS[toIndex], lerpAmount);
  }
}
