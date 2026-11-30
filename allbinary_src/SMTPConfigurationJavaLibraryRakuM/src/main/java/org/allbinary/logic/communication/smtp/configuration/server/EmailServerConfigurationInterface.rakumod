# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.server
use v6.d;
need JR;
need java::lang::Object;
my $jci_EmailServerConfigurationInterface;

role org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationInterface {
}

class org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_EmailServerConfigurationInterface;
        $jci_EmailServerConfigurationInterface = True;
    }
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationInterface', org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationInterface);
JR.register('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationInterface_jstatics', org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationInterface_jstatics);
#jdeclare: setSmtpServer_1 getSmtpServer_0 getAccountName_0 setAccountName_1 getPassword_0 setPassword_1 log_0 toString_0

