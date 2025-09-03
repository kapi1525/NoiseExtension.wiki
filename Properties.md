# ![icon](https://raw.githubusercontent.com/kapi1525/NoiseExtensionResources/master/Icon.png) Noise object - Properties

This page describes every Noise object properties in more detail.



## Noise > Noise type

Noise algorythm used to generate noise values.

Type: Combobox

Options:

- **OpenSimplex2**
- OpenSimplex2S
- Cellular
- Perlin
- ValueCubic
- Value

Default: OpenSimplex2

## Noise > Noise value upper range

Upper range for noise values, that are returned from ["Get noise 3D/2D/1D" expressions](./expressions#get-noise-3d2d1d).

Type: Float

Default: 1.0


## Noise > Noise value lower range

Lower range for noise values, that are returned from ["Get noise 3D/2D/1D" expressions](./expressions#get-noise-3d2d1d).

Type: Float

Default: -1.0


## Noise > Noise seed

Random generator seed used to generate noise, text will be converted to a number using ["Convert string to seed" expression](./expressions#convert-string-to-seed).

Type: String

Default: "1337"


## Noise > Noise frequency

Noise frequency controls how much noise is "zoomed out". Smaller values make noise more detailed by inserting more values in between. When trying to zoom, other settings also need adjusting to do it perfectly: domain warp [frequency](#domain-warp-frequency) and [amplitude](#domain-warp-amplitude).

Type: Float

Default: 0.01


## Noise > Rotation type 3D

Might improve noise quality when sampling 3D noise as 2D planes.

Type: Combobox

Options:

- **None**
- Improve XY planes
- Improve XZ planes

Default: None


---


## Fractals > Fractal type

Contols how diffrent noise layers (octaves) are combined into one. When "None" is selected theres only one octave.

Type: Combobox

Options:

- **None**
- FBm
- Ridged
- PingPong

Default: None


## Fractals > Fractal octaves

Number of noise layers (ocataves) used to create a fractal.

Type: Integer

Default: 3


## Fractals > Fractal lacunarity

Frequency multiplier between noise layers (octaves).

Type: Float

Default: 2.0


## Fractals > Fractal gain

The relative strength of noise from each layer when compared to the last.

Type: Float

Default: 0.5


## Fractals > Fractal weighted strength

Weight for octaves, higher values decrease impact of higher octaves. Keep between 0.0 and 1.0 otherwise Noise output may be outside specified range.

Type: Float

Default: 0.0


## Fractals > Fractal PingPong strength

PingPong fractal type strength.

Type: Float

Default: 2.0


---


## Cellular > Cellular distance function

Function used to create a cell for a given point. Only noise type "Cellular".

Type: Combobox

Options:

- Euclidean
- **EuclideanSq**
- Manhattan
- Hybrid

Default: EuclideanSq


## Cellular > Cellular return type

What value should cellular function return. Only noise type "Cellular".

Type: Combobox

Options:

- CellValue
- **Distance**
- Distance2
- Distance2Add
- Distance2Sub
- Distance2Mul
- Distance2Div

Default: Distance


## Cellular > Cellular jitter

Maximum distance cell point can move from grid position. When set to 0 cells create a perfect grid. Only noise type "Cellular".

Type: Float

Default: 1.0


---


## Domain warp > Domain warp type

Algorythm for generating noise thats used to warp returned noise values, creating more random, warped results. Note: When enabled, noise has to be generated twice, meaning this could have some performance impact, but it often doesn't matter because Fusion's event system is amlost always the bottleneck.

Type: Combobox

Options:

- **Disabled**
- OpenSimplex2
- OpenSimplex2Reduced
- BasicGrid

Default: Disabled


## Domain warp > Domain warp amplitude

Maximum warp distance. This has to be scaled when trying to perfecly zoom.

Type: Float

Default: 1.0


## Domain warp > Domain warp seed


Random generator seed used to generate noise for domain warp, text will be converted to a number using ["Convert string to seed" expression](./expressions#convert-string-to-seed).

Type: String

Default: "1337"


## Domain warp > Domain warp frequency

Noise frequency controls how much noise is "zoomed out". Smaller values make noise more detailed by inserting more values in between. This has to be scaled when trying to perfecly zoom.

Type: Float

Default: 0.01


## Domain warp > Domain warp rotation type 3D

Might improve noise quality when sampling 3D noise as 2D planes.

Type: Combobox

Options:

- **None**
- Improve XY planes
- Improve XZ planes

Default: None


---


## Domain warp fractals > DW fractal type

Contols how diffrent noise layers (octaves) are combined into one. When "None" is selected theres only one octave. For domain warp there are two unique fractal types.

Type: Combobox

Options:

- **None**
- Progressive
- Independent

Default: None


## Domain warp fractals > DW fractal octaves

Number of noise layers (ocataves) used to create a fractal.

Type: Integer

Default: 3


## Domain warp fractals > DW fractal lacunarity

Frequency multiplier between noise layers (octaves).

Type: Float

Default: 2.0


## Domain warp fractals > DW fractal gain

The relative strength of noise from each layer when compared to the last.

Type: Float

Default: 0.5


---


## Other > Version

String containing the version number, commit hash or git tag and internal version id.