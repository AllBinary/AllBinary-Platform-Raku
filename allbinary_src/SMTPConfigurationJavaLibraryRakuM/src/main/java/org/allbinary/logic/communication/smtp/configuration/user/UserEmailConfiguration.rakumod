# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationInterface;
my $jci_UserEmailConfiguration;

class org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfiguration is java::lang::Object does org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_userEmailEventsConfigurationInterface is rw = Any;

    submethod TWEAK() { $jci_UserEmailConfiguration or org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfiguration.jclinit; }

    method jclinit() {
        return if $jci_UserEmailConfiguration;
        $jci_UserEmailConfiguration = True;
    }

    method initFields_UserEmailConfiguration() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_UserEmailConfiguration_0() {
        self.jinit_Object_0();
        self.initFields_UserEmailConfiguration();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_CONSTRUCTOR, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        self.setUserEmailEventsConfigurationInterface_1(JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfiguration').new.jinit_UserEmailEventsConfiguration_0());
        self;
    }
    method jinit_UserEmailConfiguration_1($hashMap is copy) {
        self.jinit_Object_0();
        self.initFields_UserEmailConfiguration();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_CONSTRUCTOR, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        self.setUserEmailEventsConfigurationInterface_1(JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfiguration').new.jinit_UserEmailEventsConfiguration_1($hashMap));
        self;
    }
    method getUserEmailEventsConfigurationInterface_0() {
        return $!jf_userEmailEventsConfigurationInterface;
    }
    method setUserEmailEventsConfigurationInterface_1($userEmailEventsConfigurationInterface is copy) {
        $!jf_userEmailEventsConfigurationInterface = $userEmailEventsConfigurationInterface;
    }
}


JR.register('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfiguration', org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfiguration);

