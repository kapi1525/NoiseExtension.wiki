
## General

### Seed

Default: "1337"


Type: String


String that is converted to a number using [String to seed](Expressions.md#convert-string-to-seed) expression.

### Noise type

Default: OpenSimplex2


Noise algorythm used to generate noise values. See [Noise types](Expressions.md#noise-types) for possible options.

### Noise frequency

Default: 0.01


Type: Float


Noise frequency controls how much noise is\"zoomed in\".


## Fractals

### Fractal type

Default: None


Method for combining octaves into a fractal. See [Fractal types](Expressions.md#fractal-types) for possible options.

### Fractal octaves

Default: 3


Type: Int


Number of noise layers (octaves) used to create a fractal.

### Fractal lacunarity

Default: 2.0


Type: Float


Frequency multiplayer for octaves.

### Fractal weighted strength

Default: 0.0


Type: Int


Weight for octaves, higher values decrease impact of higher octaves. Keep input between 0.0 and 1.0 otherwise Noise output may be outside -1.0 and 1.0 range.

### Fractal PingPong strength

Default: 2.0


Type: Float


[PingPong](Expressions.md#pingpong) fractal type strength.


## Cellular

### Cellular distance function

Default: EuclideanSq


Function used to create a cell for a given point. Only noise type cellular. See [Cellular distance functions](Expressions.md#cellular-distance-functions) for possible options.

### Cellular return type

Default: Distance


Controls what cellular function returns. See [Cellular return types](Expressions.md#cellular-return-types) for possible options.

### Cellular jitter

Default: 1.0


Type: Float


Maximum distance cell point can move from grid position.