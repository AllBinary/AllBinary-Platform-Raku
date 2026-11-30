# Generated Code Do Not Modify
# package org.allbinary.view
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::GPoint;
my $jci_ViewPositionBase;
my $jsf_ViewPositionBase__NULL_VIEW_POSITION = Any;

class org::allbinary::view::ViewPositionBase is org::allbinary::graphics::GPoint {

    submethod TWEAK() { $jci_ViewPositionBase or org::allbinary::view::ViewPositionBase.jclinit; }

    method jclinit() {
        return if $jci_ViewPositionBase;
        $jci_ViewPositionBase = True;
        org::allbinary::graphics::GPoint.jclinit;
        $jsf_ViewPositionBase__NULL_VIEW_POSITION = JR.c('org::allbinary::view::ViewPositionBase').new.jinit_ViewPositionBase_3(0, 0, 0);
    }
    method jsget_NULL_VIEW_POSITION() is rw { $jci_ViewPositionBase or org::allbinary::view::ViewPositionBase.jclinit; $jsf_ViewPositionBase__NULL_VIEW_POSITION }

    method initFields_ViewPositionBase() {
        self;
    }
    method jinit_ViewPositionBase_3($x is copy, $y is copy, $z is copy) {
        self.jinit_GPoint_3($x, $y, $z);
        self.initFields_ViewPositionBase();
        self;
    }
    method getX2_0() {
        return self.getX_0();
    }
    method getY2_0() {
        return self.getY_0();
    }
    method getZ2_0() {
        return self.getZ_0();
    }
    method setAllbinaryLayer_1($allbinaryLayer is copy) {
    }
}


JR.register('org::allbinary::view::ViewPositionBase', org::allbinary::view::ViewPositionBase);

