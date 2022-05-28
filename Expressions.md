
## Get current seed

Default: 1337


Returns current seed.

## Convert string to seed

Converts letters in a text to some semi-random numbers, leaves numbers the same.

Examples:

- 123 -> 123
- 123a1 -> 123641


## Get Noise 3D

Returns noise value in range from -1.0 - 1.0 for specified 3D coordinates.

## Get Noise 2D

Returns noise value in range from -1.0 - 1.0 for specified 2D coordinates.

## Get Noise 1D

Returns noise value in range from -1.0 - 1.0 for specified 1D coordinates.

## Get looping Noise 1D



## Noise types

### OpenSimplex2

### OpenSimplex2S

### Cellular

### Perlin

### ValueCubic

### Value



## Fractal types

### None

### FBm

### Rigid

### PingPong



## Cellular distance functions

### Euclidean

### EuclideanSq

### Manhattan

### Hybrid



## Cellular return types

### CellValue

### Distance

### Distance2

### Distance2Add

### Distance2Sub

### Distance2Mul

### Distance2Div


## Current Noise type

Returns current noise type. Look here: [Noise types](Expressions.md/#noise-types).

## Current fractal type

Returns current noise type. Look here: [Fractal types](Expressions.md/#fractal-types).

## Current cellular distance function

Returns current noise type. Look here: [Cellular distance functions](Expressions.md/#cellular-distance-functions).

## Current cellular return type

Returns current noise type. Look here: [Cellular return types](Expressions.md/#cellular-return-types).
