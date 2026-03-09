interface NoiseStrategy {
  float calcHeight(PVector centroid, int frameCount);
  String label();
}

// Mode 1: Perlin Wave. Visible symmetry.
class PerlinWaveNoise implements NoiseStrategy {
  String label() { return "1: Perlin Wave. Visible symmetry."; }
  float calcHeight(PVector centroid, int frameCount) {
    return noise(
      centroid.x * M_NOISE_XZ_STEP + frameCount * M_NOISE_SPEED,
      centroid.y * M_NOISE_XZ_STEP,
      centroid.z * M_NOISE_XZ_STEP
    ) * MAX_HEIGHT;
  }
}

// Mode 2: Multi-Axis. Smooth transitions, but turbulent effect. 
class MultiAxisNoise implements NoiseStrategy {
  String label() { return "2: Multi-Axis. Smooth transitions, but turbulent effect."; }
  float calcHeight(PVector centroid, int frameCount) {
    return noise(
      centroid.x * M_NOISE_XZ_STEP + frameCount * MA_SPEED_X,
      centroid.y * M_NOISE_XZ_STEP + frameCount * MA_SPEED_Y,
      centroid.z * M_NOISE_XZ_STEP + frameCount * MA_SPEED_Z
    ) * MAX_HEIGHT;
  }
}

// Mode 3: Domain Warping. Transitions are more jagged.
class DomainWarpNoise implements NoiseStrategy {
  String label() { return "3: Domain Warping. Transitions are more jagged."; }
  float calcHeight(PVector centroid, int frameCount) {
    float t = frameCount * DW_SPEED;
    float wx = noise(centroid.x * DW_SCALE + t, centroid.y * DW_SCALE, centroid.z * DW_SCALE) * DW_AMOUNT;
    float wy = noise(centroid.y * DW_SCALE + t, centroid.z * DW_SCALE, centroid.x * DW_SCALE) * DW_AMOUNT;
    float wz = noise(centroid.z * DW_SCALE + t, centroid.x * DW_SCALE, centroid.y * DW_SCALE) * DW_AMOUNT;
    return noise(
      centroid.x * M_NOISE_XZ_STEP + wx,
      centroid.y * M_NOISE_XZ_STEP + wy,
      centroid.z * M_NOISE_XZ_STEP + wz
    ) * MAX_HEIGHT;
  }
}

// Mode 4: Multi-Octave Layering. Hints of symmetry, but not quite. Harder on the CPU.
class MultiOctaveNoise implements NoiseStrategy {
  String label() { return "4: Multi-Octave. Hints of symmetry, but not quite."; }
  float calcHeight(PVector centroid, int frameCount) {
    float total = 0;
    float amp = 1.0;
    float freq = M_NOISE_XZ_STEP;
    for (int i = 0; i < MO_OCTAVES; i++) {
      float t = frameCount * MO_BASE_SPEED * (i + 1);
      float nx = centroid.x * freq + (i == 0 ? t : 0);
      float ny = centroid.y * freq + (i == 1 ? t : 0);
      float nz = centroid.z * freq + (i == 2 ? t : 0);
      total += noise(nx, ny, nz) * amp;
      freq *= MO_LACUNARITY;
      amp *= MO_PERSISTENCE;
    }
    float maxAmp = 0;
    float a = 1.0;
    for (int i = 0; i < MO_OCTAVES; i++) { maxAmp += a; a *= MO_PERSISTENCE; }
    return (total / maxAmp) * MAX_HEIGHT;
  }
}
