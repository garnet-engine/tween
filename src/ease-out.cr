require "./tween"
require "./ease-in"

class Garnet::Tween::EaseOut < Garnet::Tween
  def calc(lf)
    1_f32 - EaseIn.curve(1_f32 - lf)
  end
end
