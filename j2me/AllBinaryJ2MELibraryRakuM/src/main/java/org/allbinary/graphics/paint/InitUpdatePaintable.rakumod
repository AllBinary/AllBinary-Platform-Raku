# Generated Code Do Not Modify
# package org.allbinary.graphics.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
need org::allbinary::graphics::paint::InitUpdatePaintableInterface;
my $jci_InitUpdatePaintable;

class org::allbinary::graphics::paint::InitUpdatePaintable is org::allbinary::graphics::paint::Paintable does org::allbinary::graphics::paint::InitUpdatePaintableInterface {

    submethod TWEAK() { $jci_InitUpdatePaintable or org::allbinary::graphics::paint::InitUpdatePaintable.jclinit; }

    method jclinit() {
        return if $jci_InitUpdatePaintable;
        $jci_InitUpdatePaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_InitUpdatePaintable() {
        self;
    }
    method jinit_InitUpdatePaintable_0() {
        self.jinit_Paintable_0();
        self.initFields_InitUpdatePaintable();
        self;
    }
    method init_0() {
    }
    method update_0() {
    }
}


JR.register('org::allbinary::graphics::paint::InitUpdatePaintable', org::allbinary::graphics::paint::InitUpdatePaintable);

