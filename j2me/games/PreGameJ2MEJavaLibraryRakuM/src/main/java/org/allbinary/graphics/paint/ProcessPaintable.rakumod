# Generated Code Do Not Modify
# package org.allbinary.graphics.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
my $jci_ProcessPaintable;

class org::allbinary::graphics::paint::ProcessPaintable is org::allbinary::graphics::paint::Paintable {

    submethod TWEAK() { $jci_ProcessPaintable or org::allbinary::graphics::paint::ProcessPaintable.jclinit; }

    method jclinit() {
        return if $jci_ProcessPaintable;
        $jci_ProcessPaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_ProcessPaintable() {
        self;
    }

    method jinit_ProcessPaintable_0() {
        self.jinit_Paintable_0();
        self.initFields_ProcessPaintable();
        self;
    }
    method process_0() {
    }
}


JR.register('org::allbinary::graphics::paint::ProcessPaintable', org::allbinary::graphics::paint::ProcessPaintable);

