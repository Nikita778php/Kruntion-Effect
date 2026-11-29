newdocument(0)
mi_probdef(50, "centimeters", "axi", 0, 1, 1e-8)
mi_addmaterial("Copper", 1, 1, 0, 0, 58, 0, 0, 0, 0, 0, 0, 0, 0, 0)
mi_addmaterial("SaltWater", 1, 1, 0, 0, 0.1, 0, 0, 0, 0, 0, 0, 0, 0, 0)

mi_addcircprop("primary", 10, 1)
mi_addcircprop("secondary", -5, 1) 

mi_addnode(0, 10) mi_addnode(4, 10) mi_addnode(4, 20) mi_addnode(0, 20)
mi_addsegment(0, 10, 4, 10) mi_addsegment(4, 10, 4, 20) mi_addsegment(4, 20, 0, 20) mi_addsegment(0, 20, 0, 10)
mi_addblocklabel(2, 15) mi_selectlabel(2, 15)
mi_setblockprop("Copper", 0, 0, "primary", 0, 0, 100)
mi_clearselected()

mi_addnode(4, 10) mi_addnode(4.5, 10) mi_addnode(4.5, 20) mi_addnode(4, 20)
mi_addsegment(4, 10, 4.5, 10) mi_addsegment(4.5, 10, 4.5, 20) mi_addsegment(4.5, 20, 4, 20) mi_addsegment(4, 20, 4, 10)
mi_addblocklabel(4.25, 15) mi_selectlabel(4.25, 15)
mi_setblockprop("SaltWater", 0, 0, "<None>", 0, 0, 1)
mi_clearselected()

mi_addnode(4.5, 10) mi_addnode(8.5, 10) mi_addnode(8.5, 20) mi_addnode(4.5, 20)
mi_addsegment(4.5, 10, 8.5, 10) mi_addsegment(8.5, 10, 8.5, 20) mi_addsegment(8.5, 20, 4.5, 20) mi_addsegment(4.5, 20, 4.5, 10)
mi_addblocklabel(6.5, 15) mi_selectlabel(6.5, 15)
mi_setblockprop("Copper", 0, 0, "secondary", 0, 0, 150)
mi_clearselected()

mi_createmesh()
mi_analyze()
mi_loadsolution()
