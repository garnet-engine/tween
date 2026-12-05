# garnet-tween

> **Deprecated (legacy shard):** Superseded by `Garnet::ECS::Gameplay` tweens
> in `garnet-ecs` (`ecs/src/garnet-ecs/gameplay/tween.cr`) and `garnet-animation`
> (`Garnet::Animation::Ease`, `Tween`, `ValueTween`). Retained only for
> historical compatibility; new code should not depend on it.

A collection of various tweening algorithms

## Installation

1. Add the dependency to your `shard.yml`:

   ```yaml
   dependencies:
     garnet-tween:
       github: garnet-engine/tween
   ```

2. Run `shards install`

## Usage

```crystal
require "garnet-tween"

tween = Garnet::Tween::EaseInOut.new(2_f32) # duration, in any time unit
tween.update(0.5_f32)
tween.fraction  # eased progress
tween.complete? # => false
```

`Linear`, `EaseIn`, `EaseOut` and `EaseInOut` are available. The cubic
curve itself is the pure `Garnet::Tween::EaseIn.curve(fraction)`.

## Contributing

1. Fork it (<https://github.com/garnet-engine/tween/fork>)
2. Create your feature branch (`git checkout -b my-new-feature`)
3. Commit your changes (`git commit -am 'Add some feature'`)
4. Push to the branch (`git push origin my-new-feature`)
5. Create a new Pull Request

## Contributors

- [Stephen Belanger](https://github.com/qard) - creator and maintainer
