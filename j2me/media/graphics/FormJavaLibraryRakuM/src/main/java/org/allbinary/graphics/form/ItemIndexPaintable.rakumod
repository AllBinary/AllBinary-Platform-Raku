# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
my $jci_ItemIndexPaintable;
my $jsf_ItemIndexPaintable__instance = Any;

class org::allbinary::graphics::form::ItemIndexPaintable is java::lang::Object {

    submethod TWEAK() { $jci_ItemIndexPaintable or org::allbinary::graphics::form::ItemIndexPaintable.jclinit; }

    method jclinit() {
        return if $jci_ItemIndexPaintable;
        $jci_ItemIndexPaintable = True;
        $jsf_ItemIndexPaintable__instance = JR.c('org::allbinary::graphics::form::ItemIndexPaintable').new.jinit_ItemIndexPaintable_0();
    }
    method jsget_instance() is rw { $jci_ItemIndexPaintable or org::allbinary::graphics::form::ItemIndexPaintable.jclinit; $jsf_ItemIndexPaintable__instance }

    method initFields_ItemIndexPaintable() {
        self;
    }

    method jinit_ItemIndexPaintable_0() {
        self.jinit_Object_0();
        self.initFields_ItemIndexPaintable();
        self;
    }
    method getInstance_0() {
        $jci_ItemIndexPaintable or org::allbinary::graphics::form::ItemIndexPaintable.jclinit;
        return $jsf_ItemIndexPaintable__instance;
    }
    method paint_5($graphics is copy, $index is copy, $item is copy, $dx is copy, $dy is copy) {
        return 0;
    }
}


JR.register('org::allbinary::graphics::form::ItemIndexPaintable', org::allbinary::graphics::form::ItemIndexPaintable);

