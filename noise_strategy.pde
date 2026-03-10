interface NoiseStrategy {
  float calculateHeight(PVector centroid, int frameCount);
  String label();
}

// Mode 1: Perlin Wave. Visible symmetry.
class PerlinWaveNoise implements NoiseStrategy {
  @Override String label() { return "1: Perlin Wave. Visible symmetry."; }
  @Override float calculateHeight(PVector centroid, int frameCount) {
    return noise(
      centroid.x * NOISE_SPATIAL_STEP + frameCount * NOISE_SPEED,
      centroid.y * NOISE_SPATIAL_STEP,
      centroid.z * NOISE_SPATIAL_STEP
    ) * MAX_HEIGHT;
  }
}

// Mode 2: Multi-Axis. Smooth transitions, but turbulent effect.
class MultiAxisNoise implements NoiseStrategy {
  @Override String label() { return "2: Multi-Axis. Smooth transitions, but turbulent effect."; }
  @Override float calculateHeight(PVector centroid, int frameCount) {
    return noise(
      centroid.x * NOISE_SPATIAL_STEP + frameCount * MULTI_AXIS_SPEED_X,
      centroid.y * NOISE_SPATIAL_STEP + frameCount * MULTI_AXIS_SPEED_Y,
      centroid.z * NOISE_SPATIAL_STEP + frameCount * MULTI_AXIS_SPEED_Z
    ) * MAX_HEIGHT;
  }
}

// Mode 3: Domain Warping. Transitions are more jagged.
class DomainWarpNoise implements NoiseStrategy {
  @Override String label() { return "3: Domain Warping. Transitions are more jagged."; }
  @Override float calculateHeight(PVector centroid, int frameCount) {
    float t = frameCount * DOMAIN_WARP_SPEED;
    float wx = noise(centroid.x * DOMAIN_WARP_SCALE + t, centroid.y * DOMAIN_WARP_SCALE, centroid.z * DOMAIN_WARP_SCALE) * DOMAIN_WARP_AMOUNT;
    float wy = noise(centroid.y * DOMAIN_WARP_SCALE + t, centroid.z * DOMAIN_WARP_SCALE, centroid.x * DOMAIN_WARP_SCALE) * DOMAIN_WARP_AMOUNT;
    float wz = noise(centroid.z * DOMAIN_WARP_SCALE + t, centroid.x * DOMAIN_WARP_SCALE, centroid.y * DOMAIN_WARP_SCALE) * DOMAIN_WARP_AMOUNT;
    return noise(
      centroid.x * NOISE_SPATIAL_STEP + wx,
      centroid.y * NOISE_SPATIAL_STEP + wy,
      centroid.z * NOISE_SPATIAL_STEP + wz
    ) * MAX_HEIGHT;
  }
}

// Mode 4: Multi-Octave Layering. Hints of symmetry, but not quite. Harder on the CPU.
class MultiOctaveNoise implements NoiseStrategy {
  private final float maxAmplitude;

  MultiOctaveNoise() {
    float total = 0;
    float amplitude = 1.0;
    for (int i = 0; i < MULTI_OCTAVE_COUNT; i++) {
      total += amplitude;
      amplitude *= MULTI_OCTAVE_PERSISTENCE;
    }
    maxAmplitude = total;
  }

  @Override String label() { return "4: Multi-Octave. Hints of symmetry, but not quite."; }
  @Override float calculateHeight(PVector centroid, int frameCount) {
    float total = 0;
    float amp = 1.0;
    float freq = NOISE_SPATIAL_STEP;
    for (int i = 0; i < MULTI_OCTAVE_COUNT; i++) {
      float t = frameCount * MULTI_OCTAVE_BASE_SPEED * (i + 1);
      float nx = centroid.x * freq + (i == 0 ? t : 0);
      float ny = centroid.y * freq + (i == 1 ? t : 0);
      float nz = centroid.z * freq + (i == 2 ? t : 0);
      total += noise(nx, ny, nz) * amp;
      freq *= MULTI_OCTAVE_LACUNARITY;
      amp *= MULTI_OCTAVE_PERSISTENCE;
    }
    return (total / maxAmplitude) * MAX_HEIGHT;
  }
}
