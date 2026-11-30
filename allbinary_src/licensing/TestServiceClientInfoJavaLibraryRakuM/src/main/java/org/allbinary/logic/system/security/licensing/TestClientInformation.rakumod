# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::security::licensing::AbeClientInformation;
my $jci_TestClientInformation;

class org::allbinary::logic::system::security::licensing::TestClientInformation is org::allbinary::logic::system::security::licensing::AbeClientInformation {

    submethod TWEAK() { $jci_TestClientInformation or org::allbinary::logic::system::security::licensing::TestClientInformation.jclinit; }

    method jclinit() {
        return if $jci_TestClientInformation;
        $jci_TestClientInformation = True;
        org::allbinary::logic::system::security::licensing::AbeClientInformation.jclinit;
    }

    method initFields_TestClientInformation() {
        self;
    }
    method jinit_TestClientInformation_0() {
        self.jinit_AbeClientInformation_4('Test App Name', '0.0.1', 'Test App Name 0.0.1', 'TA');
        self.initFields_TestClientInformation();
        self;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::TestClientInformation', org::allbinary::logic::system::security::licensing::TestClientInformation);

