# Generated Code Do Not Modify
# package org.allbinary.input.automation.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationConfigurationUtil;

class org::allbinary::input::automation::configuration::InputAutomationConfigurationUtil is java::lang::Object {

    submethod TWEAK() { $jci_InputAutomationConfigurationUtil or org::allbinary::input::automation::configuration::InputAutomationConfigurationUtil.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationConfigurationUtil;
        $jci_InputAutomationConfigurationUtil = True;
    }

    method initFields_InputAutomationConfigurationUtil() {
        self;
    }
    method jinit_InputAutomationConfigurationUtil_0() {
        self.jinit_Object_0();
        self.initFields_InputAutomationConfigurationUtil();
        self;
    }
    method getChangeEvent_1($inputAutomationModuleInterface is copy) {
        $jci_InputAutomationConfigurationUtil or org::allbinary::input::automation::configuration::InputAutomationConfigurationUtil.jclinit;
        my $inputAutomationModuleConfiguration = JR.c('org::allbinary::input::automation::module::configuration::InputAutomationModuleConfiguration').new.jinit_InputAutomationModuleConfiguration_1($inputAutomationModuleInterface);
        my $inputAutomationConfigurationModuleChangeEvent = JR.c('org::allbinary::input::automation::configuration::InputAutomationConfigurationModuleChangeEvent').new.jinit_InputAutomationConfigurationModuleChangeEvent_1($inputAutomationModuleConfiguration);
        return $inputAutomationConfigurationModuleChangeEvent;
    }
}


JR.register('org::allbinary::input::automation::configuration::InputAutomationConfigurationUtil', org::allbinary::input::automation::configuration::InputAutomationConfigurationUtil);

