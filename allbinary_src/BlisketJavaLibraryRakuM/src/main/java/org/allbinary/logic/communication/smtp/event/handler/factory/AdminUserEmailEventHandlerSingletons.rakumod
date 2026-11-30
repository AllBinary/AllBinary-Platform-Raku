# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.handler.factory
use v6.d;
need JR;
need java::lang::Object;
my $jci_AdminUserEmailEventHandlerSingletons;
my $jsf_AdminUserEmailEventHandlerSingletons__instance = Any;

class org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_userEmailEventHandlerHashMap is rw = Any;

    submethod TWEAK() { $jci_AdminUserEmailEventHandlerSingletons or org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons.jclinit; }

    method jclinit() {
        return if $jci_AdminUserEmailEventHandlerSingletons;
        $jci_AdminUserEmailEventHandlerSingletons = True;
        $jsf_AdminUserEmailEventHandlerSingletons__instance = JR.c('org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons').new.jinit_AdminUserEmailEventHandlerSingletons_0();
    }
    method jsget_instance() is rw { $jci_AdminUserEmailEventHandlerSingletons or org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons.jclinit; $jsf_AdminUserEmailEventHandlerSingletons__instance }

    method initFields_AdminUserEmailEventHandlerSingletons() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_userEmailEventHandlerHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        self;
    }
    method getInstance_0() {
        $jci_AdminUserEmailEventHandlerSingletons or org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons.jclinit;
        return $jsf_AdminUserEmailEventHandlerSingletons__instance;
    }
    method jinit_AdminUserEmailEventHandlerSingletons_0() {
        self.jinit_Object_0();
        self.initFields_AdminUserEmailEventHandlerSingletons();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method getInstance_2($abeClientInformation is copy, $userEmailEventNameData is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_GET_INSTANCE);
        }
        my $userEmailEventHandler = $!jf_userEmailEventHandlerHashMap.get_1($userEmailEventNameData);
        if ((!($userEmailEventHandler).defined)) {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
                $!jf_logUtil.putF_3('Creating New Named UserEmailEventHandler', self, $!jf_commonStrings.jf_GET_INSTANCE);
            }
            my $userVector = JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0().getAdministrators_0();
            my $newUserEmailEventHandler = JR.c('org::allbinary::logic::communication::smtp::event::handler::EmailEventHandlerUtil').getInstance_0().getEventHandler_3($abeClientInformation, $userEmailEventNameData, $userVector);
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


JR.register('org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons', org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons);

