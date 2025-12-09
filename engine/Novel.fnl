(local Button (require :Button))
(local Colors (require :Colors))
(local Novel {})
(set Novel.__index Novel)
(set Novel.__type "Novel")
(fn Novel.new [name x y w h script]
  (local self
   {: name : x : y : w : h : script
    :state "idle" ;or "transition" or "branch"
    :env {}
    :next 1
    :scene (love.graphics.newImage "assets/default.png")
    :characters []
    :text nil
    :transition nil
    :choices nil
    :labelMap {}
    :newScene nil
  })
  (setmetatable self Novel)
  self)
(fn Novel.preProcess [self]
  (each [num statement (ipairs self.script)]
    (when (= statement.type "label")
      (tset self.labelMap statement.label num)))
  (self:step))
(fn Novel.update [self dt x y]
  (when (= self.state "branch")
    (each [_ button (ipairs self.choices)]
      (button:update dt x y)))
  (if (or (= self.state "idle")
          (= self.state "branch"))
      (each [_ c (ipairs self.characters)]
        (when c.update
          (c:update dt x y)))
      (= self.state "transition")
      (do (self.transition:update dt x y)
          (when self.transition.finished
            (set self.state "idle")
            (set self.scene self.newScene)
            (set self.newScene nil)
            (self:add1)
            (self:step)))))
(fn Novel.draw [self]
  (if (or (= self.state "idle")
          (= self.state "branch"))
      (do
       (if self.scene
           (let [iw (self.scene:getWidth)
                 ih (self.scene:getHeight)]
             (local sx (/ self.w iw))
             (local sy (/ self.h ih))
             (love.graphics.setColor 1 1 1 1)
             (love.graphics.draw self.scene self.x self.y 0 sx sy))
           (do (love.graphics.setColor 0 0 0)
               (love.graphics.rectangle
                "fill" self.x self.y self.w self.h)))
       (each [_ c (ipairs self.characters)] (c:draw))
       (love.graphics.setColor 0.6 0.8 1.0 0.6)
       (local yt (+ self.y (* 0.7 self.h)))
       (love.graphics.rectangle
        "fill" self.x yt self.w (* 0.3 self.h))
       (love.graphics.setColor 0 0 0)
       (when self.text
         (love.graphics.printf
          self.text (+ self.x 5) (+ yt 5)
          (- self.w 10) "left")))
      (= self.state "transition")
      (self.transition:draw))
  (when (= self.state "branch")
    (each [_ button (ipairs self.choices)]
      (button:draw))))
;bad name
(fn Novel.add1 [self]
  (set self.next (+ self.next 1)))
(fn Novel.goto [self label]
  (local num (. self.labelMap label))
  (if num
      (set self.next num)
      (error (.. "unknown label: " label))))
(fn Novel.step [self]
  (when (= self.state "idle")
    (when (> self.next (length self.script))
      (when self.postProcess
        (self:postProcess)
        (lua "return true")))
    (while (<= self.next (length self.script))
      (local statement (. self.script self.next))
      (local type statement.type)
      (if (= type "scene")
          (do (set self.scene (love.graphics.newImage statement.path))
              (self:add1))
          (= type "assign")
          (let [var0 statement.var
                exp statement.exp]
            (tset self.env var0 (self:valueOf exp))
            (self:add1))
          (= type "label")
          (self:add1)
          (= type "hack")
          (let [func statement.func]
            (func self)
            (self:add1))
          (= type "goto")
          (let [loc statement.loc]
            (local locVal (self:valueOf loc))
            (self:goto locVal)
            (self:add1))
          (= type "branch")
          (let [choices statement.choices
                prompt statement.prompt]
            (local n (length choices))
            (local button-height (/ (* 0.6 self.h) n))
            (local spacing (* 0.05 self.h))
            (local h (- button-height spacing))
            (local buttons [])
            (each [i choice (ipairs choices)]
              (local x (+ self.x (* 0.3 self.w)))
              (local w (* 0.4 self.w))
              (local y (+ self.y (* 0.1 self.h) (* (- i 1) button-height)))
              (local button
               (Button.new (.. "choiceButton" i)
                x y w h [0.6 0.8 1.0 0.6]
                choice.text Colors.black))
              (local effects choice.effects)
              (fn button.onClick [useless]
                (self:executeEach effects)
                (set self.state "idle")
                (set self.choices nil)
                (self:add1)
                (self:step))
              (table.insert buttons button))
            (set self.choices buttons)
            (set self.state "branch")
            (set self.text (self:valueOf prompt))
            (lua "return true"))
          (= type "cond")
          (let [cond statement.cond
                effects statement.effects]
            (when (self:valueOf cond)
              (self:executeEach effects))
            (self:add1))
          (= type "transition")
          (let [path statement.path
                make statement.make]
            (set self.newScene (love.graphics.newImage path))
            (local tr (make self))
            (set self.state "transition")
            (set self.transition tr)
            (lua "return true"))
          (= type "text")
          (let [text statement.text]
            (local textVal (self:valueOf text))
            (set self.text textVal)
            (self:add1)
            (lua "return true"))))))
(fn Novel.mousepressed [self x y b]
  (when (= self.state "branch")
    (each [_ button (ipairs self.choices)]
      (when (button:mousepressed x y b)
        (lua "return true")))))
(fn Novel.mousereleased [self x y b]
  (if (= self.state "idle")
      (self:step)
      (= self.state "branch")
      (each [_ button (ipairs self.choices)]
        (button:mousereleased x y b))
      ))
(fn Novel.const [c]
  (fn [env] c))
(fn Novel.variable [v]
  (fn [env]
    (. env v)))
(fn Novel.plus [a b]
  (fn [env]
    (+ (a env) (b env))))
(fn Novel.minus [a b]
  (fn [env]
    (- (a env) (b env))))
(fn Novel.mul [a b]
  (fn [env]
    (* (a env) (b env))))
(fn Novel.equal [a b]
  (fn [env]
    (= (a env) (b env))))
(fn Novel.lt [a b]
  (fn [env]
    (< (a env) (b env))))
(fn Novel.lte [a b]
  (fn [env]
    (<= (a env) (b env))))
(fn Novel.and_ [a b]
  (fn [env]
    (and (a env) (b env))))
(fn Novel.or_ [a b]
  (fn [env]
    (or (a env) (b env))))
(fn Novel.append [...]
  (local exps [...])
  (fn [env]
    (local vals
      (icollect [_ exp (ipairs exps)]
        (exp env)))
    (table.concat vals)))
;bad trick
(fn Novel.valueOf [self exp]
  (if (= (type exp) "function")
      (exp self.env)
      exp))
(fn Novel.execute [self statement]
  (local type statement.type)
  (if (= type "scene")
      (set self.scene (love.graphics.newImage statement.path))
      (= type "assign")
      (let [var0 statement.var
            exp statement.exp]
        (tset self.env var0 (self:valueOf exp)))
      (= type "goto")
      (let [loc statement.loc]
        (local locVal (self:valueOf loc))
        (self:goto locVal))
      (= type "hack")
      (let [func statement.func]
        (func self))
      ))
(fn Novel.executeEach [self effects]
  (each [_ effect (ipairs effects)]
    (self:execute effect)))
(fn Novel.SCENE [path]
  {:type "scene" : path})
(fn Novel.ASSIGN [x e]
  {:type "assign" :var x :exp e})
(fn Novel.LABEL [label]
  {:type "label" : label})
(fn Novel.GOTO [loc]
  {:type "goto" : loc})
(fn Novel.BRANCH [prompt ...]
  {:type "branch" : prompt :choices [...]})
(fn Novel.CHOICE [text ...]
  {: text :effects [...]})
(fn Novel.TEXT [text]
  {:type "text" : text})
(fn Novel.COND [cond ...]
  {:type "cond" : cond :effects [...]})
(fn Novel.TRANSITION [path make]
  {:type "transition" : path : make})
(fn Novel.HACK [func]
  {:type "hack" : func})
Novel