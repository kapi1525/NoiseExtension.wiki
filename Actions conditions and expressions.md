This page describes all Noise object Actions conditions and expressions (ACEs).

- [Actions](#actions)
- [Conditions](#conditions)
- [Expressions](#expressions)


## Actions


Most actions are used to update noise settings at runtime with events, those settings are not described here. Look at the [properties page](properties) for more detailed info about what each setting does.


### Set noise type

Parameters:

- Integer: Noise type - Look: [Noise types expressions](#noise-types)

Sets current noise type that should be used.

---

### Set noise upper range

Parameters:

- Float: Upper range

---

### Set noise lower range

Parameters:

- Float: Lower range

---

### Set noise seed

Parameters:

- Integer: Noise seed

---

### Set noise frequency

Parameters:

- Float: Noise frequency

---

### Set rotation type 3D

Parameters:

- Integer: Noise rotation type 3D - Look: [Rotation types 3D expressions](#rotation-types-3d)

---

### Set fractal type

Parameters:

- Integer: Fractal type - Look: [Fractal types expressions](#fractal-types)

---

### Set fractal octaves

Parameters:

- Integer: Fractal octaves

---

### Set fractal lacunarity

Parameters:

- Float: Fractal lacunarity

---

### Set fractal gain

Parameters:

- Float: Fractal gain

---

### Set fractal weighted strength

Parameters:

- Float: Fractal weighted strength

---

### Set fractal PingPong strength

Parameters:

- Float: Fractal PingPong strength

---

### Set cellular distance function

Parameters:

- Integer: Cellular distance function - Look: [Cellular distance functions expressions](#cellular-distance-functions)

---

### Set cellular return type

Parameters:

- Integer: Cellular return type - Look: [Cellular return types expressions](#cellular-return-types)

---

### Set cellular jitter

Parameters:

- Float: Cellular jitter

---

### Domain warp > Enable

---

### Domain warp > Disable

---

### Domain warp > Set type

Parameters:

- Integer: Domain warp type - Look: [Domain warp types expressions](#domain-warp-types)

---

### Domain warp > Set amplitude

Parameters:

- Float: Domain warp amplitude

---

### Domain warp > Set seed

Parameters:

- Float: Domain warp seed

---

### Domain warp > Set frequency

Parameters:

- Float: Domain warp frequency

---

### Domain warp > Set rotation type 3D

Parameters:

- Float: Domain warp rotation type 3D - Look: [Rotation types 3D expressions](#rotation-types-3d)

---

### Domain warp > Set fractal type

Parameters:

- Float: Domain warp fractal type - Look: [Fractal types expressions](#fractal-types)

---

### Domain warp > Set fractal octaves

Parameters:

- Float: Domain warp fractal octaves

---

### Domain warp > Set fractal lacunarity

Parameters:

- Float: Domain

---

### Domain warp > Set fractal gain

Parameters:

- Float: Domain warp fractal gain

---

### Fill surface object image with noise

Parameters:

- Object: Surface object
- Float: X offset (for generated noise)
- Float: Y offset (for generated noise)
- Float: Z offset (for generated noise)
- Integer: Fill flags - Look: [Fill surface object image flags expressions](#fill-surface-object-image-flags)

Fill surface objects selected image with noise, configure how noise should be generated and filled with "Fill flags".
Noise is generated using ["Get noise 3D/2D"](#get-noise-3d2d1d) expressions code. By default "Get noise 3D" variant is used, use "Only 2D" flag to use "Get noise 2D" instead.
If your image after filling is blank make sure to check if you have updated the [lower and upper range to 0...255](properties#noise-value-upper-range), check alpha channel and surface object transparency settings as well.


## Conditions


Currently there are no conditions.


## Expressions

### Get noise 3D/2D/1D

Parameters:

- Float: X
- Float: Y
- Float: Z

Returns: Float

Returns noise value in specified range (by default -1 and 1) for given coordinates.

---

### Get looping noise 1D

Parameters:

- Float: X
- Float: X offset
- Float: X size

Returns: Float

Returns noise values that will loop perfectly. X offset is the begining value, X size is the amount of values. Noise value returned for X = (X offset) and X = (X offset + X size) will be the same.

---

### Convert string to seed

Parameters:

- Text: Text

Return: integer

Returns a seed created from the text parameter, any numbers inside the text will be untouched.
NOTE: Currently this is implemented in a stupid way that makes it potentialy behave diffrently on other platforms and completly incompatible with HTML/UWP. To fix this the algorithim will be changed in the future to make it consistent, but it will change the output.

---

### Noise types

These expressions return noise type IDs, that ID can be used in ["Set noise type"](#set-noise-type) action. For more info look here TODOLINK.

- OpenSimplex2
- OpenSimplex2S
- Cellular
- Perlin
- ValueCubic
- Value

---

### Rotation types 3D

These expressions return rotation type 3D IDs, that ID can be used in ["Set rotation type 3D"](#set-rotation-type-3d) action. For more info look here TODOLINK.

- None
- Improve XY Planes
- Improve XZ Planes

---

### Fractal types

These expressions return fractal type IDs, that ID can be used in ["Set fractal type"](#set-fractal-type) and ["Domain warp > set fractal type"](#domain-warp--set-fractal-type) actions. For more info look here TODOLINK.

Standard fractal types:

- None
- FBm
- Ridged
- PingPong

Domain warp fractal types:

- Domain warp progressive
- Domain warp independent

---

### Cellular distance functions

These expressions return cellular distance function IDs, that ID can be used in ["Set cellular distance function"](#set-cellular-distance-function) action. For more info look here TODOLINK.

- Euclidean
- EuclideanSq
- Manhattan
- Hybrid

---

### Cellular return types

These expressions return cellular return type IDs, that ID can be used in ["Set cellular return type"](#set-cellular-return-type) action. For more info look here TODOLINK.

- CellValue
- Distance
- Distance2
- Distance2Add
- Distance2Sub
- Distance2Mul
- Distance2Div

---

### Domain warp types

These expressions return domain warp type IDs, that ID can be used in ["Domain warp > Set type"](#domain-warp--set-type) action. For more info look here TODOLINK.

- OpenSimplex2
- OpenSimplex2Reduced
- BasicGrid

---

### Noise settings

These expressions return current noise object configuration.

- Current seed
- Current type
- Current rotation type 3D
- Current fractal type
- Current cellular distance function
- Current cellular return type

---

### Domain warp settings

These expressions return current noise object domain warp configuration.

- Is enabled?
- Current seed
- Current type
- Current rotation type 3D
- Current fractal type

---

### Fill surface object image flags

Those flags are used with [Fill surface object image with noise](#fill-surface-object-image-with-noise) action. Add them together to configure how the image should be filled.

- Default flags
  - Returns: Integer (Fill red + Fill green + Fill blue)
  - Default, fill all color channels. May change in the future.

- Fill red
  - Returns: Integer
  - Fill red color channel.

- Fill green
  - Returns: Integer
  - Fill green color channel.

- Fill blue
  - Returns: Integer
  - Fill blue color channel.

- Fill alpha
  - Returns: Integer
  - Fill alpha color channel.

- Only 2D
  - Returns: Integer
  - Use 2D noise, "Z offset" will be ignored.
