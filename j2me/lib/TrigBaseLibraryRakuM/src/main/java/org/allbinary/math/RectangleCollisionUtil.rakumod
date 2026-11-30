# Generated Code Do Not Modify
# package org.allbinary.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_RectangleCollisionUtil;
my $jsf_RectangleCollisionUtil__instance = Any;

class org::allbinary::math::RectangleCollisionUtil is java::lang::Object {

    submethod TWEAK() { $jci_RectangleCollisionUtil or org::allbinary::math::RectangleCollisionUtil.jclinit; }

    method jclinit() {
        return if $jci_RectangleCollisionUtil;
        $jci_RectangleCollisionUtil = True;
        $jsf_RectangleCollisionUtil__instance = JR.c('org::allbinary::math::RectangleCollisionUtil').new.jinit_RectangleCollisionUtil_0();
    }
    method jsget_instance() is rw { $jci_RectangleCollisionUtil or org::allbinary::math::RectangleCollisionUtil.jclinit; $jsf_RectangleCollisionUtil__instance }

    method initFields_RectangleCollisionUtil() {
        self;
    }
    method getInstance_0() {
        $jci_RectangleCollisionUtil or org::allbinary::math::RectangleCollisionUtil.jclinit;
        return $jsf_RectangleCollisionUtil__instance;
    }
    method jinit_RectangleCollisionUtil_0() {
        self.jinit_Object_0();
        self.initFields_RectangleCollisionUtil();
        self;
    }
    method isCollision_8($rectX1 is copy, $rectY1 is copy, $rectX2 is copy, $rectY2 is copy, $rect2X1 is copy, $rect2Y1 is copy, $rect2X2 is copy, $rect2Y2 is copy) {
        if ((((($rect2X1 >= $rectX2) || ($rect2Y1 >= $rectY2)) || ($rect2X2 <= $rectX1)) || ($rect2Y2 <= $rectY1))) {
            return False;
        } else {
            return True;
        }
    }
    method isInside_6($rectX1 is copy, $rectY1 is copy, $rectX2 is copy, $rectY2 is copy, $x is copy, $y is copy) {
        if ((((($x >= $rectX2) || ($y >= $rectY2)) || ($x <= $rectX1)) || ($y <= $rectY1))) {
            return False;
        } else {
            return True;
        }
    }
}


JR.register('org::allbinary::math::RectangleCollisionUtil', org::allbinary::math::RectangleCollisionUtil);

