# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event
use v6.d;
need JR;
need java::lang::Object;
my $jci_UserEmailEventsConfigurationInterface;

role org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationInterface {
}

class org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_UserEmailEventsConfigurationInterface;
        $jci_UserEmailEventsConfigurationInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationInterface', org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationInterface);
JR.register('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationInterface_jstatics', org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationInterface_jstatics);
#jdeclare: getEventConfigurationHashMap_0 addUserEmailEventConfiguration_1 getEventListener_3

