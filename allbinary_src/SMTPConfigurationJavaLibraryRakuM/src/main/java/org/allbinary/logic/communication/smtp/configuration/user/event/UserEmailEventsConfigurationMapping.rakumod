# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::TableMappingInterface;
my $jci_UserEmailEventsConfigurationMapping;

class org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationMapping is java::lang::Object does org::allbinary::data::tables::TableMappingInterface {
    has $.jf_userEmailEventsConfigurationInterface is rw = Any;

    submethod TWEAK() { $jci_UserEmailEventsConfigurationMapping or org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationMapping.jclinit; }

    method jclinit() {
        return if $jci_UserEmailEventsConfigurationMapping;
        $jci_UserEmailEventsConfigurationMapping = True;
    }

    method initFields_UserEmailEventsConfigurationMapping() {
        self;
    }
    method jinit_UserEmailEventsConfigurationMapping_1($userEmailEventsConfigurationInterface is copy) {
        self.jinit_Object_0();
        self.initFields_UserEmailEventsConfigurationMapping();
        $!jf_userEmailEventsConfigurationInterface = $userEmailEventsConfigurationInterface;
        self;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        return $hashMap;
    }
    method getKey_0() {
        return JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationData').jsget_NAME;
    }
    method toVector_0() {
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        return $vector;
    }
}


JR.register('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationMapping', org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationMapping);

