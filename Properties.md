
## General

### Seed

Default: 1337

Type: String (Integer)

Seed used to generate noise values.
Automaticaly converted to a number using ["Convert string to seed" expression](Expressions//#convert-string-to-seed).


### Noise type

Default: OpenSimplex2 (0)

Type: Combobox

Algorithm used to generate noise values.
Look [here](<Noise types//>) for more info about avaiable options.


### Noise frequency

Default: 0.01

Type: Float



## Fractals

### Fractal type

Default: None (0)

Type: Combobox


### Fractal octaves

Default: 3

Type: Integer


### Fractal lacunarity

Default: 2.0

Type: Float


### Fractal gain

Default: 0.5

Type: Float


### Fractal weighted strength

Default: 0.0

Type: Float


### Fractal PingPong strength

Default: 2.0

Type: Float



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



## Other

### Version

Default: \**version string*\*

Displays Noise object version string eg: 
`Noise v0.9.4 (Extension: v16, SDK: Modified DarkEdif v14 from commit 155caa97b244c4a67c40deee36fe36b871c2fcca)`
