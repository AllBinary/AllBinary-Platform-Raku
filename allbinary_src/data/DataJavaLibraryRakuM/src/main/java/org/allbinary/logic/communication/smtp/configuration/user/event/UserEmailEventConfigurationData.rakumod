# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event
use v6.d;
need JR;
need java::lang::Object;
my $jci_UserEmailEventConfigurationData;
my $jsf_UserEmailEventConfigurationData__NAME = 'EMAIL_EVENT_CONFIGURATION_NAME';
my $jsf_UserEmailEventConfigurationData__LISTENER_CLASSPATH = 'EMAIL_EVENT_CONFIGURATION_LISTENER_CLASSPATH';

class org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData is java::lang::Object {

    submethod TWEAK() { $jci_UserEmailEventConfigurationData or org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData.jclinit; }

    method jclinit() {
        return if $jci_UserEmailEventConfigurationData;
        $jci_UserEmailEventConfigurationData = True;
    }
    method jsget_NAME() is rw { $jci_UserEmailEventConfigurationData or org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData.jclinit; $jsf_UserEmailEventConfigurationData__NAME }
    method jsget_LISTENER_CLASSPATH() is rw { $jci_UserEmailEventConfigurationData or org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData.jclinit; $jsf_UserEmailEventConfigurationData__LISTENER_CLASSPATH }

    method initFields_UserEmailEventConfigurationData() {
        self;
    }
    method jinit_UserEmailEventConfigurationData_0() {
        self.jinit_Object_0();
        self.initFields_UserEmailEventConfigurationData();
        self;
    }
}


JR.register('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData', org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData);

