
## General

### Seed

Default: 1337

Type: String (Integer)

Seed used to generate noise values.
Automaticaly converted to a number using ["Convert string to seed" expression](Expressions//#convert-string-to-seed).


### Noise type

Default: [OpenSimplex2](<Noise types//#opensimplex2>) (0)

Type: Combobox

Algorithm used to generate noise values.
Look [here](<Noise types//>) for more info about avaiable options.


### Noise frequency

Default: 0.01

Type: Float

Noise frequency constols how much "zoomed in" or "zoomed out" are noise values.



---

## Fractals

### Fractal type

Default: None (0)

Type: Combobox

Method for combining octaves (noise layers) into a fractal.
Look [here](<Fractal types//>) for more info about avaiable options.


### Fractal octaves

Default: 3

Type: Integer

Number of octaves (noise layers) used to create a fractal.


### Fractal lacunarity

Default: 2.0

Type: Float

[Frequency](#noise-frequency) multiplier for octaves (noise layers).


### Fractal gain

Default: 0.5

Type: Float

Relative strength of noise from each octave compare to the last.


### Fractal weighted strength

Default: 0.0

Type: Float

Weight for octaves, higher values decreases impact of higher octaves.

Note: Kepp input between 0.0 and 1.0, or noise values may be outside -1.0 and 1.0 range.


### Fractal PingPong strength

Default: 2.0

Type: Float

PingPong fractal type strength.



---

## Cellular

### Cellular distance function

Default: [EuclideanSq](<Cellular distance functions//#euclideansq>) (1)

Type: Combobox

Function used to create a cell for a given point.

Note: Only works with noise type [cellular](<Noise types//#cellular>), no effect otherwise.


### Cellular return type

Default: [Distance](<Cellular return types//#distance>) (1)

Type: Combobox

Controls what cellular function returns.

Note: Only works with noise type [cellular](<Noise types//#cellular>), no effect otherwise.


### Cellular jitter

Default: 1.0

Type: Float

Max distance cell point can move from grid position.



---

## Other

### Version

Default: \**version string*\*

Displays Noise object version string eg: 
`Noise v0.9.4 (Extension: v16, SDK: Modified DarkEdif v14 from commit 155caa97b244c4a67c40deee36fe36b871c2fcca)`
