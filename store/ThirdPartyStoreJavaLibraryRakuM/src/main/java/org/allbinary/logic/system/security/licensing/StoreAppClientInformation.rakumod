# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::security::licensing::AbeClientInformation;
need org::allbinary::thirdparty::store::LongArrayIdentifierInterface;
my $jci_StoreAppClientInformation;

class org::allbinary::logic::system::security::licensing::StoreAppClientInformation is org::allbinary::logic::system::security::licensing::AbeClientInformation does org::allbinary::thirdparty::store::LongArrayIdentifierInterface {
    has $.jf_longArrayIdentifier is rw = Any;

    submethod TWEAK() { $jci_StoreAppClientInformation or org::allbinary::logic::system::security::licensing::StoreAppClientInformation.jclinit; }

    method jclinit() {
        return if $jci_StoreAppClientInformation;
        $jci_StoreAppClientInformation = True;
        org::allbinary::logic::system::security::licensing::AbeClientInformation.jclinit;
    }

    method initFields_StoreAppClientInformation() {
        self;
    }
    method jinit_StoreAppClientInformation_5($name is copy, $version is copy, $specialName is copy, $shortName is copy, $longArrayIdentifier is copy) {
        self.jinit_AbeClientInformation_4($name, $version, $specialName, $shortName);
        self.initFields_StoreAppClientInformation();
        $!jf_longArrayIdentifier = $longArrayIdentifier;
        self;
    }
    method getLongArrayIdentifier_0() {
        return $!jf_longArrayIdentifier;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::StoreAppClientInformation', org::allbinary::logic::system::security::licensing::StoreAppClientInformation);

