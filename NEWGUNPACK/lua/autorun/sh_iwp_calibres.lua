AddCSLuaFile()

local function AddCalibres()
    local ballistics = SandSwep and SandSwep.Ballistics
    if not (ballistics and ballistics.AddCalibre) then return end

    ballistics.AddCalibre("127x55", { Velocity = 300, BC = 0.250, TracerColor = "green", Pen = { wood = 60, sand = 16, concrete = 5, steel = 1.0, flesh = 90 } })
    ballistics.AddCalibre("9x21", { Velocity = 410, BC = 0.080, TracerColor = "green", Pen = { wood = 24, sand = 6, concrete = 2, steel = 0.5, flesh = 60 } })
    ballistics.AddCalibre("44mag", { Velocity = 450, BC = 0.100, Pen = { wood = 28, sand = 7, concrete = 2.5, steel = 0.4, flesh = 65 } })
    ballistics.AddCalibre("300wm", { Velocity = 960, BC = 0.270, Pen = { wood = 50, sand = 17, concrete = 6, steel = 1.0, flesh = 80 } })
    ballistics.AddCalibre("gauss", { Velocity = 2500, BC = 0.900, TracerColor = "blue", Pen = { wood = 200, sand = 60, concrete = 20, steel = 5.0, flesh = 300 } })
end

AddCalibres()
hook.Add("Initialize", "IWP_Calibres", AddCalibres)
