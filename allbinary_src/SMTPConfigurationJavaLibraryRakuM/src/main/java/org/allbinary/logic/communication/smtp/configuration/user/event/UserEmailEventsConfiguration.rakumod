# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationInterface;
my $jci_UserEmailEventsConfiguration;

class org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfiguration is java::lang::Object does org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_emailEventHashMap is rw = Any;

    submethod TWEAK() { $jci_UserEmailEventsConfiguration or org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfiguration.jclinit; }

    method jclinit() {
        return if $jci_UserEmailEventsConfiguration;
        $jci_UserEmailEventsConfiguration = True;
    }

    method initFields_UserEmailEventsConfiguration() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_UserEmailEventsConfiguration_0() {
        self.jinit_Object_0();
        self.initFields_UserEmailEventsConfiguration();
        self.init_0();
        self;
    }
    method jinit_UserEmailEventsConfiguration_1($hashMap is copy) {
        self.jinit_Object_0();
        self.initFields_UserEmailEventsConfiguration();
        self.init_0();
        self;
    }
    method init_0() {
        $!jf_emailEventHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_CONSTRUCTOR, self, ' Constructor');
        }
    }
    method getEventConfigurationHashMap_0() {
        return $!jf_emailEventHashMap;
    }
    method addUserEmailEventConfiguration_1($userEmailEventConfigurationInterface is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            $!jf_logUtil.putF_3((JR.s('Adding: ') ~ JR.s($userEmailEventConfigurationInterface.log_0())), self, 'addUserEmailEventConfiguration');
        }
        $!jf_emailEventHashMap.put_2($userEmailEventConfigurationInterface.getName_0(), $userEmailEventConfigurationInterface);
    }
    method getEventListener_3($abeClientInformation is copy, $userEmailEventNameData is copy, $userInterface is copy) {
        my $userEmailEventConfigurationInterface = $!jf_emailEventHashMap.get_1($userEmailEventNameData.toString_0());
        return JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventListenerFactory').getInstance_3($abeClientInformation, $userEmailEventConfigurationInterface, $userInterface);
    }
}


JR.register('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfiguration', org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfiguration);

