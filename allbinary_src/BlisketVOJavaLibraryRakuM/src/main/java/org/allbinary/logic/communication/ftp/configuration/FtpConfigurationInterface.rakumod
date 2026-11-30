# Generated Code Do Not Modify
# package org.allbinary.logic.communication.ftp.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_FtpConfigurationInterface;

role org::allbinary::logic::communication::ftp::configuration::FtpConfigurationInterface {
}

class org::allbinary::logic::communication::ftp::configuration::FtpConfigurationInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_FtpConfigurationInterface;
        $jci_FtpConfigurationInterface = True;
    }
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationInterface', org::allbinary::logic::communication::ftp::configuration::FtpConfigurationInterface);
JR.register('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationInterface_jstatics', org::allbinary::logic::communication::ftp::configuration::FtpConfigurationInterface_jstatics);
#jdeclare: getServer_0 getPath_0 getUserName_0 getPassword_0 setServer_1 setPath_1 setUserName_1 setPassword_1

