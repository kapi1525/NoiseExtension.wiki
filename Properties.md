This page describes every Noise object property in more detail.

- [Noise](#noise)
- [Fractals](#fractals)
- [Cellular](#cellular)
- [Domain warp](#domain-warp)
- [Domain warp fractals](#domain-warp-fractals)
- [Other](#other)


## Noise


### Noise type

Type: Combobox

Default: OpenSimplex2

Noise algorythm used to generate noise values.

---

### Noise value upper range

Type: Float

Default: 1.0

Upper range for noise values, that are returned from ["Get noise 3D/2D/1D"](actions-conditions-and-expressions#get-noise-3d2d1d) expressions.

---

### Noise value lower range

Type: Float

Default: -1.0

Lower range for noise values, that are returned from ["Get noise 3D/2D/1D"](actions-conditions-and-expressions#get-noise-3d2d1d) expressions.

---

### Noise seed

Type: String (Integer)

Default: 1337

Random generator seed used to generate noise. At runtime if text was imputed it will be converted to a number using ["Convert string to seed"](actions-conditions-and-expressions#convert-string-to-seed) expression.

---

### Noise frequency

Type: Float

Default: 0.01

Noise frequency controls how much noise is "zoomed out". Smaller values make noise more detailed by inserting more values in between.

---

### Rotation type 3D

Type: Combobox

Default: None

Might improve noise quality when sampling 3D noise as 2D planes.


## Fractals


### Fractal type

Type: Combobox

Default: None

Contols how diffrent noise layers (octaves) are combined into one, when "None" is selected theres only one octave.

---

### Fractal octaves

Type: Integer

Default: 3

Number of noise layers (ocataves) used to create a fractal.

---

### Fractal lacunarity

Type: Float

Default: 2.0

Frequency multiplier between noise layers (octaves).

---

### Fractal gain

Type: Float

Default: 0.5

The relative strength of noise from each layer when compared to the last.

---

### Fractal weighted strength

Type: Float

Default: 0.0

Weight for octaves, higher values decrease impact of higher octaves. Keep between 0.0 and 1.0 otherwise Noise output may be outside specified range.

---

### Fractal PingPong strength

Type: Float

Default: 2.0

PingPong fractal type strength.


## Cellular


### Cellular distance function

Type: Combobox

Default: EuclideanSq

Function used to create a cell for a given point. Only noise type "Cellular".

---

### Cellular return type

Type: Combobox

Default: Distance

What value should cellular function return. Only noise type "Cellular".

---

### Cellular jitter

Type: Float

Default: 1.0

Maximum distance cell point can move from grid position. When set to 0 cells will create perfect grid. Only noise type "Cellular".


## Domain warp


### Domain warp type

Type: Combobox

Default: Disabled

Algorythm for generating noise thats used to warp returned noise values, creating more random results. Note: Enabling this will generate noise 2 times, meaning it could have some impact on performance but it does'nt matter much as Fusion's event system is almost always the bottleneck.

---

### Domain warp amplitude

Type: Float

Default: 1.0

Maximum warp distance.

---

### Domain warp seed

Type: String (Integer)

Default: 1337

Random generator seed used to generate noise for domain warp. At runtime if text was imputed it will be converted to a number using TODOLINK expression.

---

### Domain warp frequency

Type: Float

Default: 0.01

Noise frequency controls how much noise is "zoomed out". Smaller values make noise more detailed by inserting more values in between.

---

### Domain warp rotation type 3D

Type: Combobox

Default: None

Might improve noise quality when sampling 3D noise as 2D planes.


## Domain warp fractals


### DW fractal type

Type: Combobox

Default: None

Contols how diffrent noise layers (octaves) are combined into one, when "None" is selected theres only one octave. For domain warp there are two unique fractal types.

---

### DW fractal octaves

Type: Integer

Default: 3

Number of noise layers (ocataves) used to create a fractal.

---

### DW fractal lacunarity

Type: Float

Default: 2.0

Frequency multiplier between noise layers (octaves).

---

### DW fractal gain

Type: Float

Default: 0.5

The relative strength of noise from each layer when compared to the last.


## Other


### Version

Type: String

Default: -

String containing version number, internal version id, DarkEdif sdk version number (and its commit hash if its not a final version)