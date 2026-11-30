# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationModulesData;
my $jsf_InputAutomationModulesData__NAME = 'INPUT_AUTOMATION_MODULES';

class org::allbinary::input::automation::module::InputAutomationModulesData is java::lang::Object {

    submethod TWEAK() { $jci_InputAutomationModulesData or org::allbinary::input::automation::module::InputAutomationModulesData.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationModulesData;
        $jci_InputAutomationModulesData = True;
    }
    method jsget_NAME() is rw { $jci_InputAutomationModulesData or org::allbinary::input::automation::module::InputAutomationModulesData.jclinit; $jsf_InputAutomationModulesData__NAME }

    method initFields_InputAutomationModulesData() {
        self;
    }
    method jinit_InputAutomationModulesData_0() {
        self.jinit_Object_0();
        self.initFields_InputAutomationModulesData();
        self;
    }
}


JR.register('org::allbinary::input::automation::module::InputAutomationModulesData', org::allbinary::input::automation::module::InputAutomationModulesData);

