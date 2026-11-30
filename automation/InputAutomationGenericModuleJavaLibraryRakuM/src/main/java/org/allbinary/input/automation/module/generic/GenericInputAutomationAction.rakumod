# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::module::InputAutomationActionInterface;
my $jci_GenericInputAutomationAction;

class org::allbinary::input::automation::module::generic::GenericInputAutomationAction is java::lang::Object does org::allbinary::input::automation::module::InputAutomationActionInterface {

    submethod TWEAK() { $jci_GenericInputAutomationAction or org::allbinary::input::automation::module::generic::GenericInputAutomationAction.jclinit; }

    method jclinit() {
        return if $jci_GenericInputAutomationAction;
        $jci_GenericInputAutomationAction = True;
    }

    method initFields_GenericInputAutomationAction() {
        self;
    }
    method jinit_GenericInputAutomationAction_0() {
        self.jinit_Object_0();
        self.initFields_GenericInputAutomationAction();
        self;
    }
    method test_0() {
    }
    method getInputRobotInterfaceArray_0() {
        return Any;
    }
}


JR.register('org::allbinary::input::automation::module::generic::GenericInputAutomationAction', org::allbinary::input::automation::module::generic::GenericInputAutomationAction);

