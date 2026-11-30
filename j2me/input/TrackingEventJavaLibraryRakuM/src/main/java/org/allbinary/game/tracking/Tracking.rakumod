# Generated Code Do Not Modify
# package org.allbinary.game.tracking
use v6.d;
need JR;
need java::lang::Object;
my $jci_Tracking;

class org::allbinary::game::tracking::Tracking is java::lang::Object {

    submethod TWEAK() { $jci_Tracking or org::allbinary::game::tracking::Tracking.jclinit; }

    method jclinit() {
        return if $jci_Tracking;
        $jci_Tracking = True;
    }

    method initFields_Tracking() {
        self;
    }
    method jinit_Tracking_0() {
        self.jinit_Object_0();
        self.initFields_Tracking();
        self;
    }
    method paint_1($graphics is copy) {
    }
}


JR.register('org::allbinary::game::tracking::Tracking', org::allbinary::game::tracking::Tracking);

