# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.configuration
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::modules::configuration::UserConfigurationInterface;
my $jci_UserConfiguration;

class org::allbinary::business::user::modules::configuration::UserConfiguration is java::lang::Object does org::allbinary::business::user::modules::configuration::UserConfigurationInterface {
    has $.jf_userEmailConfigurationInterface is rw = Any;
    has $.jf_timeCreated is rw = Any;
    has $.jf_timeLastModified is rw = Any;

    submethod TWEAK() { $jci_UserConfiguration or org::allbinary::business::user::modules::configuration::UserConfiguration.jclinit; }

    method jclinit() {
        return if $jci_UserConfiguration;
        $jci_UserConfiguration = True;
    }

    method initFields_UserConfiguration() {
        self;
    }
    method jinit_UserConfiguration_0() {
        self.jinit_Object_0();
        self.initFields_UserConfiguration();
        $!jf_userEmailConfigurationInterface = JR.c('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfiguration').new.jinit_UserEmailConfiguration_0();
        $!jf_timeCreated = JR.c('org::allbinary::business::time::created::TimeCreated').new.jinit_TimeCreated_1(0);
        $!jf_timeLastModified = JR.c('org::allbinary::business::time::modified::TimeLastModified').new.jinit_TimeLastModified_1(0);
        self;
    }
    method jinit_UserConfiguration_1($hashMap is copy) {
        self.jinit_Object_0();
        self.initFields_UserConfiguration();
        $!jf_userEmailConfigurationInterface = JR.c('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfiguration').new.jinit_UserEmailConfiguration_1($hashMap);
        $!jf_timeCreated = JR.c('org::allbinary::business::time::created::TimeCreated').new.jinit_TimeCreated_1($hashMap.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED));
        $!jf_timeLastModified = JR.c('org::allbinary::business::time::modified::TimeLastModified').new.jinit_TimeLastModified_1($hashMap.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED));
        self;
    }
    method getUserEmailConfigurationInterface_0() {
        return $!jf_userEmailConfigurationInterface;
    }
    method setUserEmailConfigurationInterface_1($userEmailConfigurationInterface is copy) {
        $!jf_userEmailConfigurationInterface = $userEmailConfigurationInterface;
    }
    method getTimeCreated_0() {
        return $!jf_timeCreated;
    }
    method getTimeLastModified_0() {
        return $!jf_timeLastModified;
    }
    method setTimeCreated_1($timeCreated is copy) {
        $!jf_timeCreated = $timeCreated;
    }
    method setTimeLastModified_1($timeLastModified is copy) {
        $!jf_timeLastModified = $timeLastModified;
    }
}


JR.register('org::allbinary::business::user::modules::configuration::UserConfiguration', org::allbinary::business::user::modules::configuration::UserConfiguration);

