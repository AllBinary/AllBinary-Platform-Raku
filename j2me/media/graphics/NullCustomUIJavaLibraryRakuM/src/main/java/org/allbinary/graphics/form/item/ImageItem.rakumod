# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageItem;

class org::allbinary::graphics::form::item::ImageItem is java::lang::Object {

    submethod TWEAK() { $jci_ImageItem or org::allbinary::graphics::form::item::ImageItem.jclinit; }

    method jclinit() {
        return if $jci_ImageItem;
        $jci_ImageItem = True;
    }

    method initFields_ImageItem() {
        self;
    }

    method jinit_ImageItem_0() {
        self.jinit_Object_0();
        self.initFields_ImageItem();
        self;
    }
}


JR.register('org::allbinary::graphics::form::item::ImageItem', org::allbinary::graphics::form::item::ImageItem);

