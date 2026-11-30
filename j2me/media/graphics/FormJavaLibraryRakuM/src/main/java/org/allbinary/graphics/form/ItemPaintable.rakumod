# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
my $jci_ItemPaintable;

class org::allbinary::graphics::form::ItemPaintable is java::lang::Object {

    submethod TWEAK() { $jci_ItemPaintable or org::allbinary::graphics::form::ItemPaintable.jclinit; }

    method jclinit() {
        return if $jci_ItemPaintable;
        $jci_ItemPaintable = True;
    }

    method initFields_ItemPaintable() {
        self;
    }

    method jinit_ItemPaintable_0() {
        self.jinit_Object_0();
        self.initFields_ItemPaintable();
        self;
    }
    method paint_4($graphics is copy, $currentIndex is copy, $x is copy, $y is copy) {
    }
}


JR.register('org::allbinary::graphics::form::ItemPaintable', org::allbinary::graphics::form::ItemPaintable);

