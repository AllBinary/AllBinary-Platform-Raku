# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing.registration
use v6.d;
need JR;
need java::lang::Object;
my $jci_RegistrationConfiguration;
my $jsf_RegistrationConfiguration__SINGLETON = Any;

class org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration is java::lang::Object {
    has $.jf_registrationCode is rw = Any;
    has $.jf_NAME is rw = Any;

    submethod TWEAK() { $jci_RegistrationConfiguration or org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration.jclinit; }

    method jclinit() {
        return if $jci_RegistrationConfiguration;
        $jci_RegistrationConfiguration = True;
        $jsf_RegistrationConfiguration__SINGLETON = JR.c('org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration').new.jinit_RegistrationConfiguration_0();
    }
    method jsget_SINGLETON() is rw { $jci_RegistrationConfiguration or org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration.jclinit; $jsf_RegistrationConfiguration__SINGLETON }

    method initFields_RegistrationConfiguration() {
        $!jf_registrationCode = 'No Registration Code';
        $!jf_NAME = 'registrationid';
        self;
    }
    method jinit_RegistrationConfiguration_0() {
        self.jinit_Object_0();
        self.initFields_RegistrationConfiguration();
        self;
    }
    method getInstance_0() {
        $jci_RegistrationConfiguration or org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration.jclinit;
        return $jsf_RegistrationConfiguration__SINGLETON;
    }
    method read_0() {
    }
    method write_0() {
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Registration Code: ').append_1(self.getRegistrationCode_0()).toString_0();
    }
    method setRegistrationCode_1($registrationCode is copy) {
        $!jf_registrationCode = $registrationCode;
    }
    method getRegistrationCode_0() {
        return $!jf_registrationCode;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration', org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration);

