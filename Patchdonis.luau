
--[[
    Patchdonis a PoC that disables Adonis Anti-Cheat and it's punishment capabilities
    Created by roniscoool (SynapticASYNC on github)
    Copyright (C) 2026 Ron
    This program is free software: you can redistribute it and/or modify
    it under the terms of the GNU General Public License as published by
    the Free Software Foundation, either version 3 of the License, or
    (at your option) any later version.

    This program is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
    GNU General Public License for more details.

    You should have received a copy of the GNU General Public License
    along with this program.  If not, see <https://www.gnu.org/licenses/>.
]]--

local AdonisTable = {}
for _,thread in getreg() do
    if type(thread) ~= "thread" then continue end
    local src = debug.info(thread,1,"s")
    if src and (src:match(".Core.Anti") or src:match(".Plugins.Anti_Cheat")) then
        coroutine.close(thread)
    end
end -- locate the spawned thread by Adonis, halting it so we can do our modifications and also preventing the fatal crash

local functable = filtergc("table",{IgnoreExecutor = true,Keys = {"RLocked","Detected"}},false)
-- locate the function table used by Anti.luau on line 655.

for _,tbl in functable do
    table.insert(AdonisTable,tbl)
end

for _,tbl in AdonisTable do
        for _,fn in tbl do
            if typeof(fn) == "function" and not isfunctionhooked(fn) then hookfunction(fn,function()
                coroutine.yield()
                return task.wait(9e9) -- disabling adonis untill the sun explodes
            end)
        end
    end
end
print("Patchdonis loaded! Adonis Anti-Cheat disabled!")