# Generated Code Do Not Modify
# package org.allbinary.input.automation
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationData;
my $jsf_InputAutomationData__NAME = 'INPUT_AUTOMATION';
my $jsf_InputAutomationData__INSTALLATION = 'INPUT_AUTOMATION_INSTALLATION';

class org::allbinary::input::automation::InputAutomationData is java::lang::Object {

    submethod TWEAK() { $jci_InputAutomationData or org::allbinary::input::automation::InputAutomationData.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationData;
        $jci_InputAutomationData = True;
    }
    method jsget_NAME() is rw { $jci_InputAutomationData or org::allbinary::input::automation::InputAutomationData.jclinit; $jsf_InputAutomationData__NAME }
    method jsget_INSTALLATION() is rw { $jci_InputAutomationData or org::allbinary::input::automation::InputAutomationData.jclinit; $jsf_InputAutomationData__INSTALLATION }

    method initFields_InputAutomationData() {
        self;
    }
    method jinit_InputAutomationData_0() {
        self.jinit_Object_0();
        self.initFields_InputAutomationData();
        self;
    }
}


JR.register('org::allbinary::input::automation::InputAutomationData', org::allbinary::input::automation::InputAutomationData);

