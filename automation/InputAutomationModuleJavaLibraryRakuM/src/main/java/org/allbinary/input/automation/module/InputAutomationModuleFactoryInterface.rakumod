# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationModuleFactoryInterface;

class org::allbinary::input::automation::module::InputAutomationModuleFactoryInterface is java::lang::Object {

    submethod TWEAK() { $jci_InputAutomationModuleFactoryInterface or org::allbinary::input::automation::module::InputAutomationModuleFactoryInterface.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationModuleFactoryInterface;
        $jci_InputAutomationModuleFactoryInterface = True;
    }

    method initFields_InputAutomationModuleFactoryInterface() {
        self;
    }

    method jinit_InputAutomationModuleFactoryInterface_0() {
        self.jinit_Object_0();
        self.initFields_InputAutomationModuleFactoryInterface();
        self;
    }
    method getName_0() {
        return Any;
    }
    method getConfigurationJPanel_0() {
        return Any;
    }
    method getHelpSet_0() {
        return Any;
    }
    method getInstance_0() {
        return Any;
    }
}


JR.register('org::allbinary::input::automation::module::InputAutomationModuleFactoryInterface', org::allbinary::input::automation::module::InputAutomationModuleFactoryInterface);

