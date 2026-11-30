# Generated Code Do Not Modify
# package org.allbinary.logic.communication.ftp.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_FtpConfigurationData;
my $jsf_FtpConfigurationData__NAME = 'FTP_NAME';
my $jsf_FtpConfigurationData__SERVER = 'FTP_SERVER';
my $jsf_FtpConfigurationData__PATH = 'FTP_PATH';
my $jsf_FtpConfigurationData__USERNAME = 'FTP_USERNAME';
my $jsf_FtpConfigurationData__PASSWORD = 'FTP_PASSWORD';

class org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData is java::lang::Object {

    submethod TWEAK() { $jci_FtpConfigurationData or org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData.jclinit; }

    method jclinit() {
        return if $jci_FtpConfigurationData;
        $jci_FtpConfigurationData = True;
    }
    method jsget_NAME() is rw { $jci_FtpConfigurationData or org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData.jclinit; $jsf_FtpConfigurationData__NAME }
    method jsget_SERVER() is rw { $jci_FtpConfigurationData or org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData.jclinit; $jsf_FtpConfigurationData__SERVER }
    method jsget_PATH() is rw { $jci_FtpConfigurationData or org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData.jclinit; $jsf_FtpConfigurationData__PATH }
    method jsget_USERNAME() is rw { $jci_FtpConfigurationData or org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData.jclinit; $jsf_FtpConfigurationData__USERNAME }
    method jsget_PASSWORD() is rw { $jci_FtpConfigurationData or org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData.jclinit; $jsf_FtpConfigurationData__PASSWORD }

    method initFields_FtpConfigurationData() {
        self;
    }
    method jinit_FtpConfigurationData_0() {
        self.jinit_Object_0();
        self.initFields_FtpConfigurationData();
        self;
    }
}


JR.register('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData', org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData);

