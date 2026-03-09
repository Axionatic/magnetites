// Tunable sketch parameters
final float MOUSE_SENSITIVITY = 0.01; // affects click and drag to rotate
final int SPEC = 128; // specular value of magnetites
final int INIT_ZOOM = 16; // initial zoom (remember this will be multiplied by ZOOM_STEP!)
final float ZOOM_STEP = 0.0625; // how much we zoom in/out by on mouse wheel
final int MIN_ZOOM = 1; // minimum zoom level
final int MAX_ZOOM = 160; // maximum zoom level
final int BACKGROUND = 0; // background colour

// sphere settings
final float SPHERE_RAD = 200; // radius of the sphere
final int SPHERE_DETAIL = 3; // icosphere subdivision level (3 → 1280 faces)

// magnetite settings
final int MAX_HEIGHT = 350; // height of magnetite if perlin noise returns 1
final float M_NOISE_SPEED = 0.005; // speed at which we move through perlin noise per frame
final float M_NOISE_XZ_STEP = 1.0; // speed at which we move through perlin noise drawing neighbouring magnetites
final float M_HEIGHT_STEP = 0.03; // multiply difference between current & max pos by this, then add to current pos
final color[] MAG_COLS = {#FF00FF,#0000FF,#00FFFF,#00FF00,#FFFF00,#FF0000}; // colours for short-->tall magnetites
// nosie() tends to stay around 0.5, so we need to set low/high points for our colour fading or we never get to see the full gamut of colours
final float LOW_COL_PERC = 0.25; // when noise() returns this or below, set colour to first in MAG_COLS
final float HIGH_COL_PERC = 0.75; // when noise() returns this or above, set colour to last in MAG_COLS

// Multi-axis noise speeds (mode 2)
final float MA_SPEED_X = 0.005;
final float MA_SPEED_Y = 0.003;
final float MA_SPEED_Z = 0.007;

// Domain warp settings (mode 3)
final float DW_SPEED = 0.004;
final float DW_SCALE = 0.8;
final float DW_AMOUNT = 2.0;

// Multi-octave settings (mode 4)
final int MO_OCTAVES = 3;
final float MO_LACUNARITY = 2.0;
final float MO_PERSISTENCE = 0.5;
final float MO_BASE_SPEED = 0.004;
