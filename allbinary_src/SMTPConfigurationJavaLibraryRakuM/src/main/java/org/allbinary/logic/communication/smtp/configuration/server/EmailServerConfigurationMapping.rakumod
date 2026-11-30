# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.server
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::TableMappingInterface;
my $jci_EmailServerConfigurationMapping;

class org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationMapping is java::lang::Object does org::allbinary::data::tables::TableMappingInterface {
    has $.jf_emailServerConfigurationInterface is rw = Any;

    submethod TWEAK() { $jci_EmailServerConfigurationMapping or org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationMapping.jclinit; }

    method jclinit() {
        return if $jci_EmailServerConfigurationMapping;
        $jci_EmailServerConfigurationMapping = True;
    }

    method initFields_EmailServerConfigurationMapping() {
        self;
    }
    method jinit_EmailServerConfigurationMapping_1($emailServerConfigurationInterface is copy) {
        self.jinit_Object_0();
        self.initFields_EmailServerConfigurationMapping();
        $!jf_emailServerConfigurationInterface = $emailServerConfigurationInterface;
        self;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData').jsget_SERVER, $!jf_emailServerConfigurationInterface.getSmtpServer_0());
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData').jsget_ACCOUNT, $!jf_emailServerConfigurationInterface.getAccountName_0());
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData').jsget_PASSWORD, $!jf_emailServerConfigurationInterface.getPassword_0());
        return $hashMap;
    }
    method getKey_0() {
        return JR.c('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData').jsget_NAME;
    }
    method toVector_0() {
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $vector.add_1($!jf_emailServerConfigurationInterface.getSmtpServer_0());
        return $vector;
    }
}


JR.register('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationMapping', org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationMapping);

