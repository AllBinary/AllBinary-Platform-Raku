# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
use v6.d;
need JR;
need java::lang::Object;
my $jci_NewInputAutomationModulesData;
my $jsf_NewInputAutomationModulesData__NAME = 'NEW_INPUT_AUTOMATION_MODULES';

class org::allbinary::input::automation::module::NewInputAutomationModulesData is java::lang::Object {

    submethod TWEAK() { $jci_NewInputAutomationModulesData or org::allbinary::input::automation::module::NewInputAutomationModulesData.jclinit; }

    method jclinit() {
        return if $jci_NewInputAutomationModulesData;
        $jci_NewInputAutomationModulesData = True;
    }
    method jsget_NAME() is rw { $jci_NewInputAutomationModulesData or org::allbinary::input::automation::module::NewInputAutomationModulesData.jclinit; $jsf_NewInputAutomationModulesData__NAME }

    method initFields_NewInputAutomationModulesData() {
        self;
    }
    method jinit_NewInputAutomationModulesData_0() {
        self.jinit_Object_0();
        self.initFields_NewInputAutomationModulesData();
        self;
    }
}


JR.register('org::allbinary::input::automation::module::NewInputAutomationModulesData', org::allbinary::input::automation::module::NewInputAutomationModulesData);

