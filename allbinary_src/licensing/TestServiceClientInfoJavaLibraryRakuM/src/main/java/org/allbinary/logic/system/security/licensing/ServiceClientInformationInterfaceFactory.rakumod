# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_ServiceClientInformationInterfaceFactory;
my $jsf_ServiceClientInformationInterfaceFactory__instance = Any;

class org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory is java::lang::Object {

    submethod TWEAK() { $jci_ServiceClientInformationInterfaceFactory or org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_ServiceClientInformationInterfaceFactory;
        $jci_ServiceClientInformationInterfaceFactory = True;
        $jsf_ServiceClientInformationInterfaceFactory__instance = JR.c('org::allbinary::logic::system::security::licensing::TestClientInformation').new.jinit_TestClientInformation_0();
    }
    method jsget_instance() is rw { $jci_ServiceClientInformationInterfaceFactory or org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory.jclinit; $jsf_ServiceClientInformationInterfaceFactory__instance }

    method initFields_ServiceClientInformationInterfaceFactory() {
        self;
    }

    method jinit_ServiceClientInformationInterfaceFactory_0() {
        self.jinit_Object_0();
        self.initFields_ServiceClientInformationInterfaceFactory();
        self;
    }
    method getInstance_0() {
        $jci_ServiceClientInformationInterfaceFactory or org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory.jclinit;
        return $jsf_ServiceClientInformationInterfaceFactory__instance;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory', org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory);

