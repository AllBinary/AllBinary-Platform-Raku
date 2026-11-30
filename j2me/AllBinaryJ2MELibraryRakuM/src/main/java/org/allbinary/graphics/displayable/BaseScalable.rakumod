# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::displayable::ScalableListener;
my $jci_BaseScalable;

class org::allbinary::graphics::displayable::BaseScalable is java::lang::Object does org::allbinary::graphics::displayable::ScalableListener {

    submethod TWEAK() { $jci_BaseScalable or org::allbinary::graphics::displayable::BaseScalable.jclinit; }

    method jclinit() {
        return if $jci_BaseScalable;
        $jci_BaseScalable = True;
    }

    method initFields_BaseScalable() {
        self;
    }

    method jinit_BaseScalable_0() {
        self.jinit_Object_0();
        self.initFields_BaseScalable();
        self;
    }
    method getRatio_1($ratio is copy) {
        return 1.0e0;
    }
    method getLeft_1($xOffset is copy) {
        return JR.i32(-1);
    }
    method getTop_1($yOffset is copy) {
        return JR.i32(-1);
    }
    method scale_1($ratio is copy) {
    }
}


JR.register('org::allbinary::graphics::displayable::BaseScalable', org::allbinary::graphics::displayable::BaseScalable);

