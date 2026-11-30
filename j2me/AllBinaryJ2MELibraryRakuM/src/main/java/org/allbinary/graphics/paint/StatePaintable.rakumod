# Generated Code Do Not Modify
# package org.allbinary.graphics.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
need org::allbinary::graphics::displayable::StateControlledInterface;
my $jci_StatePaintable;

class org::allbinary::graphics::paint::StatePaintable is org::allbinary::graphics::paint::Paintable does org::allbinary::graphics::displayable::StateControlledInterface {

    submethod TWEAK() { $jci_StatePaintable or org::allbinary::graphics::paint::StatePaintable.jclinit; }

    method jclinit() {
        return if $jci_StatePaintable;
        $jci_StatePaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_StatePaintable() {
        self;
    }
    method jinit_StatePaintable_0() {
        self.jinit_Paintable_0();
        self.initFields_StatePaintable();
        self;
    }
    method setState_1($state is copy) {
    }
}


JR.register('org::allbinary::graphics::paint::StatePaintable', org::allbinary::graphics::paint::StatePaintable);

