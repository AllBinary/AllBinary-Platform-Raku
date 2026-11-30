# Generated Code Do Not Modify
# package org.allbinary.input.automation.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationConfigurationModuleChangeEvent;

class org::allbinary::input::automation::configuration::InputAutomationConfigurationModuleChangeEvent is java::lang::Object {
    has $.jf_inputAutomationModuleConfiguration is rw = Any;

    submethod TWEAK() { $jci_InputAutomationConfigurationModuleChangeEvent or org::allbinary::input::automation::configuration::InputAutomationConfigurationModuleChangeEvent.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationConfigurationModuleChangeEvent;
        $jci_InputAutomationConfigurationModuleChangeEvent = True;
    }

    method initFields_InputAutomationConfigurationModuleChangeEvent() {
        self;
    }
    method jinit_InputAutomationConfigurationModuleChangeEvent_1($inputAutomationModuleConfiguration is copy) {
        self.jinit_Object_0();
        self.initFields_InputAutomationConfigurationModuleChangeEvent();
        self.setInputAutomationModuleConfiguration_1($inputAutomationModuleConfiguration);
        self;
    }
    method getInputAutomationModuleConfiguration_0() {
        return $!jf_inputAutomationModuleConfiguration;
    }
    method setInputAutomationModuleConfiguration_1($inputAutomationModuleConfiguration is copy) {
        $!jf_inputAutomationModuleConfiguration = $inputAutomationModuleConfiguration;
    }
}


JR.register('org::allbinary::input::automation::configuration::InputAutomationConfigurationModuleChangeEvent', org::allbinary::input::automation::configuration::InputAutomationConfigurationModuleChangeEvent);

