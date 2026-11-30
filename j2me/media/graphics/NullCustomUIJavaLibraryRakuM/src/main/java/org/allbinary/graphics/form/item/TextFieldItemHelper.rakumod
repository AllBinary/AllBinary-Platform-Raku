# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
use v6.d;
need JR;
need java::lang::Object;
my $jci_TextFieldItemHelper;

class org::allbinary::graphics::form::item::TextFieldItemHelper is java::lang::Object {

    submethod TWEAK() { $jci_TextFieldItemHelper or org::allbinary::graphics::form::item::TextFieldItemHelper.jclinit; }

    method jclinit() {
        return if $jci_TextFieldItemHelper;
        $jci_TextFieldItemHelper = True;
    }

    method initFields_TextFieldItemHelper() {
        self;
    }

    method jinit_TextFieldItemHelper_0() {
        self.jinit_Object_0();
        self.initFields_TextFieldItemHelper();
        self;
    }
}


JR.register('org::allbinary::graphics::form::item::TextFieldItemHelper', org::allbinary::graphics::form::item::TextFieldItemHelper);

