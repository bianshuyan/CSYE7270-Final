(local Box {})
(fn Box.collide? [a b]
  (and (< a.x (+ b.x b.w))
       (< b.x (+ a.x a.w))
       (< a.y (+ b.y b.h))
       (< b.y (+ a.y a.h))))
(fn Box.contains? [b x y]
  (and (< b.x x)
       (< x (+ b.x b.w))
       (< b.y y)
       (< y (+ b.y b.h))))
(fn Box.clamp [a x b]
  (math.min (math.max a x) b))
Box