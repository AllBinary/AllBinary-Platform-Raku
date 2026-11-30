# Generated Code Do Not Modify
# package org.allbinary.graphics.paint
use v6.d;
need JR;
need java::lang::Object;
my $jci_PaintableFactory;

class org::allbinary::graphics::paint::PaintableFactory is java::lang::Object {

    submethod TWEAK() { $jci_PaintableFactory or org::allbinary::graphics::paint::PaintableFactory.jclinit; }

    method jclinit() {
        return if $jci_PaintableFactory;
        $jci_PaintableFactory = True;
    }

    method initFields_PaintableFactory() {
        self;
    }

    method jinit_PaintableFactory_0() {
        self.jinit_Object_0();
        self.initFields_PaintableFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
    }
}


JR.register('org::allbinary::graphics::paint::PaintableFactory', org::allbinary::graphics::paint::PaintableFactory);

