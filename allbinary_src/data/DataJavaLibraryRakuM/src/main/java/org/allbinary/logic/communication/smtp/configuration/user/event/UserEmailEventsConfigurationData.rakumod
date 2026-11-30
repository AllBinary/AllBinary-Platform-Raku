# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event
use v6.d;
need JR;
need java::lang::Object;
my $jci_UserEmailEventsConfigurationData;
my $jsf_UserEmailEventsConfigurationData__NAME = 'EMAIL_EVENTS_CONFIGURATION_NAME';

class org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationData is java::lang::Object {

    submethod TWEAK() { $jci_UserEmailEventsConfigurationData or org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationData.jclinit; }

    method jclinit() {
        return if $jci_UserEmailEventsConfigurationData;
        $jci_UserEmailEventsConfigurationData = True;
    }
    method jsget_NAME() is rw { $jci_UserEmailEventsConfigurationData or org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationData.jclinit; $jsf_UserEmailEventsConfigurationData__NAME }

    method initFields_UserEmailEventsConfigurationData() {
        self;
    }
    method jinit_UserEmailEventsConfigurationData_0() {
        self.jinit_Object_0();
        self.initFields_UserEmailEventsConfigurationData();
        self;
    }
}


JR.register('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationData', org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationData);

