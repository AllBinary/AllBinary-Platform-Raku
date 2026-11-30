# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.modules.event.user
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::smtp::event::UserEmailEventListenerInterface;
my $jci_UserEmailEventListenerModule;

class org::allbinary::logic::communication::smtp::event::modules::event::user::UserEmailEventListenerModule is java::lang::Object does org::allbinary::logic::communication::smtp::event::UserEmailEventListenerInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_userInterface is rw = Any;

    submethod TWEAK() { $jci_UserEmailEventListenerModule or org::allbinary::logic::communication::smtp::event::modules::event::user::UserEmailEventListenerModule.jclinit; }

    method jclinit() {
        return if $jci_UserEmailEventListenerModule;
        $jci_UserEmailEventListenerModule = True;
    }

    method initFields_UserEmailEventListenerModule() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_UserEmailEventListenerModule_1($userInterface is copy) {
        self.jinit_Object_0();
        self.initFields_UserEmailEventListenerModule();
        $!jf_userInterface = $userInterface;
        self;
    }
    method onEmailSendFailure_1($emailEvent is copy) {
        my $to = $!jf_userInterface.getSecondaryEmail_0();
        my $email = JR.c('org::allbinary::logic::communication::smtp::BasicEmail').new.jinit_BasicEmail_2($emailEvent.getEmailInfo_0(), $to);
        JR.c('org::allbinary::logic::communication::smtp::queue::EmailQueueFactory').getInstance_0().offer_1($email.getEmail_0());
    }
    method onEmailSendRequest_1($emailEvent is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            $!jf_logUtil.putF_3((JR.s('Add Email To Que For Sending: ') ~ JR.s($emailEvent.toString_0())), self, 'onEmailSendRequest');
        }
        my $to = $!jf_userInterface.getMainEmail_0();
        my $email = JR.c('org::allbinary::logic::communication::smtp::BasicEmail').new.jinit_BasicEmail_2($emailEvent.getEmailInfo_0(), $to);
        JR.c('org::allbinary::logic::communication::smtp::queue::EmailQueueFactory').getInstance_0().offer_1($email.getEmail_0());
    }
}


JR.register('org::allbinary::logic::communication::smtp::event::modules::event::user::UserEmailEventListenerModule', org::allbinary::logic::communication::smtp::event::modules::event::user::UserEmailEventListenerModule);

