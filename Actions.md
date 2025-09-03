# ![icon](https://raw.githubusercontent.com/kapi1525/NoiseExtensionResources/master/Icon.png) Noise object - Actions

Most actions are used to update noise settings at runtime with events, those settings are not described here. Look at the [properties page](./properties) for more detailed info about what each setting does.



## Set noise type

Parameters:

- Integer: Noise type ID - Look: [Noise type ID expressions](#noise-types).


## Set noise upper range

Parameters:

- Float: Upper range


## Set noise lower range

Parameters:

- Float: Lower range


## Set noise seed

Parameters:

- Integer: Noise seed


## Set noise frequency

Parameters:

- Float: Noise frequency


## Set rotation type 3D

Parameters:

- Integer: Noise rotation type 3D ID - Look: [Rotation type 3D ID expressions](#rotation-types-3d).


## Set fractal type

Parameters:

- Integer: Fractal type ID - Look: [Fractal type ID expressions](#fractal-types).


## Set fractal octaves

Parameters:

- Integer: Fractal octaves


## Set fractal lacunarity

Parameters:

- Float: Fractal lacunarity


## Set fractal gain

Parameters:

- Float: Fractal gain


## Set fractal weighted strength

Parameters:

- Float: Fractal weighted strength


## Set fractal PingPong strength

Parameters:

- Float: Fractal PingPong strength


## Set cellular distance function

Parameters:

- Integer: Cellular distance function ID - Look: [Cellular distance function ID expressions](#cellular-distance-functions).


## Set cellular return type

Parameters:

- Integer: Cellular return type ID - Look: [Cellular return type ID expressions](#cellular-return-types).


## Set cellular jitter

Parameters:

- Float: Cellular jitter


## Domain warp > Enable


## Domain warp > Disable


## Domain warp > Set type

Doesn't enable domain warp if its disabled.

Parameters:

- Integer: Domain warp type ID - Look: [Domain warp type ID expressions](#domain-warp-types).


## Domain warp > Set amplitude

Parameters:

- Float: Domain warp amplitude


## Domain warp > Set seed

Parameters:

- Float: Domain warp seed


## Domain warp > Set frequency

Parameters:

- Float: Domain warp frequency


## Domain warp > Set rotation type 3D

Parameters:

- Float: Domain warp rotation type 3D ID - Look: [Rotation type 3D ID expressions](#rotation-types-3d).


## Domain warp > Set fractal type

Parameters:

- Float: Domain warp fractal type ID - Look: [Fractal type ID expressions](#fractal-types).


## Domain warp > Set fractal octaves

Parameters:

- Float: Domain warp fractal octaves


## Domain warp > Set fractal lacunarity

Parameters:

- Float: Domain warp fractal lacunarity


## Domain warp > Set fractal gain

Parameters:

- Float: Domain warp fractal gain


## Fill surface object image with noise

Fill surface objects selected image with noise, configure how noise should be generated and filled with "Fill flags".
Noise is generated using ["Get noise 3D/2D"](./expressions#get-noise-3d2d1d) expressions code. By default "Get noise 3D" variant is used, use "Only 2D" flag to use "Get noise 2D" instead.
If your image after filling is blank make sure to check if you have updated the [lower and upper range to 0...255](./properties#noise-value-upper-range), check alpha channel and surface object transparency settings as well.

Parameters:

- Object: Surface object
- Float: X offset (for generated noise)
- Float: Y offset (for generated noise)
- Float: Z offset (for generated noise)
- Integer: Fill flags - Look: [Fill surface object image flags expressions](#fill-surface-object-image-flags).
