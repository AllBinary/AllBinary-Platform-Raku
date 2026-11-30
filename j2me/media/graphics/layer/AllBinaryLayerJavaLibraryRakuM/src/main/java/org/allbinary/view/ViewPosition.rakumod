# Generated Code Do Not Modify
# package org.allbinary.view
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::view::ViewPositionBase;
my $jci_ViewPosition;

class org::allbinary::view::ViewPosition is org::allbinary::view::ViewPositionBase {
    has $.jf_allbinaryLayer is rw = Any;

    submethod TWEAK() { $jci_ViewPosition or org::allbinary::view::ViewPosition.jclinit; }

    method jclinit() {
        return if $jci_ViewPosition;
        $jci_ViewPosition = True;
        org::allbinary::view::ViewPositionBase.jclinit;
    }

    method initFields_ViewPosition() {
        $!jf_allbinaryLayer = JR.c('org::allbinary::layer::AllBinaryLayer').jsget_NULL_ALLBINARY_LAYER;
        self;
    }
    method getInstanceD_0() {
        $jci_ViewPosition or org::allbinary::view::ViewPosition.jclinit;
        return JR.c('org::allbinary::view::ViewPosition').new.jinit_ViewPosition_3(0, 0, 0);
    }
    method jinit_ViewPosition_3($x is copy, $y is copy, $z is copy) {
        self.jinit_ViewPositionBase_3($x, $y, $z);
        self.initFields_ViewPosition();
        self;
    }
    method getX_0() {
        return $!jf_allbinaryLayer.getXP_0();
    }
    method getY_0() {
        return $!jf_allbinaryLayer.getYP_0();
    }
    method getZ_0() {
        return $!jf_allbinaryLayer.getZP_0();
    }
    method getX2_0() {
        return JR.i32(self.getX_0() + $!jf_allbinaryLayer.getWidth_0());
    }
    method getY2_0() {
        return JR.i32(self.getY_0() + $!jf_allbinaryLayer.getHeight_0());
    }
    method getZ2_0() {
        return JR.i32((JR.i64(self.getZ_0() + $!jf_allbinaryLayer.getDepth_0())));
    }
    method setAllbinaryLayer_1($allbinaryLayer is copy) {
        $!jf_allbinaryLayer = $allbinaryLayer;
    }
}


JR.register('org::allbinary::view::ViewPosition', org::allbinary::view::ViewPosition);

