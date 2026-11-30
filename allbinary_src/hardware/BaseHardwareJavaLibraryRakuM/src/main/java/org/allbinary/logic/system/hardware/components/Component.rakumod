# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components
use v6.d;
need JR;
need java::lang::Object;
my $jci_Component;

class org::allbinary::logic::system::hardware::components::Component is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_Component or org::allbinary::logic::system::hardware::components::Component.jclinit; }

    method jclinit() {
        return if $jci_Component;
        $jci_Component = True;
    }

    method initFields_Component() {
        self;
    }
    method jinit_Component_1($componentName is copy) {
        self.jinit_Object_0();
        self.initFields_Component();
        $!jf_name = $componentName;
        self;
    }
    method toString_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::logic::system::hardware::components::Component', org::allbinary::logic::system::hardware::components::Component);

