# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event
use v6.d;
need JR;
need java::lang::Object;
need java::util::EventListener;
my $jci_UserEmailEventListenerInterface;

role org::allbinary::logic::communication::smtp::event::UserEmailEventListenerInterface does java::util::EventListener {
}

class org::allbinary::logic::communication::smtp::event::UserEmailEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_UserEmailEventListenerInterface;
        $jci_UserEmailEventListenerInterface = True;
    }
    
}


JR.register('org::allbinary::logic::communication::smtp::event::UserEmailEventListenerInterface', org::allbinary::logic::communication::smtp::event::UserEmailEventListenerInterface);
JR.register('org::allbinary::logic::communication::smtp::event::UserEmailEventListenerInterface_jstatics', org::allbinary::logic::communication::smtp::event::UserEmailEventListenerInterface_jstatics);
#jdeclare: onEmailSendRequest_1

