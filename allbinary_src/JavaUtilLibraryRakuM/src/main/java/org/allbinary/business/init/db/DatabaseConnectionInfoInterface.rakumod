# Generated Code Do Not Modify
# package org.allbinary.business.init.db
use v6.d;
need JR;
need java::lang::Object;
my $jci_DatabaseConnectionInfoInterface;

role org::allbinary::business::init::db::DatabaseConnectionInfoInterface {
}

class org::allbinary::business::init::db::DatabaseConnectionInfoInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_DatabaseConnectionInfoInterface;
        $jci_DatabaseConnectionInfoInterface = True;
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::business::init::db::DatabaseConnectionInfoInterface', org::allbinary::business::init::db::DatabaseConnectionInfoInterface);
JR.register('org::allbinary::business::init::db::DatabaseConnectionInfoInterface_jstatics', org::allbinary::business::init::db::DatabaseConnectionInfoInterface_jstatics);
#jdeclare: getUrl_0 getJdbcDriver_0 getName_0 getUserName_0 getPassword_0 getHost_0 getSchema_0 getServer_0 getPort_0 setJdbcDriver_1 setName_1 setUserName_1 setPassword_1 setSchema_1 setServer_1 setPort_1 getUserNameKey_0 getPasswordKey_0

