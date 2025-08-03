## Potential quirks

- This port was made with webassembly, in theory it should behave exactly the same as on other platforms. If that's not the case, report an issue.
- Your browser needs to support webassembly, all modern browsers do support it. (https://caniuse.com/wasm)
- Due to how JavaScript handles numbers, values returned will not be exactly the same but they should be VERY close. Again if that's not the case, report an issue.
- Surface object integration is implemented and at the time of writing, works with [this surface port](https://github.com/Oviglo/F2-Surface-HTML5).
- Sandbox example UI is broken right now.

## HTML5 Final project builds

- To get them working use build 296.1 or newer.
- Download google closure compiler from [here](https://mvnrepository.com/artifact/com.google.javascript/closure-compiler): select one of the artifacts and download a .jar file.
- After you put that jar somewhere. Open Fusion, go to "Tools" > "Preferences" in the menu bar. Go to the "General" tab, select "HTML5 exporter" from the list at the bottom and change "Closure compiler pathname" to point to that .jar you downloaded.