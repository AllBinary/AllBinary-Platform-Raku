# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::security::licensing::AbeClientInformation;
my $jci_InputAutomationClientInformation;

class org::allbinary::logic::system::security::licensing::InputAutomationClientInformation is org::allbinary::logic::system::security::licensing::AbeClientInformation {

    submethod TWEAK() { $jci_InputAutomationClientInformation or org::allbinary::logic::system::security::licensing::InputAutomationClientInformation.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationClientInformation;
        $jci_InputAutomationClientInformation = True;
        org::allbinary::logic::system::security::licensing::AbeClientInformation.jclinit;
    }

    method initFields_InputAutomationClientInformation() {
        self;
    }
    method jinit_InputAutomationClientInformation_0() {
        self.jinit_AbeClientInformation_4('InputAutomationTool', '0.0.1', 'InputAutomationTool 0.0.1', 'IA');
        self.initFields_InputAutomationClientInformation();
        self;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::InputAutomationClientInformation', org::allbinary::logic::system::security::licensing::InputAutomationClientInformation);

