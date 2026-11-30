# Generated Code Do Not Modify
# package org.allbinary.view
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::view::ViewPosition;
my $jci_StaticViewPosition;

class org::allbinary::view::StaticViewPosition is org::allbinary::view::ViewPosition {

    submethod TWEAK() { $jci_StaticViewPosition or org::allbinary::view::StaticViewPosition.jclinit; }

    method jclinit() {
        return if $jci_StaticViewPosition;
        $jci_StaticViewPosition = True;
        org::allbinary::view::ViewPosition.jclinit;
    }

    method initFields_StaticViewPosition() {
        self;
    }
    method jinit_StaticViewPosition_3($x is copy, $y is copy, $z is copy) {
        self.jinit_ViewPosition_3($x, $y, $z);
        self.initFields_StaticViewPosition();
        self;
    }
    method getX_0() {
        return self.getRawX_0();
    }
    method getY_0() {
        return self.getRawY_0();
    }
    method getZ_0() {
        return self.getRawZ_0();
    }
}


JR.register('org::allbinary::view::StaticViewPosition', org::allbinary::view::StaticViewPosition);

