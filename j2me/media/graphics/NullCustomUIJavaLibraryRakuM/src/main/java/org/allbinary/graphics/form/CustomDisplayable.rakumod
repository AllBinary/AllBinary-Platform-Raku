# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
my $jci_CustomDisplayable;

class org::allbinary::graphics::form::CustomDisplayable is java::lang::Object {

    submethod TWEAK() { $jci_CustomDisplayable or org::allbinary::graphics::form::CustomDisplayable.jclinit; }

    method jclinit() {
        return if $jci_CustomDisplayable;
        $jci_CustomDisplayable = True;
    }

    method initFields_CustomDisplayable() {
        self;
    }

    method jinit_CustomDisplayable_0() {
        self.jinit_Object_0();
        self.initFields_CustomDisplayable();
        self;
    }
    method setTitle_1($title is copy) {
    }
}


JR.register('org::allbinary::graphics::form::CustomDisplayable', org::allbinary::graphics::form::CustomDisplayable);

