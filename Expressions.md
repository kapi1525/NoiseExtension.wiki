# ![icon](https://raw.githubusercontent.com/kapi1525/NoiseExtensionResources/master/Icon.png) Noise object - Expressions



## Get noise 3D/2D/1D

Returns noise value in specified range (by default -1 and 1) for given coordinates.

Parameters:

- Float: X
- Float: Y
- Float: Z

Returns: Float


## Get looping noise 1D

Returns noise values that will loop perfectly. X offset is the begining value, X size is the amount of values. Noise value returned for X = (X offset) and X = (X offset + X size) will be the same.

Parameters:

- Float: X
- Float: X offset
- Float: X size

Returns: Float


## Convert string to seed

Returns a seed created from the text parameter, any numbers inside the text will be untouched.
NOTE: Algorithm was changed in v1.2, the new one is consistent across all platforms.

Parameters:

- Text: Text

Return: integer


## Noise type IDs

These expressions return IDs, that can be used in ["Set noise type" action](./actions#set-noise-type). For more info look [here](./properties#noise-type).

- OpenSimplex2
- OpenSimplex2S
- Cellular
- Perlin
- ValueCubic
- Value


## Rotation type 3D IDs

These expressions return IDs, that can be used in ["Set rotation type 3D" action](./actions#set-rotation-type-3d). For more info look [here](./properties#rotation-type-3d).

- None
- Improve XY Planes
- Improve XZ Planes


## Fractal type IDs

These expressions return IDs, that can be used in ["Set fractal type" action](./actions#set-fractal-type) and ["Domain warp > set fractal type" action](./actions#domain-warp--set-fractal-type). For more info look [here](./properties#fractal-type).

Standard fractal types:

- None
- FBm
- Ridged
- PingPong

Domain warp fractal types:

- Domain warp progressive
- Domain warp independent


## Cellular distance function IDs

These expressions return IDs, that can be used in ["Set cellular distance function" action](./actions#set-cellular-distance-function). For more info look [here](./properties#cellular-distance-function).

- Euclidean
- EuclideanSq
- Manhattan
- Hybrid


## Cellular return type IDs

These expressions return IDs, that can be used in ["Set cellular return type" action](./actions#set-cellular-return-type). For more info look [here](./properties#cellular-return-type).

- CellValue
- Distance
- Distance2
- Distance2Add
- Distance2Sub
- Distance2Mul
- Distance2Div


## Domain warp type IDs

These expressions return IDs, that can be used in ["Domain warp > Set type" action](./actions#domain-warp--set-type). For more info look [here](./properties#domain-warp-type).

- OpenSimplex2
- OpenSimplex2Reduced
- BasicGrid


## Noise settings

These expressions return current noise object configuration.

- Current seed
- Current type
- Current rotation type 3D
- Current fractal type
- Current cellular distance function
- Current cellular return type


## Domain warp settings

These expressions return current noise object domain warp configuration.

- Is enabled?
- Current seed
- Current type
- Current rotation type 3D
- Current fractal type


## Fill surface object image flags

Those flags are used with ["Fill surface object image with noise" action](./actions#fill-surface-object-image-with-noise). Add them together to configure how the image should be filled.

- Default flags = (Fill red + Fill green + Fill blue) - Fill all color channels. May change in the future.
- Fill red - Fill red color channel.
- Fill green - Fill green color channel.
- Fill blue - Fill blue color channel.
- Fill alpha - Fill alpha color channel.
- Only 2D - Use Get noise 2D instead of 3D, "Z offset" will be ignored.
- Fill alpha with 0 - Fill alpha color channel with 0s.
- Fill alpha with 255 - Fill alpha color channel with 255s.