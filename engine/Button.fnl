(local Box (require :Box))
(local Button {})
(set Button.__index Button)
(set Button.__type "Button")
(fn Button.new [name x y w h c text ct]
  (local self {: name : x : y : w : h : c : text : ct :hovered false :pressed false})
  (setmetatable self Button)
  self)
(fn Button.update [self dt x y]
  (set self.hovered (Box.contains? self x y)))
(fn Button.drawUnhovered [self]
  (love.graphics.setColor self.c)
  (love.graphics.rectangle "fill" self.x self.y self.w self.h)
  (local font (love.graphics.getFont))
  (local wt (font:getWidth self.text))
  (local ht (font:getHeight))
  (local xt (+ self.x (/ (- self.w wt) 2)))
  (local yt (+ self.y (/ (- self.h ht) 2)))
  (love.graphics.setColor self.ct)
  (love.graphics.print self.text xt yt))
(fn Button.drawHovered [self]
  (self:drawUnhovered)
  (love.graphics.setColor 1 1 1)
  (love.graphics.setLineWidth 2)
  (love.graphics.rectangle "line" self.x self.y self.w self.h))
(fn Button.draw [self]
  (if self.hovered
      (self:drawHovered)
      (self:drawUnhovered)))
(fn Button.mousepressed [self x y b]
  (when (and (= b 1) (Box.contains? self x y))
    (set self.pressed true)
    true))
(fn Button.mousereleased [self x y b]
  (when (= b 1)
    (local pressed? self.pressed)
    (set self.pressed false)
    (when (and pressed? (Box.contains? self x y))
      (when self.onClick
        (self:onClick)))))
Button