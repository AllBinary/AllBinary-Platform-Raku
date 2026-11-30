# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event
use v6.d;
need JR;
need java::lang::Object;
my $jci_UserEmailEventListenerFactory;

class org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventListenerFactory is java::lang::Object {

    submethod TWEAK() { $jci_UserEmailEventListenerFactory or org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventListenerFactory.jclinit; }

    method jclinit() {
        return if $jci_UserEmailEventListenerFactory;
        $jci_UserEmailEventListenerFactory = True;
    }

    method initFields_UserEmailEventListenerFactory() {
        self;
    }
    method jinit_UserEmailEventListenerFactory_0() {
        self.jinit_Object_0();
        self.initFields_UserEmailEventListenerFactory();
        self;
    }
    method getInstance_3($abeClientInformation is copy, $userEmailEventConfigurationInterface is copy, $userInterface is copy) {
        $jci_UserEmailEventListenerFactory or org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventListenerFactory.jclinit;
        my $params = JR.newArray(1, Any);
        my $classes = JR.newArray(1, Any);
        $classes[0] = JR.classOf('org::allbinary::business::user::UserInterface');
        $params[0] = $userInterface;
        return JR.c('org::allbinary::logic::system::loader::AbeFactory').getInstance_0().getInstance_4($abeClientInformation, $userEmailEventConfigurationInterface.getEventListenerClassPath_0(), $classes, $params);
    }
}


JR.register('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventListenerFactory', org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventListenerFactory);

