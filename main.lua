--------------------------------------------------------------------------------
-- Simple 2D space shooter (Solar2D)
-- Drag horizontally to move. Auto-fire while playing. Survive and score.
--------------------------------------------------------------------------------

local cx, cy = display.contentCenterX, display.contentCenterY
local cw, ch = display.contentWidth, display.contentHeight

display.setStatusBar(display.HiddenStatusBar)
display.setDefault("anchorX", 0.5)
display.setDefault("anchorY", 0.5)

local bg = display.newRect(cx, cy, cw, ch)
bg:setFillColor(0.05, 0.07, 0.12)

local world = display.newGroup()
local ui = display.newGroup()

local score = 0
local gameOver = false
local fireAcc = 0
local spawnAcc = 0
local lastFrameTime = system.getTimer()

local scoreText =
	display.newText({ parent = ui, text = "Score: 0", x = cx, y = 28, font = native.systemFont, fontSize = 18 })
scoreText:setFillColor(0.9, 0.95, 1)

local hintText = display.newText({
	parent = ui,
	text = "Drag to move — avoid enemies",
	x = cx,
	y = ch - 36,
	font = native.systemFont,
	fontSize = 14,
})
hintText:setFillColor(0.6, 0.7, 0.85)

local function setHint(msg)
	hintText.text = msg
end

local ship = display.newPolygon(world, cx, ch - 70, { 0, -22, 18, 18, -18, 18 })
ship:setFillColor(0.25, 0.85, 1)
ship.strokeWidth = 1
ship:setStrokeColor(0.5, 1, 1)

local bullets = {}
local enemies = {}

local function aabbOverlap(a, b)
	local aw = a.contentWidth * a.xScale
	local ah = a.contentHeight * a.yScale
	local bw = b.contentWidth * b.xScale
	local bh = b.contentHeight * b.yScale
	return math.abs(a.x - b.x) < (aw + bw) * 0.5 and math.abs(a.y - b.y) < (ah + bh) * 0.5
end

local function spawnBullet()
	local b = display.newRect(world, ship.x, ship.y - 30, 6, 14)
	b:setFillColor(1, 0.95, 0.4)
	b.dy = -420
	bullets[#bullets + 1] = b
end

local function spawnEnemy()
	local w = 32 + math.random(0, 16)
	local h = 28 + math.random(0, 12)
	local ex = 40 + math.random() * (cw - 80)
	local e = display.newRoundedRect(world, ex, -h, w, h, 6)
	e:setFillColor(0.95, 0.35, 0.45)
	e.strokeWidth = 1
	e:setStrokeColor(1, 0.55, 0.6)
	e.dy = 80 + math.random() * 100
	enemies[#enemies + 1] = e
end

local function removeBullet(i)
	local b = bullets[i]
	if b and b.removeSelf then
		b:removeSelf()
	end
	table.remove(bullets, i)
end

local function removeEnemy(i)
	local e = enemies[i]
	if e and e.removeSelf then
		e:removeSelf()
	end
	table.remove(enemies, i)
end

local function clearAll()
	for i = #bullets, 1, -1 do
		removeBullet(i)
	end
	for i = #enemies, 1, -1 do
		removeEnemy(i)
	end
end

local function endGame()
	if gameOver then
		return
	end
	gameOver = true
	setHint("Game over — tap to restart")
	scoreText.text = "Score: " .. score .. " (final)"
end

local function restart()
	clearAll()
	score = 0
	gameOver = false
	fireAcc = 0
	spawnAcc = 0
	scoreText.text = "Score: 0"
	ship.x, ship.y = cx, ch - 70
	setHint("Drag to move — avoid enemies")
end

local function onTouch(event)
	if event.phase ~= "began" and event.phase ~= "moved" then
		if gameOver and event.phase == "ended" then
			restart()
		end
		return true
	end
	local margin = 28
	ship.x = math.max(margin, math.min(cw - margin, event.x))
	return true
end

Runtime:addEventListener("touch", onTouch)

local function onFrame(event)
	local now = event.time or system.getTimer()
	local dt = (now - lastFrameTime) / 1000
	lastFrameTime = now
	if gameOver then
		return
	end

	fireAcc = fireAcc + dt
	if fireAcc >= 0.28 then
		fireAcc = 0
		spawnBullet()
	end

	spawnAcc = spawnAcc + dt
	if spawnAcc >= 1.1 then
		spawnAcc = 0
		spawnEnemy()
	end

	for i = #bullets, 1, -1 do
		local b = bullets[i]
		b.y = b.y + b.dy * dt
		if b.y < -20 then
			removeBullet(i)
		end
	end

	for i = #enemies, 1, -1 do
		local e = enemies[i]
		e.y = e.y + e.dy * dt
		if e.y > ch + 40 then
			removeEnemy(i)
			endGame()
		end
	end

	for bi = #bullets, 1, -1 do
		local b = bullets[bi]
		for ei = #enemies, 1, -1 do
			local e = enemies[ei]
			if aabbOverlap(b, e) then
				removeBullet(bi)
				removeEnemy(ei)
				score = score + 10
				scoreText.text = "Score: " .. score
				break
			end
		end
	end

	for ei = #enemies, 1, -1 do
		local e = enemies[ei]
		if aabbOverlap(ship, e) then
			removeEnemy(ei)
			endGame()
			break
		end
	end
end

Runtime:addEventListener("enterFrame", onFrame)
