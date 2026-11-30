# Generated Code Do Not Modify
# package org.allbinary.collision
use v6.d;
need JR;
need java::lang::Object;
my $jci_RectangleCollisionUtil;

class org::allbinary::collision::RectangleCollisionUtil is java::lang::Object {

    submethod TWEAK() { $jci_RectangleCollisionUtil or org::allbinary::collision::RectangleCollisionUtil.jclinit; }

    method jclinit() {
        return if $jci_RectangleCollisionUtil;
        $jci_RectangleCollisionUtil = True;
    }

    method initFields_RectangleCollisionUtil() {
        self;
    }
    method jinit_RectangleCollisionUtil_0() {
        self.jinit_Object_0();
        self.initFields_RectangleCollisionUtil();
        self;
    }
    multi method isCollision_2($rectangle is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::collision::Rectangle')) }, $point is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::graphics::GPoint')) }) {
        $jci_RectangleCollisionUtil or org::allbinary::collision::RectangleCollisionUtil.jclinit;
        if ((((($point.getX_0() > (JR.i32($rectangle.jf_x + $rectangle.getWidth_0()))) || ($point.getY_0() > (JR.i32($rectangle.jf_y + $rectangle.getHeight_0())))) || ($point.getX_0() < $rectangle.jf_x)) || ($point.getY_0() < $rectangle.jf_y))) {
            return False;
        } else {
            return True;
        }
    }
    multi method isCollision_2($rectangle1 is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::collision::Rectangle')) }, $rectangle2 is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::collision::Rectangle')) }) {
        $jci_RectangleCollisionUtil or org::allbinary::collision::RectangleCollisionUtil.jclinit;
        return JR.c('org::allbinary::collision::RectangleCollisionUtil').isCollision_8($rectangle1.jf_x, $rectangle1.jf_y, JR.i32($rectangle1.jf_x + $rectangle1.jf_width), JR.i32($rectangle1.jf_y + $rectangle1.jf_height), $rectangle2.jf_x, $rectangle2.jf_y, JR.i32($rectangle2.jf_x + $rectangle2.jf_width), JR.i32($rectangle2.jf_y + $rectangle2.jf_height));
    }
    method isCollision_8($rectX1 is copy, $rectY1 is copy, $rectX2 is copy, $rectY2 is copy, $rect2X1 is copy, $rect2Y1 is copy, $rect2X2 is copy, $rect2Y2 is copy) {
        $jci_RectangleCollisionUtil or org::allbinary::collision::RectangleCollisionUtil.jclinit;
        if ((((($rect2X1 >= $rectX2) || ($rect2Y1 >= $rectY2)) || ($rect2X2 <= $rectX1)) || ($rect2Y2 <= $rectY1))) {
            return False;
        } else {
            return True;
        }
    }
}


JR.register('org::allbinary::collision::RectangleCollisionUtil', org::allbinary::collision::RectangleCollisionUtil);

