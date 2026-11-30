# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user
use v6.d;
need JR;
need java::lang::Object;
my $jci_UserEmailConfigurationData;
my $jsf_UserEmailConfigurationData__NAME = 'USER_EMAIL_CONFIGURATION_NAME';

class org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationData is java::lang::Object {

    submethod TWEAK() { $jci_UserEmailConfigurationData or org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationData.jclinit; }

    method jclinit() {
        return if $jci_UserEmailConfigurationData;
        $jci_UserEmailConfigurationData = True;
    }
    method jsget_NAME() is rw { $jci_UserEmailConfigurationData or org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationData.jclinit; $jsf_UserEmailConfigurationData__NAME }

    method initFields_UserEmailConfigurationData() {
        self;
    }
    method jinit_UserEmailConfigurationData_0() {
        self.jinit_Object_0();
        self.initFields_UserEmailConfigurationData();
        self;
    }
}


JR.register('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationData', org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationData);

