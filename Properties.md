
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


### Fractal weighted strength

Default: 0.0

Type: Float


### Fractal PingPong strength

Default: 2.0

Type: Float



---

## Cellular

### Cellular distance function

Default: EuclideanSq (1)

Type: Combobox


### Cellular return type

Default: Distance (1)

Type: Combobox


### Cellular jitter

Default: 1.0

Type: Float



---

## Other

### Version

Default: \**version string*\*

Displays Noise object version string eg: 
`Noise v0.9.4 (Extension: v16, SDK: Modified DarkEdif v14 from commit 155caa97b244c4a67c40deee36fe36b871c2fcca)`
