-- Restrained motion: ease-out, no overshoot.
hl.config({ animations = { enabled = true } })

hl.curve("eclipseOut", { type = "bezier", points = { { 0.16, 1 }, { 0.3, 1 } } })
hl.curve("eclipseIn", { type = "bezier", points = { { 0.5, 0 }, { 0.75, 0 } } })

hl.animation({ leaf = "windows", enabled = true, speed = 3.5, bezier = "eclipseOut" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 3.5, bezier = "eclipseOut", style = "popin 92%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2, bezier = "eclipseIn", style = "popin 92%" })
hl.animation({ leaf = "border", enabled = true, speed = 4, bezier = "eclipseOut" })
hl.animation({ leaf = "fade", enabled = true, speed = 2.5, bezier = "eclipseOut" })
hl.animation({ leaf = "layers", enabled = true, speed = 2.5, bezier = "eclipseOut", style = "fade" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3.5, bezier = "eclipseOut", style = "slidefade 15%" })
