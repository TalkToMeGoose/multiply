# Project utilities

Scripts that draw the concept pictures in the project root. Later this folder will also hold label-generation and checking tools.

| Script | Makes |
| --- | --- |
| `export-assembly-sketch.cjs` | `board-layout.png` and `board-assembly.png`, from the drawing code in `board-assembly-sketch.html` |
| `render-array-board-mockup.cjs` | `board-array-decoration-mockup.svg/.png` |
| `render-tilted-board-mockup.cjs` | `board-tilt-mockup.svg/.png` and `board-pcb-mounting.svg/.png` (the side cutaway) |
| `render-bar-display-mockup.cjs` | `board-bar-display-mockup.svg/.png` (alternative that wasn't chosen) |

Run them from the project folder with Node, for example `node tools/render-tilted-board-mockup.cjs`. They need the `sharp` image library. Install it in any folder with `npm install sharp`, then point the scripts at that folder's `node_modules` with the `MULTIPLY_NODE_MODULES` environment variable.
