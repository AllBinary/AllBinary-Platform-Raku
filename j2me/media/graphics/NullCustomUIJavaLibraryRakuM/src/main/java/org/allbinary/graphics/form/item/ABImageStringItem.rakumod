# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
use v6.d;
need JR;
need java::lang::Object;
my $jci_ABImageStringItem;

class org::allbinary::graphics::form::item::ABImageStringItem is java::lang::Object {

    submethod TWEAK() { $jci_ABImageStringItem or org::allbinary::graphics::form::item::ABImageStringItem.jclinit; }

    method jclinit() {
        return if $jci_ABImageStringItem;
        $jci_ABImageStringItem = True;
    }

    method initFields_ABImageStringItem() {
        self;
    }

    method jinit_ABImageStringItem_0() {
        self.jinit_Object_0();
        self.initFields_ABImageStringItem();
        self;
    }
}


JR.register('org::allbinary::graphics::form::item::ABImageStringItem', org::allbinary::graphics::form::item::ABImageStringItem);

