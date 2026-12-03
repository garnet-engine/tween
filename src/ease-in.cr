require "./tween"

class Garnet::Tween::EaseIn < Garnet::Tween
  # The cubic ease-in curve at linear fraction *lf*, shared by the other
  # cubic tweens.
  def self.curve(lf)
    lf * lf * lf
  end

  def calc(lf)
    EaseIn.curve(lf)
  end
end
