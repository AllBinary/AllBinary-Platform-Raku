# Generated Code Do Not Modify
# package org.allbinary.graphics.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::PaintableInterface;
my $jci_Paintable;

class org::allbinary::graphics::paint::Paintable is java::lang::Object does org::allbinary::graphics::paint::PaintableInterface {

    submethod TWEAK() { $jci_Paintable or org::allbinary::graphics::paint::Paintable.jclinit; }

    method jclinit() {
        return if $jci_Paintable;
        $jci_Paintable = True;
    }

    method initFields_Paintable() {
        self;
    }

    method jinit_Paintable_0() {
        self.jinit_Object_0();
        self.initFields_Paintable();
        self;
    }
    method setBasicColorP_1($basicColor is copy) {
    }
    method paint_1($graphics is copy) {
    }
    method paintThreed_1($graphics is copy) {
    }
}


JR.register('org::allbinary::graphics::paint::Paintable', org::allbinary::graphics::paint::Paintable);

