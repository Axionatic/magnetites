class Magnetite {
  PVector[] baseVerts;    // 3 vertices on unit sphere (from icosphere face)
  PVector centroid;       // face center on unit sphere (for noise sampling)
  float[] innerX, innerY, innerZ;  // precomputed baseVerts * SPHERE_RAD
  int index;
  float curHeight, maxHeight;

  Magnetite(PVector v0, PVector v1, PVector v2, int index) {
    this.index = index;
    baseVerts = new PVector[] { v0, v1, v2 };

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

    maxHeight = calcMaxHeight();
    curHeight = maxHeight;
  }

  void update() {
    maxHeight = calcMaxHeight();
    float heightDiff = maxHeight - curHeight;
    curHeight += (heightDiff * M_HEIGHT_STEP);
  }

  void display() {
    // Compute outer vertex positions (translate along face normal for uniform prism width)
    float cx = centroid.x * curHeight;
    float cy = centroid.y * curHeight;
    float cz = centroid.z * curHeight;
    float o0x = innerX[0] + cx;
    float o0y = innerY[0] + cy;
    float o0z = innerZ[0] + cz;
    float o1x = innerX[1] + cx;
    float o1y = innerY[1] + cy;
    float o1z = innerZ[1] + cz;
    float o2x = innerX[2] + cx;
    float o2y = innerY[2] + cy;
    float o2z = innerZ[2] + cz;

    fill(calcColour());
    beginShape(TRIANGLES);

    // Inner cap (reversed winding for inward-facing normal)
    vertex(innerX[0], innerY[0], innerZ[0]);
    vertex(innerX[2], innerY[2], innerZ[2]);
    vertex(innerX[1], innerY[1], innerZ[1]);

    // Outer cap
    vertex(o0x, o0y, o0z);
    vertex(o1x, o1y, o1z);
    vertex(o2x, o2y, o2z);

    // Side quad 0-1
    vertex(innerX[0], innerY[0], innerZ[0]);
    vertex(innerX[1], innerY[1], innerZ[1]);
    vertex(o1x, o1y, o1z);

    vertex(innerX[0], innerY[0], innerZ[0]);
    vertex(o1x, o1y, o1z);
    vertex(o0x, o0y, o0z);

    // Side quad 1-2
    vertex(innerX[1], innerY[1], innerZ[1]);
    vertex(innerX[2], innerY[2], innerZ[2]);
    vertex(o2x, o2y, o2z);

    vertex(innerX[1], innerY[1], innerZ[1]);
    vertex(o2x, o2y, o2z);
    vertex(o1x, o1y, o1z);

    // Side quad 2-0
    vertex(innerX[2], innerY[2], innerZ[2]);
    vertex(innerX[0], innerY[0], innerZ[0]);
    vertex(o0x, o0y, o0z);

    vertex(innerX[2], innerY[2], innerZ[2]);
    vertex(o0x, o0y, o0z);
    vertex(o2x, o2y, o2z);

    endShape();
  }

  float calcMaxHeight() {
    return noiseStrategy.calcHeight(centroid, frameCount);
  }

  color calcColour() {
    float lowC = MAX_HEIGHT * LOW_COL_PERC;
    float highC = MAX_HEIGHT * HIGH_COL_PERC;
    color c;

    if (curHeight <= lowC) {
      c = MAG_COLS[0];
    }
    else if (curHeight >= highC) {
      c = MAG_COLS[MAG_COLS.length-1];
    }
    else {
      float cStep = (highC-lowC) / float(MAG_COLS.length-1);
      int colFrom = int((curHeight-lowC) / cStep);
      int colTo = colFrom + 1;
      float lerpC = map(curHeight-lowC, colFrom*cStep, colTo*cStep, 0, 1);
      c = lerpColor(MAG_COLS[colFrom], MAG_COLS[colTo], lerpC);
    }
    return c;
  }
}
