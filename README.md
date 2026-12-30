# flip_card_ce

[![pub package](https://img.shields.io/pub/v/flip_card_ce.svg)](https://pub.dev/packages/flip_card_ce)

A maintained fork of [flip_card](https://pub.dev/packages/flip_card) by Bruno Jurković and fedeoo. The original repository is archived and the last release is from January 2023. Same API.

**Switching from flip_card:** change the dependency to `flip_card_ce: ^0.8.2` and imports to `package:flip_card_ce/flip_card.dart`.

**What's fixed in this fork**
- The hidden side no longer shows through (web, Impeller, large screens)
- No blur or thin white lines on cards at rest (no 3D transform when not flipping)
- Dart 3 / current Flutter

A component that provides a flip card animation. It could be used for hiding and showing details of a product.

<p>
  <img src="https://raw.githubusercontent.com/Munawer-Ali/flip_card_ce/main/screenshots/flip-h.gif?raw=true&v1" width="320" />
  <img src="https://raw.githubusercontent.com/Munawer-Ali/flip_card_ce/main/screenshots/flip-v.gif?raw=true&v1" width="320" />
</p>

## How to use

Import the package

```dart
import 'package:flip_card_ce/flip_card.dart';
```

### Default

Create a flip card as shown below. By default the card is touch controlled.

You can turn off touch control by setting `flipOnTouch` to `false`.

```dart
FlipCard(
  fill: Fill.fillBack, // Fill the back side of the card to make in the same size as the front.
  direction: Axis.horizontal, // default
  initialSide: CardSide.front, // The side to initially display.
  front: Container(
    child: Text('Front'),
  ),
  back: Container(
    child: Text('Back'),
  ),
)
```

### Programmatically

#### Controller (Recommended)

To control the card programmatically, you can pass a controller
when creating the card.

```dart
late FlipCardController _controller = FlipCardController();

@override
Widget build(BuildContext context) {
  return FlipCard(
    controller: _controller,
    front: ...,
    back: ...,
  );
}

void doStuff() {
  // Flip the card a bit and back to indicate that it can be flipped (for example on page load)
  _controller.hint(
    duration: const Duration(milliseconds: 400),
  );

  // Tilt the card a bit (for example when hovering)
  _controller.skew(0.2);

  // Flip the card programmatically
  _controller.flip();

  // Flip the card to front specifically
  _controller.flip(CardSide.front);

  // Flip the card without animation
  _controller.flipWithoutAnimation();
}
```

#### Global Key

You can also control the card via a global key as shown below.

This is not the recommended way.

```dart
final cardKey = GlobalKey<FlipCardState>();

@override
Widget build(BuildContext context) {
  return FlipCard(
    key: cardKey,
    flipOnTouch: false,
    front: Container(
      child: RaisedButton(
        onPressed: () => cardKey.currentState.toggleCard(),
        child: Text('Toggle'),
      ),
    ),
    back: Container(
      child: Text('Back'),
    ),
  );
}
```

### Timed

You can auto-flip the widget after a certain delay without any external triggering.

```dart
FlipCard(
  fill: Fill.back, // Fill the back side of the card to make in the same size as the front.
  direction: Axis.horizontal, // default
  initialSide: CardSide.front, // The side to initially display.
  front: Container(
    child: Text('Front'),
  ),
  back: Container(
    child: Text('Back'),
  ),
  autoFlipDuration: const Duration(seconds: 2), // The flip effect will work automatically after the 2 seconds
)
```


## FAQ

**Is flip_card still maintained?**
No, the original repository is archived. `flip_card_ce` is a maintained fork with the same API.

**The back of my flip card shows through / is visible on web or iOS?**
`flip_card` only turned the hidden side edge-on, which some renderers still draw. `flip_card_ce` doesn't paint the hidden side.

**Where do I report bugs?**
On the [issue tracker](https://github.com/Munawer-Ali/flip_card_ce/issues).
