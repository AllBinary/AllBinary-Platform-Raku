# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.modules.log
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::smtp::event::UserEmailEventListenerInterface;
my $jci_LogUserEmailEventListenerModule;

class org::allbinary::logic::communication::smtp::event::modules::log::LogUserEmailEventListenerModule is java::lang::Object does org::allbinary::logic::communication::smtp::event::UserEmailEventListenerInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_LogUserEmailEventListenerModule or org::allbinary::logic::communication::smtp::event::modules::log::LogUserEmailEventListenerModule.jclinit; }

    method jclinit() {
        return if $jci_LogUserEmailEventListenerModule;
        $jci_LogUserEmailEventListenerModule = True;
    }

    method initFields_LogUserEmailEventListenerModule() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_LogUserEmailEventListenerModule_0() {
        self.jinit_Object_0();
        self.initFields_LogUserEmailEventListenerModule();
        self;
    }
    method onEmailSendRequest_1($userEmailInfoEvent is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            my $message = (JR.s("Logging EmailEvent - Temporary Listener for debugging.\n\n") ~ JR.s($userEmailInfoEvent.toString_0()));
            $!jf_logUtil.putF_3($message, self, 'onEmailSendRequest');
        }
    }
}


JR.register('org::allbinary::logic::communication::smtp::event::modules::log::LogUserEmailEventListenerModule', org::allbinary::logic::communication::smtp::event::modules::log::LogUserEmailEventListenerModule);

