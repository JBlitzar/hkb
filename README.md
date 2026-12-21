# hkb

half keyboard.

I already own a normal keyboard. I thought it'd be cool-looking to be able to type with one hand.[^kunin] There are some layouts like [artsey](https://artsey.io/) and variants that use just eight keys. But you need to learn them, which is annoying, and after plateauing after 2-3 months of focused practice you still only get like 50wpm! 

[^kunin]: like kunin. It seems way cooler to do this with one hand rather than two. And who knows, maybe I'll start autotranscribing poems from the void lol [Kunin, Aaron. "Note on Method." The Sore Throat and Other Poems, Fence Books, 2010.](https://www.cutbankonline.org/reviews/2011/02/the-sore-throat-and-other-poems-by-aaron-kunin#:~:text=The%20preface%20to%20this%20work)


The highest-wpm one-handed typing solution is the [svalboard](https://svalboard.com/) and variants, but the mechanical assembly is pretty complicated. They also start at ~$800 💀. Then I found the [half keyboard](https://matias.store/products/half-keyboard) (which starts at ~$600). Digging into the patents, the thing that's cool about it is that the bilateral transfer is somehow easily encoded, so qwerty knowledge transfers to half-qwerty really well. Like, ~75% of normal WPM on the half keyboard after just ten hours of training![^bilateral_transfer]

Anyways, I can definitely beat them on price. 

[^bilateral_transfer]: Matias, Edgar, et al. "One-Handed Touch Typing on a QWERTY Keyboard." Human–Computer Interaction, vol. 11, no. 1, 1996, pp. 1–27, doi.org. [doi](https://dl.acm.org/doi/10.1207/s15327051hci1101_1); [mirror](https://www.yorku.ca/mack/hci96.html)

## How to use

### Assembly

Assemble the PCB according to the iBOM.

Put M3 screws in the bottom, then put the pcb, then the top, then the keycaps

### Flashing firmware

todo

## Schematic and PCB

Fabrication outputs in [pcb/hkb/production](pcb/hkb/production)

### Schematic

![Schematic](docs/schematic.png)

### PCB

| F.cu | B.cu |
| --- | --- |
| ![](docs/pcb_front.png) | ![](docs/pcb_back.png) |

### 3D renders

| Front | Back |
| --- | --- |
| ![](docs/3d_front.png) | ![](docs/3d_back.png) |

## BOM

|Value             |URL|Quantity|Price (USD)|Notes|
|------------------|---|--------|-----------|-----|
|Raspberry Pi Pico |   |1       |           |     |
|MX switches       |   |22      |           |     |
|1N4148 diodes     |   |22      |           |     |
|MX stabilizers    |   |3       |           |1x 4u (space), 2x 2u |
|PCB + shipping (JLC)| |1       |           |     |

Regenerate the README images after a PCB/schematic change:

```bash
make readme
```
