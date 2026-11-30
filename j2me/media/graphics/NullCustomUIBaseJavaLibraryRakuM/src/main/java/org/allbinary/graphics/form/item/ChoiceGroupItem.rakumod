# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
use v6.d;
need JR;
need java::lang::Object;
my $jci_ChoiceGroupItem;

class org::allbinary::graphics::form::item::ChoiceGroupItem is java::lang::Object {

    submethod TWEAK() { $jci_ChoiceGroupItem or org::allbinary::graphics::form::item::ChoiceGroupItem.jclinit; }

    method jclinit() {
        return if $jci_ChoiceGroupItem;
        $jci_ChoiceGroupItem = True;
    }

    method initFields_ChoiceGroupItem() {
        self;
    }

    method jinit_ChoiceGroupItem_0() {
        self.jinit_Object_0();
        self.initFields_ChoiceGroupItem();
        self;
    }
}


JR.register('org::allbinary::graphics::form::item::ChoiceGroupItem', org::allbinary::graphics::form::item::ChoiceGroupItem);

