(local UI (require :UI))
(local ui (UI.new))
(local story (require :example))
(story:preProcess)
(ui:add* story)
(fn love.load []
  (local font (love.graphics.newFont "source.otf" 18))
  (love.graphics.setFont font))
(fn love.update [dt]
  (local [wx wy]
    (: (ui:currentCamera)
       :toWorld (love.mouse.getX) (love.mouse.getY)))
  (ui:update dt wx wy))
(fn love.mousepressed [x y b]
  (local [wx wy]
    (: (ui:currentCamera) :toWorld x y))
 (ui:mousepressed wx wy b))
(fn love.mousereleased [x y b]
  (local [wx wy]
    (: (ui:currentCamera) :toWorld x y))
  (ui:mousereleased wx wy b))
(fn love.draw []
  (ui:draw))