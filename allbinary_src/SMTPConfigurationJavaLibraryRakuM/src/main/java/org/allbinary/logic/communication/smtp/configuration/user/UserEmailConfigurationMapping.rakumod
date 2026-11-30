# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::TableMappingInterface;
my $jci_UserEmailConfigurationMapping;

class org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationMapping is java::lang::Object does org::allbinary::data::tables::TableMappingInterface {
    has $.jf_userEmailConfigurationInterface is rw = Any;

    submethod TWEAK() { $jci_UserEmailConfigurationMapping or org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationMapping.jclinit; }

    method jclinit() {
        return if $jci_UserEmailConfigurationMapping;
        $jci_UserEmailConfigurationMapping = True;
    }

    method initFields_UserEmailConfigurationMapping() {
        self;
    }
    method jinit_UserEmailConfigurationMapping_1($userEmailConfigurationInterface is copy) {
        self.jinit_Object_0();
        self.initFields_UserEmailConfigurationMapping();
        $!jf_userEmailConfigurationInterface = $userEmailConfigurationInterface;
        self;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        return $hashMap;
    }
    method getKey_0() {
        return JR.c('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationData').jsget_NAME;
    }
    method toVector_0() {
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        return $vector;
    }
}


JR.register('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationMapping', org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationMapping);

