print(`start`)

local Data = require(game.ServerScriptService.Data)
local Players = game.Players
local WhiteList = {
  [11845148962] = true;
  [11713854545] = true;
}

Players.PlayerAdded:Connect(function(plr: Player)
	  local userID = plr.UserId
    if WhiteList[userID] then
      print(plr.Name, `Is admin`)
    end
end)
