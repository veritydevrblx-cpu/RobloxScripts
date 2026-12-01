print(`start v1.1`)

local Data = require(game.ServerScriptService.Data)
local Players = game:GetService(`Players`)
local WhiteList = {
  [11845148962] = true;
  [11713854545] = true;
}

function onPlayerAdded(plr)
	local userID = plr.UserId
    if WhiteList[userID] then
     	print(plr.Name, `Is admin`)
	else
		print(plr.Name, `Is member`)
    end
end

for _,plr in players:GetChildren() do
	onPlayerAdded(plr)
end

Players.PlayerAdded:Connect(onPlayerAdded)
