diameter = 24;
rounding = 0.6;
depth = 0.6;
$fn = 32;

r = diameter/2 - rounding;
face = r/sqrt(3) + rounding;
angle = acos(1/sqrt(3));
labels = [[115, 4, 56, 66], [156, 230, 237, 155]];

difference() {
    hull()
        for (axis = [[1,0,0], [0,1,0], [0,0,1]], s = [-1,1])
            translate(s*r*axis) sphere(rounding);

    for (side = [0:1], i = [0:3])
        rotate([angle + 180*side, 0, 45 + 90*i])
            translate([0,0,face-depth])
                linear_extrude(depth + 0.1)
                    text(str(labels[side][i]), size=3.4,
                         font="Liberation Sans:style=Bold",
                         halign="center", valign="center");
}