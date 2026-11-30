# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::TableMappingInterface;
my $jci_UserEmailEventConfigurationMapping;

class org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationMapping is java::lang::Object does org::allbinary::data::tables::TableMappingInterface {
    has $.jf_userEmailEventConfigurationInterface is rw = Any;

    submethod TWEAK() { $jci_UserEmailEventConfigurationMapping or org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationMapping.jclinit; }

    method jclinit() {
        return if $jci_UserEmailEventConfigurationMapping;
        $jci_UserEmailEventConfigurationMapping = True;
    }

    method initFields_UserEmailEventConfigurationMapping() {
        self;
    }
    method jinit_UserEmailEventConfigurationMapping_1($userEmailEventConfigurationInterface is copy) {
        self.jinit_Object_0();
        self.initFields_UserEmailEventConfigurationMapping();
        $!jf_userEmailEventConfigurationInterface = $userEmailEventConfigurationInterface;
        self;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData').jsget_NAME, $!jf_userEmailEventConfigurationInterface.getName_0());
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData').jsget_LISTENER_CLASSPATH, $!jf_userEmailEventConfigurationInterface.getEventListenerClassPath_0());
        return $hashMap;
    }
    method getKey_0() {
        return JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData').jsget_NAME;
    }
    method toVector_0() {
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $vector.add_1($!jf_userEmailEventConfigurationInterface.getName_0());
        $vector.add_1($!jf_userEmailEventConfigurationInterface.getEventListenerClassPath_0());
        return $vector;
    }
}


JR.register('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationMapping', org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationMapping);

