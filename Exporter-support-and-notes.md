# ![icon](https://raw.githubusercontent.com/kapi1525/NoiseExtensionResources/master/Icon.png) Noise object - Exporter support and notes

## Notes for all platforms

- If something doesn't behave exactly the same as in the windows version and its not noted bellow, [report an issue](https://github.com/kapi1525/NoiseExtension/issues).

---

## Android

- Api level 21 (Android 5.0) or greater is required.
- Surface object integration is not implemented. At the time of writing there is no surface port for android. If this changes, [report an issue](https://github.com/kapi1525/NoiseExtension/issues).

---

## HTML

- HTML port was made with webassembly, your browser needs to support it. [All modern ones do](https://caniuse.com/wasm).
- Due to how JavaScript handles numbers, values returned will not be exactly the same but they should be VERY close. If thats not the case, [report an issue](https://github.com/kapi1525/NoiseExtension/issues).
- Surface object integration is implemented and works with [this surface port](https://github.com/Oviglo/F2-Surface-HTML5).

### HTML Final project builds

- To get them working you need Fusion build 296.1 or newer.
- Download google closure compiler from [here](https://mvnrepository.com/artifact/com.google.javascript/closure-compiler): select one of the artifacts and download a .jar file (Tested with `v20251216`, but newer versions *should* work fine).
- After you put that jar somewhere. Open Fusion, in the menu bar, go to "Tools" > "Preferences". Go to the "General" tab, select "HTML5 exporter" from the list at the bottom and change "Closure compiler pathname" to point to that .jar you downloaded.

---

## UWP

- UWP even though its very close to HTML exporter, it is not and will not be supported. It has been deprecated for ages and is missing many required JS features.