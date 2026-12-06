require "spec"
require "../src/garnet-tween"

include Garnet

describe Tween::EaseIn do
  it "exposes the cubic curve as a pure class method" do
    Tween::EaseIn.curve(0.5_f32).should eq(0.125_f32)
    Tween::EaseIn.curve(0.0_f32).should eq(0.0_f32)
    Tween::EaseIn.curve(1.0_f32).should eq(1.0_f32)
  end

  it "keeps the cubic tweens' outputs across the whole range" do
    (0..64).each do |step|
      lf = step / 64_f32
      cube = ->(value : Float32) { value * value * value }
      Tween::EaseIn.new(1_f32).calc(lf).should eq(cube.call(lf))
      Tween::EaseOut.new(1_f32).calc(lf).should eq(1_f32 - cube.call(1_f32 - lf))
      expected = lf < 0.5 ? cube.call(lf * 2) / 2 : 1 - cube.call((1 - lf) * 2) / 2
      Tween::EaseInOut.new(1_f32).calc(lf).should eq(expected)
    end
  end
end
