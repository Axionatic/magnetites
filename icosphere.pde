class Icosphere {
  private PVector[][] faces;  // faces[i] = {v0, v1, v2} on unit sphere

  /** @return a copy of the face array — caller may modify freely */
  PVector[][] getFaces() { return faces.clone(); }

  Icosphere(int subdivisions) {
    // Golden ratio
    float t = (1.0 + sqrt(5.0)) / 2.0;

    // 12 icosahedron vertices
    PVector[] verts = new PVector[] {
      new PVector(-1,  t,  0).normalize(),
      new PVector( 1,  t,  0).normalize(),
      new PVector(-1, -t,  0).normalize(),
      new PVector( 1, -t,  0).normalize(),
      new PVector( 0, -1,  t).normalize(),
      new PVector( 0,  1,  t).normalize(),
      new PVector( 0, -1, -t).normalize(),
      new PVector( 0,  1, -t).normalize(),
      new PVector( t,  0, -1).normalize(),
      new PVector( t,  0,  1).normalize(),
      new PVector(-t,  0, -1).normalize(),
      new PVector(-t,  0,  1).normalize()
    };

    // 20 initial faces
    int[][] idx = {
      {0,11,5},  {0,5,1},   {0,1,7},   {0,7,10},  {0,10,11},
      {1,5,9},   {5,11,4},  {11,10,2},  {10,7,6},  {7,1,8},
      {3,9,4},   {3,4,2},   {3,2,6},    {3,6,8},   {3,8,9},
      {4,9,5},   {2,4,11},  {6,2,10},   {8,6,7},   {9,8,1}
    };

    // Build initial face array
    faces = new PVector[20][3];
    for (int i = 0; i < 20; i++) {
      faces[i] = new PVector[] {
        verts[idx[i][0]].copy(),
        verts[idx[i][1]].copy(),
        verts[idx[i][2]].copy()
      };
    }

    // Subdivide
    for (int s = 0; s < subdivisions; s++) {
      PVector[][] newFaces = new PVector[faces.length * 4][3];
      int fi = 0;
      for (int i = 0; i < faces.length; i++) {
        PVector v0 = faces[i][0];
        PVector v1 = faces[i][1];
        PVector v2 = faces[i][2];

        // Edge midpoints, projected onto unit sphere
        PVector m01 = PVector.add(v0, v1).normalize();
        PVector m12 = PVector.add(v1, v2).normalize();
        PVector m20 = PVector.add(v2, v0).normalize();

        // 4 sub-faces
        newFaces[fi++] = new PVector[] { v0.copy(),  m01.copy(), m20.copy() };
        newFaces[fi++] = new PVector[] { m01.copy(), v1.copy(),  m12.copy() };
        newFaces[fi++] = new PVector[] { m20.copy(), m12.copy(), v2.copy()  };
        newFaces[fi++] = new PVector[] { m01.copy(), m12.copy(), m20.copy() };
      }
      faces = newFaces;
    }
  }
}
