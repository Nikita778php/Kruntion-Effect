newdocument(0)
mi_probdef(1000, "centimeters", "axi", 0, 1, 1e-8)
mi_addmaterial("Air", 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
mi_addmaterial("Copper", 1, 1, 0, 0, 58, 0, 0, 0, 0, 0, 0, 0, 0)
mi_addmaterial("Plasma", 1, 1, 0, 0, 0.05, 0, 0, 0, 0, 0, 0, 0, 0)
mi_addmaterial("SaltWater", 1, 1, 0, 0, 0.1, 0, 0, 0, 0, 0, 0, 0, 0)
mi_addmaterial("Ferrite", 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
mi_addcircprop("primary", 10, 1)
mi_addcircprop("secondary", 0, 1)
mi_drawrectangle(0, 10, 2, 20)
mi_drawrectangle(2, 10, 6, 20)
mi_drawrectangle(6, 10, 7, 20)
mi_drawrectangle(7, 10, 11, 20)
mi_drawrectangle(0, 7, 13, 9)
mi_drawrectangle(0, 21, 13, 23)
mi_drawrectangle(11.5, 9, 13, 21)
function add_lbl(x, y, mat, circ, turns)
mi_addblocklabel(x, y)
mi_selectlabel(x, y)
mi_setblockprop(mat, 0, 0, circ, 0, 0, turns)
mi_clearselected()
end
add_lbl(1, 15, "Plasma", "", 1)
add_lbl(4, 15, "Copper", "primary", 100)
add_lbl(6.5, 15, "SaltWater", "", 1)
add_lbl(9, 15, "Copper", "secondary", 150)
add_lbl(6, 8, "Ferrite", "", 1)
add_lbl(6, 22, "Ferrite", "", 1)
add_lbl(12.2, 15, "Ferrite", "", 1)
add_lbl(5, 9.5, "Air", "", 1)
add_lbl(20, 15, "Air", "", 1)
mi_makeABC(7, 30, 0, 15, 0)
mi_saveas("kruntion_v2.fem")
mi_analyze(1)
mi_loadsolution()
i1, v1_oc, f1 = mo_getcircuitproperties("primary")
i2, v2_oc, f2 = mo_getcircuitproperties("secondary")
mo_close()
mi_modifycircprop("primary", 1, 0)
mi_modifycircprop("secondary", 1, 1)
mi_analyze(1)
mi_loadsolution()
i1_t, v1_sc, f1_t = mo_getcircuitproperties("primary")
i2_t, v2_sc, f2_t = mo_getcircuitproperties("secondary")
mo_close()
best_eff = 0
best_R = 0
for r = 1, 150, 1 do
I2_f = -v2_oc / (re(v2_sc) + r)
V1_f = v1_oc + v1_sc * I2_f
P_in = re(V1_f * conj(10)) / 2
P_load = (abs(I2_f)^2 * r) / 2
eff = (P_load / P_in) * 100
if eff > best_eff then
best_eff = eff
best_R = r
end
end
I2_opt = -v2_oc / (re(v2_sc) + best_R)
mi_modifycircprop("primary", 1, 10)
mi_modifycircprop("secondary", 1, I2_opt)
mi_analyze(1)
mi_loadsolution()
print("MAX Efficiency =", best_eff, "% at R_load =", best_R, "Ohm")
