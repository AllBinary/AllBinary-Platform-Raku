# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_UserConfigurationData;
my $jsf_UserConfigurationData__NAME = 'USER_CONFIGURATION_NAME';
my $jsf_UserConfigurationData__UNCRYPTED_EXTENSION = Any;
my $jsf_UserConfigurationData__ENCRYPTED_EXTENSION = Any;

class org::allbinary::business::user::modules::configuration::UserConfigurationData is java::lang::Object {

    submethod TWEAK() { $jci_UserConfigurationData or org::allbinary::business::user::modules::configuration::UserConfigurationData.jclinit; }

    method jclinit() {
        return if $jci_UserConfigurationData;
        $jci_UserConfigurationData = True;
        $jsf_UserConfigurationData__UNCRYPTED_EXTENSION = JR.c('org::allbinary::logic::io::file::CommonDataFileStrings').getInstance_0().jf_UNCRYPTED_EXTENSION;
        $jsf_UserConfigurationData__ENCRYPTED_EXTENSION = JR.c('org::allbinary::logic::io::file::CommonDataFileStrings').getInstance_0().jf_ENCRYPTED_EXTENSION;
    }
    method jsget_NAME() is rw { $jci_UserConfigurationData or org::allbinary::business::user::modules::configuration::UserConfigurationData.jclinit; $jsf_UserConfigurationData__NAME }
    method jsget_UNCRYPTED_EXTENSION() is rw { $jci_UserConfigurationData or org::allbinary::business::user::modules::configuration::UserConfigurationData.jclinit; $jsf_UserConfigurationData__UNCRYPTED_EXTENSION }
    method jsget_ENCRYPTED_EXTENSION() is rw { $jci_UserConfigurationData or org::allbinary::business::user::modules::configuration::UserConfigurationData.jclinit; $jsf_UserConfigurationData__ENCRYPTED_EXTENSION }

    method initFields_UserConfigurationData() {
        self;
    }
    method jinit_UserConfigurationData_0() {
        self.jinit_Object_0();
        self.initFields_UserConfigurationData();
        self;
    }
}


JR.register('org::allbinary::business::user::modules::configuration::UserConfigurationData', org::allbinary::business::user::modules::configuration::UserConfigurationData);

