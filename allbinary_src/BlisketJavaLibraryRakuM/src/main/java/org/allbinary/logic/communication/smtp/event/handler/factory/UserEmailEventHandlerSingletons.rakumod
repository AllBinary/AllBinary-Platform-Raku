# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.handler.factory
use v6.d;
need JR;
need java::lang::Object;
my $jci_UserEmailEventHandlerSingletons;
my $jsf_UserEmailEventHandlerSingletons__instance = Any;

class org::allbinary::logic::communication::smtp::event::handler::factory::UserEmailEventHandlerSingletons is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_userEmailEventHandlerHashMap is rw = Any;

    submethod TWEAK() { $jci_UserEmailEventHandlerSingletons or org::allbinary::logic::communication::smtp::event::handler::factory::UserEmailEventHandlerSingletons.jclinit; }

    method jclinit() {
        return if $jci_UserEmailEventHandlerSingletons;
        $jci_UserEmailEventHandlerSingletons = True;
        $jsf_UserEmailEventHandlerSingletons__instance = JR.c('org::allbinary::logic::communication::smtp::event::handler::factory::UserEmailEventHandlerSingletons').new.jinit_UserEmailEventHandlerSingletons_0();
    }
    method jsget_instance() is rw { $jci_UserEmailEventHandlerSingletons or org::allbinary::logic::communication::smtp::event::handler::factory::UserEmailEventHandlerSingletons.jclinit; $jsf_UserEmailEventHandlerSingletons__instance }

    method initFields_UserEmailEventHandlerSingletons() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_userEmailEventHandlerHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        self;
    }
    method getInstance_0() {
        $jci_UserEmailEventHandlerSingletons or org::allbinary::logic::communication::smtp::event::handler::factory::UserEmailEventHandlerSingletons.jclinit;
        return $jsf_UserEmailEventHandlerSingletons__instance;
    }
    method jinit_UserEmailEventHandlerSingletons_0() {
        self.jinit_Object_0();
        self.initFields_UserEmailEventHandlerSingletons();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method getInstance_3($abeClientInformation is copy, $userEmailEventNameData is copy, $userInterface is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_GET_INSTANCE);
        }
        my $userEmailEventHandler = $!jf_userEmailEventHandlerHashMap.get_1($userEmailEventNameData);
        if ((!($userEmailEventHandler).defined)) {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
                $!jf_logUtil.putF_3('Creating New Named UserEmailEventHandler', self, $!jf_commonStrings.jf_GET_INSTANCE);
            }
            my $newUserEmailEventHandler = JR.c('org::allbinary::logic::communication::smtp::event::handler::UserEmailEventHandler').new.jinit_UserEmailEventHandler_0();
            my $vector = JR.c('org::allbinary::logic::communication::smtp::event::handler::EmailEventHandlerUtil').getUserEmailEventListenerVector_3($abeClientInformation, $userEmailEventNameData, $userInterface);
            $newUserEmailEventHandler.addListener_1($vector);
            $newUserEmailEventHandler.addListener_1(JR.c('org::allbinary::logic::communication::smtp::event::modules::log::LogUserEmailEventListenerModule').new.jinit_LogUserEmailEventListenerModule_0());
            $!jf_userEmailEventHandlerHashMap.put_2($userEmailEventNameData, $newUserEmailEventHandler);
            return $newUserEmailEventHandler;
        } else {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
                $!jf_logUtil.putF_3('Returning existing UserEmailEventHandler', self, $!jf_commonStrings.jf_GET_INSTANCE);
            }
            return $userEmailEventHandler;
        }
    }
}


JR.register('org::allbinary::logic::communication::smtp::event::handler::factory::UserEmailEventHandlerSingletons', org::allbinary::logic::communication::smtp::event::handler::factory::UserEmailEventHandlerSingletons);

