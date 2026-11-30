# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user
use v6.d;
need JR;
need java::lang::Object;
my $jci_UserEmailConfigurationInterface;

role org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationInterface {
}

class org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_UserEmailConfigurationInterface;
        $jci_UserEmailConfigurationInterface = True;
    }
    
    
}


JR.register('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationInterface', org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationInterface);
JR.register('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationInterface_jstatics', org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationInterface_jstatics);
#jdeclare: getUserEmailEventsConfigurationInterface_0 setUserEmailEventsConfigurationInterface_1

