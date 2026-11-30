# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.handler.factory
use v6.d;
need JR;
need java::lang::Object;
my $jci_StoreAdminUserEmailEventHandlerSingletons;
my $jsf_StoreAdminUserEmailEventHandlerSingletons__instance = Any;

class org::allbinary::logic::communication::smtp::event::handler::factory::StoreAdminUserEmailEventHandlerSingletons is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_userEmailEventHandlerHashMap is rw = Any;

    submethod TWEAK() { $jci_StoreAdminUserEmailEventHandlerSingletons or org::allbinary::logic::communication::smtp::event::handler::factory::StoreAdminUserEmailEventHandlerSingletons.jclinit; }

    method jclinit() {
        return if $jci_StoreAdminUserEmailEventHandlerSingletons;
        $jci_StoreAdminUserEmailEventHandlerSingletons = True;
        $jsf_StoreAdminUserEmailEventHandlerSingletons__instance = JR.c('org::allbinary::logic::communication::smtp::event::handler::factory::StoreAdminUserEmailEventHandlerSingletons').new.jinit_StoreAdminUserEmailEventHandlerSingletons_0();
    }
    method jsget_instance() is rw { $jci_StoreAdminUserEmailEventHandlerSingletons or org::allbinary::logic::communication::smtp::event::handler::factory::StoreAdminUserEmailEventHandlerSingletons.jclinit; $jsf_StoreAdminUserEmailEventHandlerSingletons__instance }

    method initFields_StoreAdminUserEmailEventHandlerSingletons() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_userEmailEventHandlerHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        self;
    }
    method getInstance_0() {
        $jci_StoreAdminUserEmailEventHandlerSingletons or org::allbinary::logic::communication::smtp::event::handler::factory::StoreAdminUserEmailEventHandlerSingletons.jclinit;
        return $jsf_StoreAdminUserEmailEventHandlerSingletons__instance;
    }
    method jinit_StoreAdminUserEmailEventHandlerSingletons_0() {
        self.jinit_Object_0();
        self.initFields_StoreAdminUserEmailEventHandlerSingletons();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method getInstance_3($userEmailEventNameData is copy, $abeClientInformation is copy, $storeFrontInterface is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_GET_INSTANCE);
        }
        my $userEmailEventHandler = $!jf_userEmailEventHandlerHashMap.get_1($userEmailEventNameData);
        if ((!($userEmailEventHandler).defined)) {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
                $!jf_logUtil.putF_3('Creating New Named UserEmailEventHandler', self, $!jf_commonStrings.jf_GET_INSTANCE);
            }
            my $userVector = JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0().getStoreManagers_1($storeFrontInterface);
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


JR.register('org::allbinary::logic::communication::smtp::event::handler::factory::StoreAdminUserEmailEventHandlerSingletons', org::allbinary::logic::communication::smtp::event::handler::factory::StoreAdminUserEmailEventHandlerSingletons);

