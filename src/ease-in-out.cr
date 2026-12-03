require "./tween"
require "./ease-in"

class Garnet::Tween::EaseInOut < Garnet::Tween
  def calc(lf)
    if lf < 0.5
      EaseIn.curve(lf * 2) / 2
    else
      1 - EaseIn.curve((1 - lf) * 2) / 2
    end
  end
end
