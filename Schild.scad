use <DIN1451Mittelschrift.ttf>
use <DIN1451Engschrift.ttf>

$fn=250;

schildSize = [600, 330];
radiusA = 14;
radiusB = radiusA+15;
radiusC = radiusB+10;

fontSize = 70;
//line1 = "Müll und Schutt";
line1 = "KI-Müll und Slop";
line2 = "abladen verboten";

module lines() {
    //font="DIN 1451 Mittelschrift";
    font="DIN 1451 Engschrift";
    vspace = 1.4;
    tm1 = textmetrics(line1, size=fontSize, font=font, halign="center");
    echo(tm1);
    tm2 = textmetrics(line2, size=fontSize, font=font, halign="center");
    
    totalHeight = tm1.size.y + tm1.position.y + fontSize*vspace;

    translate([0,-tm1.size.y - tm1.position.y + totalHeight/2]){
        text(line1, size=fontSize, font=font, halign="center");
        translate([0, -fontSize*vspace])
            text(line2, size=fontSize, font=font, halign="center");
    }
}

module schild2d(){
    difference(){
        offset(r=radiusC)
        {
            square([schildSize.x-radiusC*2, schildSize.y-radiusC*2], center=true);
        }
        difference(){
            offset(r=radiusB)
            {
                square([schildSize.x-radiusC*2, schildSize.y-radiusC*2], center=true);
            }
            offset(r=radiusA)
            {
                square([schildSize.x-radiusC*2, schildSize.y-radiusC*2], center=true);
            }
        }
        lines();
    }
}

// 2D / SVG
//schild2d();

// 3D / STL
union(){
    linear_extrude(2)
    offset(r=radiusC)
    {
        square([schildSize.x-radiusC*2, schildSize.y-radiusC*2], center=true);
    }

    linear_extrude(2.6)
        difference(){
            offset(r=radiusC)
            {
                square([schildSize.x-radiusC*2, schildSize.y-radiusC*2], center=true);
            }
            schild2d();
        }
}


