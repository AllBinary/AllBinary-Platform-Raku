# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
my $jci_FormType;

class org::allbinary::graphics::form::FormType is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_FormType or org::allbinary::graphics::form::FormType.jclinit; }

    method jclinit() {
        return if $jci_FormType;
        $jci_FormType = True;
    }

    method initFields_FormType() {
        self;
    }
    method jinit_FormType_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_FormType();
        $!jf_name = $name;
        self;
    }
    method toString_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::graphics::form::FormType', org::allbinary::graphics::form::FormType);

