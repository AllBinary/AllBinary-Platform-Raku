# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::GPoint;
my $jci_CustomGPoint;
my $jsf_CustomGPoint__NULL_CUSTOM_POINT = Any;

class org::allbinary::graphics::CustomGPoint is org::allbinary::graphics::GPoint {
    has $.jf_cx is rw = 0;
    has $.jf_cy is rw = 0;
    has $.jf_cz is rw = 0;

    submethod TWEAK() { $jci_CustomGPoint or org::allbinary::graphics::CustomGPoint.jclinit; }

    method jclinit() {
        return if $jci_CustomGPoint;
        $jci_CustomGPoint = True;
        org::allbinary::graphics::GPoint.jclinit;
        $jsf_CustomGPoint__NULL_CUSTOM_POINT = JR.c('org::allbinary::graphics::CustomGPoint').new.jinit_CustomGPoint_3(0, 0, 0);
    }
    method jsget_NULL_CUSTOM_POINT() is rw { $jci_CustomGPoint or org::allbinary::graphics::CustomGPoint.jclinit; $jsf_CustomGPoint__NULL_CUSTOM_POINT }

    method initFields_CustomGPoint() {
        self;
    }
    method getInstance_1($point is copy) {
        $jci_CustomGPoint or org::allbinary::graphics::CustomGPoint.jclinit;
        return JR.c('org::allbinary::graphics::CustomGPoint').new.jinit_CustomGPoint_3($point.getX_0(), $point.getY_0(), $point.getZ_0());
    }
    method getInstance3_2($x is copy, $y is copy) {
        $jci_CustomGPoint or org::allbinary::graphics::CustomGPoint.jclinit;
        return JR.c('org::allbinary::graphics::CustomGPoint').new.jinit_CustomGPoint_3($x, $y, 3);
    }
    method jinit_CustomGPoint_3($x is copy, $y is copy, $z is copy) {
        self.jinit_GPoint_3($x, $y, $z);
        self.initFields_CustomGPoint();
        self;
    }
    method setX_1($x is copy) {
        $!jf_cx = $x;
    }
    method getX_0() {
        return $!jf_cx;
    }
    method setY_1($y is copy) {
        $!jf_cy = $y;
    }
    method getY_0() {
        return $!jf_cy;
    }
    method setZ_1($z is copy) {
        $!jf_cz = $z;
    }
    method getZ_0() {
        return $!jf_cz;
    }
}


JR.register('org::allbinary::graphics::CustomGPoint', org::allbinary::graphics::CustomGPoint);

