# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationClientInformationFactory;
my $jsf_InputAutomationClientInformationFactory__instance = Any;

class org::allbinary::logic::system::security::licensing::InputAutomationClientInformationFactory is java::lang::Object {

    submethod TWEAK() { $jci_InputAutomationClientInformationFactory or org::allbinary::logic::system::security::licensing::InputAutomationClientInformationFactory.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationClientInformationFactory;
        $jci_InputAutomationClientInformationFactory = True;
        $jsf_InputAutomationClientInformationFactory__instance = JR.c('org::allbinary::logic::system::security::licensing::InputAutomationClientInformation').new.jinit_InputAutomationClientInformation_0();
    }
    method jsget_instance() is rw { $jci_InputAutomationClientInformationFactory or org::allbinary::logic::system::security::licensing::InputAutomationClientInformationFactory.jclinit; $jsf_InputAutomationClientInformationFactory__instance }

    method initFields_InputAutomationClientInformationFactory() {
        self;
    }

    method jinit_InputAutomationClientInformationFactory_0() {
        self.jinit_Object_0();
        self.initFields_InputAutomationClientInformationFactory();
        self;
    }
    method getInstance_0() {
        $jci_InputAutomationClientInformationFactory or org::allbinary::logic::system::security::licensing::InputAutomationClientInformationFactory.jclinit;
        return $jsf_InputAutomationClientInformationFactory__instance;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::InputAutomationClientInformationFactory', org::allbinary::logic::system::security::licensing::InputAutomationClientInformationFactory);

