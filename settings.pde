// Tunable sketch parameters
final float MOUSE_SENSITIVITY = 0.01; // affects click and drag to rotate
final int SPECULAR = 128; // specular value of magnetites
final int INITIAL_ZOOM = 16; // initial zoom (remember this will be multiplied by ZOOM_STEP!)
final float ZOOM_STEP = 0.0625; // how much we zoom in/out by on mouse wheel
final int MIN_ZOOM = 1; // minimum zoom level
final int MAX_ZOOM = 160; // maximum zoom level
final int BACKGROUND = 0; // background colour

// sphere settings
final float SPHERE_RAD = 200; // radius of the sphere
final int SPHERE_DETAIL = 3; // icosphere subdivision level (3 → 1280 faces)

// magnetite settings
final int MAX_HEIGHT = 350; // height of magnetite if perlin noise returns 1
final float NOISE_SPEED = 0.005; // speed at which we move through perlin noise per frame
final float NOISE_SPATIAL_STEP = 1.0; // speed at which we move through perlin noise drawing neighbouring magnetites
final float HEIGHT_LERP_FACTOR = 0.03; // multiply difference between current & max pos by this, then add to current pos
final color[] MAGNETITE_COLORS = {#FF00FF,#0000FF,#00FFFF,#00FF00,#FFFF00,#FF0000}; // colours for short-->tall magnetites
// noise() tends to stay around 0.5, so we need to set low/high points for our colour fading or we never get to see the full gamut of colours
final float LOW_COLOR_THRESHOLD = 0.25; // when noise() returns this or below, set colour to first in MAGNETITE_COLORS
final float HIGH_COLOR_THRESHOLD = 0.75; // when noise() returns this or above, set colour to last in MAGNETITE_COLORS

// Multi-axis noise speeds (mode 2)
final float MULTI_AXIS_SPEED_X = 0.005;
final float MULTI_AXIS_SPEED_Y = 0.003;
final float MULTI_AXIS_SPEED_Z = 0.007;

// Domain warp settings (mode 3)
final float DOMAIN_WARP_SPEED = 0.004;
final float DOMAIN_WARP_SCALE = 0.8;
final float DOMAIN_WARP_AMOUNT = 2.0;

// Multi-octave settings (mode 4)
final int MULTI_OCTAVE_COUNT = 3;
final float MULTI_OCTAVE_LACUNARITY = 2.0;
final float MULTI_OCTAVE_PERSISTENCE = 0.5;
final float MULTI_OCTAVE_BASE_SPEED = 0.004;
