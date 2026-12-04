-- 定义焦点和顶点
z.F1 = point(-3, 0)
z.F2 = point(3, 0)
z.A = point(2, 0)
-- 定义双曲线
CO.hy = conic(HY_bifocal(z.F1, z.F2, z.A))
PA.cura = CO.hy:points(-3, 3, 100)
PA.curb = CO.hy:points(-3, 3, 100, "swap")
z.K = CO.hy.K -- 双曲线准线与主轴的交点
L.dir = CO.hy.directrix
z.u, z.v = L.dir:get()
L.XY, L.MN = CO.hy:asymptotes()
z.x, z.y = L.XY:get()
z.m, z.n = L.MN:get()
z.G = point(1.6, 4)
C.F_1 = circle(through(z.F1, 4))
z.t = C.F_1.through
C.G = circle(z.G, z.F2)
z.I, z.J = intersection(C.F_1, C.G)
L.IF2 = line(z.I, z.F2)
L.mid = L.IF2:mediator()
z.a, z.b = L.mid:get()
L.F1I = line(z.F1, z.I)
_, z.S = intersection(L.F1I, CO.hy, { near = z.I })
L.JF1 = line(z.J, z.F1)
z.R, z.W = intersection(L.JF1, CO.hy, { near = z.J })
