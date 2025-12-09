(local Transitions {})
(fn Transitions.fadeOutIn [duration]
  (fn make [novel]
    (local self {: duration :elapsed 0 :finished false})
    (fn self.update [self dt x y]
      (set self.elapsed (+ self.elapsed dt))
      (when (>= self.elapsed self.duration)
        (set self.finished true)))
    (fn self.draw [self]
      (if (< self.elapsed (/ self.duration 2))
          (let [alpha (- 1.0 (/ (* 2 self.elapsed) self.duration))]
            (love.graphics.setColor 1 1 1 alpha)
            (local iw (novel.scene:getWidth))
            (local ih (novel.scene:getHeight))
            (local sx (/ novel.w iw))
            (local sy (/ novel.h ih))
            (love.graphics.draw novel.scene novel.x novel.y 0 sx sy))
          (let [alpha (- (/ (* 2 self.elapsed) self.duration) 1.0)]
            (love.graphics.setColor 1 1 1 alpha)
            (local iw (novel.newScene:getWidth))
            (local ih (novel.newScene:getHeight))
            (local sx (/ novel.w iw))
            (local sy (/ novel.h ih))
            (love.graphics.draw novel.newScene novel.x novel.y 0 sx sy))))
    self)
  make)
Transitions