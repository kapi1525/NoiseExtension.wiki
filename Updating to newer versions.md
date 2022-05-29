
## Why?

Some versions may be semi-incompatible with older versions, like v0.9.0.
This page will document some little things you need to do to update your old projects to newer versions.

## Updating to v0.9.0

In v0.9.0 object properties were added, now you can modify every noise parameter without any events.
These new object properties will be corrupted inside older projects since DarkEdif sdk which was used to create Noise Object is still not finished ant updating properties is not yet implemented.
Because of this you will need to set every property to their default value manualy.
You will find [default property values here](Properties.md).
