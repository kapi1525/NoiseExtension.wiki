
This page with very long name describes all of Noise object Actions conditions and expressions (ACEs).

##### Table of contents

[Actions](#actions)  
[Conditions](#conditions)  
[Expressions](#expressions)  


## Actions


### Set seed

Sets current seed used by ["Get noise XD" expressions](#get-noise-xd).

Parameters:
- Integer: Seed

---


### Set noise type

Sets current noise type used by ["Get noise XD" expressions](#get-noise-xd).

Parameters: 
- Integer: Noise type id (use "Noise types" expressions to get ids)

---


### Set noise frequency

Sets current noise frequency used by ["Get noise XD" expressions](#get-noise-xd).

Parameters:
- Float: Noise frequency

---


### Set fractal type

Sets current fractal type used by ["Get noise XD" expressions](#get-noise-xd).

Parameters: 
- Integer: Fractal type id (use "Fractal types" expressions to get ids)

---


### Set fractal octaves

Sets number of octaves (noise layers) that shoud be combined into fractal.

Parameters:
- Integer: Number of octaves

---


### Set fractal lacunarity

Sets current fractal lacunarity used by ["Get noise XD" expressions](#get-noise-xd).

Parameters:
- Float: Lacunarity

---


### Set fractal gain

Sets current fractal gain used by ["Get noise XD" expressions](#get-noise-xd).

Parameters:
- Float: Gain

---


### Set fractal weighted strength

Sets current fractal weighted strength used by ["Get noise XD" expressions](#get-noise-xd).

Parameters:
- Float: Weighted strength

---


### Set fractal PingPong strength

Sets current fractal PingPong strength used by ["Get noise XD" expressions](#get-noise-xd).
No effect unless PingPong fractal type is used.

Parameters:
- Float: PingPong strength

---


### Set cellular distance function

Sets current cellular distance function used by ["Get noise XD" expressions](#get-noise-xd).

Parameters:
- Integer: Cellular distance function id (use "Cellular distance functions" expressions to get ids)

---


### Set cellular return type

Sets current cellular return type used by ["Get noise XD" expressions](#get-noise-xd).

Parameters:
- Integer: Cellular return type id (use "Cellular return types" expressions to get ids)

---


### Set cellular jitter

Sets current cellular jitter used by ["Get noise XD" expressions](#get-noise-xd).

Parameters:
- Float: Jitter

---



## Conditions


Currently there are none conditions.


## Expressions


### Get current seed

Returns current seed used by ["Get noise XD" expressions](#get-noise-xd).

Returns:
- Integer: Current seed

---


### Convert string to seed

Converts string to valid seed.
Note: Only converts characters, numbers are left as they are without modification.

Parameters:
- String: String to convert

Returns:
- Integer: Valid seed that can be used with "Set seed" action.

---


### Get noise XD

Returns noise value for specified coordinates in select dimensions (eg 1D, 2D and 3D)

Parameters:
- Float: X
- Float: Y
- Float: Z

Returns:
- Float: Noise value between -1 and 1

---


### Get looping noise 1D

Returns noise value that can be looped perfectly.
Look at looping animation example for more info.

Parameters:
- Float: X coordinate
- Float: X offset
- Float: X size

Returns:
- Float: Noise value for set x coordinate that will loop

---


### Noise types

These expressions return noise type ids for each noise type.
Look at [screenshots page](Screenshots#noise-types) to see how all of these affect generated noise.

- OpenSimplex2
- OpenSimplex2S
- Cellular
- Perlin
- ValueCubic
- Value

---


### Fractal types

These expressions return fractal type ids for each fractal type.
Look at [screenshots page](Screenshots#fractal-types) to see how all of these affect generated noise.

- None
- FBm
- Rigid
- PingPong

---


### Cellular distance functions

These expressions return cellular distance function ids for each cellular distance function.
Look at [screenshots page](Screenshots#cellular-distance-functions) to see how all of these affect generated noise.

- Euclidean
- EuclideanSq
- Manhattan
- Hybrid

---


### Cellular return types

These expressions return cellular return type ids for each cellular return type.
Look at [screenshots page](Screenshots#cellular-return-types) to see how all of these affect generated noise.

- CellValue
- Distance
- Distance2
- Distance2Add
- Distance2Sub
- Distance2Mul
- Distance2Div
