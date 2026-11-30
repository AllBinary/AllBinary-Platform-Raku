# Generated Code Do Not Modify
# package org.allbinary.logic.communication.ftp.configuration
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::ftp::configuration::FtpConfigurationInterface;
my $jci_FtpConfiguration;

class org::allbinary::logic::communication::ftp::configuration::FtpConfiguration is java::lang::Object does org::allbinary::logic::communication::ftp::configuration::FtpConfigurationInterface {
    has $.jf_ftpServer is rw = Any;
    has $.jf_ftpPath is rw = Any;
    has $.jf_ftpUserName is rw = Any;
    has $.jf_ftpPassword is rw = Any;

    submethod TWEAK() { $jci_FtpConfiguration or org::allbinary::logic::communication::ftp::configuration::FtpConfiguration.jclinit; }

    method jclinit() {
        return if $jci_FtpConfiguration;
        $jci_FtpConfiguration = True;
    }

    method initFields_FtpConfiguration() {
        self;
    }
    method jinit_FtpConfiguration_0() {
        self.jinit_Object_0();
        self.initFields_FtpConfiguration();
        self;
    }
    method jinit_FtpConfiguration_1($hashMap is copy) {
        self.jinit_Object_0();
        self.initFields_FtpConfiguration();
        $!jf_ftpServer = $hashMap.get_1(JR.c('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData').jsget_SERVER);
        $!jf_ftpPath = $hashMap.get_1(JR.c('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData').jsget_PATH);
        $!jf_ftpUserName = $hashMap.get_1(JR.c('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData').jsget_USERNAME);
        $!jf_ftpPassword = $hashMap.get_1(JR.c('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData').jsget_PASSWORD);
        self;
    }
    method getServer_0() {
        return $!jf_ftpServer;
    }
    method getPath_0() {
        return $!jf_ftpPath;
    }
    method getUserName_0() {
        return $!jf_ftpUserName;
    }
    method getPassword_0() {
        return $!jf_ftpPassword;
    }
    method setServer_1($value is copy) {
        $!jf_ftpServer = $value;
    }
    method setPath_1($value is copy) {
        $!jf_ftpPath = $value;
    }
    method setUserName_1($value is copy) {
        $!jf_ftpUserName = $value;
    }
    method setPassword_1($value is copy) {
        $!jf_ftpPassword = $value;
    }
}


JR.register('org::allbinary::logic::communication::ftp::configuration::FtpConfiguration', org::allbinary::logic::communication::ftp::configuration::FtpConfiguration);

