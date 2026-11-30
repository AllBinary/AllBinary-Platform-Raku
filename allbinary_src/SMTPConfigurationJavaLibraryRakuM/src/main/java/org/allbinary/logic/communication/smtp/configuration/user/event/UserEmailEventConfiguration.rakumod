# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationInterface;
my $jci_UserEmailEventConfiguration;

class org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfiguration is java::lang::Object does org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_eventListenerClassPath is rw = Any;

    submethod TWEAK() { $jci_UserEmailEventConfiguration or org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfiguration.jclinit; }

    method jclinit() {
        return if $jci_UserEmailEventConfiguration;
        $jci_UserEmailEventConfiguration = True;
    }

    method initFields_UserEmailEventConfiguration() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_UserEmailEventConfiguration_0() {
        self.jinit_Object_0();
        self.initFields_UserEmailEventConfiguration();
        self.setName_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        self.setEventListenerClassPath_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            $!jf_logUtil.putF_3('New', self, ' Constructor');
        }
        self;
    }
    method jinit_UserEmailEventConfiguration_1($hashMap is copy) {
        self.jinit_Object_0();
        self.initFields_UserEmailEventConfiguration();
        self.setName_1($hashMap.get_1(JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData').jsget_NAME));
        self.setEventListenerClassPath_1($hashMap.get_1(JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData').jsget_LISTENER_CLASSPATH));
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            $!jf_logUtil.putF_3((JR.s('Log: ') ~ JR.str(self.log_0())), self, ' Constructor');
        }
        self;
    }
    method getName_0() {
        return $!jf_name;
    }
    method setName_1($name is copy) {
        $!jf_name = $name;
    }
    method getEventListenerClassPath_0() {
        return $!jf_eventListenerClassPath;
    }
    method setEventListenerClassPath_1($eventListenerClassPath is copy) {
        $!jf_eventListenerClassPath = $eventListenerClassPath;
    }
    method log_0() {
        return (JR.s((JR.s((JR.s((JR.s("\nUser Email Event Log Info:") ~ JR.s("\nName: "))) ~ JR.s(self.getName_0()))) ~ JR.s("\nEventListenerClassPath: "))) ~ JR.str(self.getEventListenerClassPath_0()));
    }
}


JR.register('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfiguration', org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfiguration);

