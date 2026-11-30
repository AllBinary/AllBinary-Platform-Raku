# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script
use v6.d;
need JR;
need java::lang::Object;
my $jci_JTreeInterfaceFactory;
my $jsf_JTreeInterfaceFactory__instance = Any;

class org::allbinary::input::automation::actions::script::JTreeInterfaceFactory is java::lang::Object {
    has $.jf_jTreeInterface is rw = Any;

    submethod TWEAK() { $jci_JTreeInterfaceFactory or org::allbinary::input::automation::actions::script::JTreeInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_JTreeInterfaceFactory;
        $jci_JTreeInterfaceFactory = True;
        $jsf_JTreeInterfaceFactory__instance = JR.c('org::allbinary::input::automation::actions::script::JTreeInterfaceFactory').new.jinit_JTreeInterfaceFactory_0();
    }
    method jsget_instance() is rw { $jci_JTreeInterfaceFactory or org::allbinary::input::automation::actions::script::JTreeInterfaceFactory.jclinit; $jsf_JTreeInterfaceFactory__instance }

    method initFields_JTreeInterfaceFactory() {
        self;
    }

    method jinit_JTreeInterfaceFactory_0() {
        self.jinit_Object_0();
        self.initFields_JTreeInterfaceFactory();
        self;
    }
    method getInstance_0() {
        $jci_JTreeInterfaceFactory or org::allbinary::input::automation::actions::script::JTreeInterfaceFactory.jclinit;
        return $jsf_JTreeInterfaceFactory__instance;
    }
    method set_1($jTreeInterface is copy) {
        $!jf_jTreeInterface = $jTreeInterface;
    }
    method getJTreeInterface_0() {
        return $!jf_jTreeInterface;
    }
}


JR.register('org::allbinary::input::automation::actions::script::JTreeInterfaceFactory', org::allbinary::input::automation::actions::script::JTreeInterfaceFactory);

