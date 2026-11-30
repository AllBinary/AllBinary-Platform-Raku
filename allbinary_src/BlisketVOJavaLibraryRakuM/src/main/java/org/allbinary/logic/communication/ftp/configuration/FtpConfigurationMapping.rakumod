# Generated Code Do Not Modify
# package org.allbinary.logic.communication.ftp.configuration
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::TableMappingInterface;
my $jci_FtpConfigurationMapping;

class org::allbinary::logic::communication::ftp::configuration::FtpConfigurationMapping is java::lang::Object does org::allbinary::data::tables::TableMappingInterface {
    has $.jf_ftpConfigurationInterface is rw = Any;

    submethod TWEAK() { $jci_FtpConfigurationMapping or org::allbinary::logic::communication::ftp::configuration::FtpConfigurationMapping.jclinit; }

    method jclinit() {
        return if $jci_FtpConfigurationMapping;
        $jci_FtpConfigurationMapping = True;
    }

    method initFields_FtpConfigurationMapping() {
        self;
    }
    method jinit_FtpConfigurationMapping_1($ftpConfigurationInterface is copy) {
        self.jinit_Object_0();
        self.initFields_FtpConfigurationMapping();
        $!jf_ftpConfigurationInterface = $ftpConfigurationInterface;
        self;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData').jsget_SERVER, $!jf_ftpConfigurationInterface.getServer_0());
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData').jsget_USERNAME, $!jf_ftpConfigurationInterface.getUserName_0());
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData').jsget_PASSWORD, $!jf_ftpConfigurationInterface.getPassword_0());
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData').jsget_PATH, $!jf_ftpConfigurationInterface.getPath_0());
        return $hashMap;
    }
    method getKey_0() {
        return JR.c('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData').jsget_NAME;
    }
    method toVector_0() {
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $vector.add_1($!jf_ftpConfigurationInterface.getServer_0());
        $vector.add_1($!jf_ftpConfigurationInterface.getUserName_0());
        $vector.add_1($!jf_ftpConfigurationInterface.getPassword_0());
        $vector.add_1($!jf_ftpConfigurationInterface.getPath_0());
        return $vector;
    }
}


JR.register('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationMapping', org::allbinary::logic::communication::ftp::configuration::FtpConfigurationMapping);

