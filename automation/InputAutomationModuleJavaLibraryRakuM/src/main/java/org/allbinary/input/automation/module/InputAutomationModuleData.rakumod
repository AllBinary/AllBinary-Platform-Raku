# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationModuleData;
my $jsf_InputAutomationModuleData__NAME = 'INPUT_AUTOMATION_MODULE';
my $jsf_InputAutomationModuleData__MODULE_NAME_END = ' Module';

class org::allbinary::input::automation::module::InputAutomationModuleData is java::lang::Object {

    submethod TWEAK() { $jci_InputAutomationModuleData or org::allbinary::input::automation::module::InputAutomationModuleData.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationModuleData;
        $jci_InputAutomationModuleData = True;
    }
    method jsget_NAME() is rw { $jci_InputAutomationModuleData or org::allbinary::input::automation::module::InputAutomationModuleData.jclinit; $jsf_InputAutomationModuleData__NAME }
    method jsget_MODULE_NAME_END() is rw { $jci_InputAutomationModuleData or org::allbinary::input::automation::module::InputAutomationModuleData.jclinit; $jsf_InputAutomationModuleData__MODULE_NAME_END }

    method initFields_InputAutomationModuleData() {
        self;
    }
    method jinit_InputAutomationModuleData_0() {
        self.jinit_Object_0();
        self.initFields_InputAutomationModuleData();
        self;
    }
}


JR.register('org::allbinary::input::automation::module::InputAutomationModuleData', org::allbinary::input::automation::module::InputAutomationModuleData);

