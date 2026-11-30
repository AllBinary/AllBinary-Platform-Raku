# Generated Code Do Not Modify
# package org.allbinary.business.user
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::TableMappingInterface;
need org::allbinary::logic::control::validate::ValidationInterface;
my $jci_UserInterface;

role org::allbinary::business::user::UserInterface does org::allbinary::data::tables::TableMappingInterface does org::allbinary::logic::control::validate::ValidationInterface {
}

class org::allbinary::business::user::UserInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_UserInterface;
        $jci_UserInterface = True;
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::business::user::UserInterface', org::allbinary::business::user::UserInterface);
JR.register('org::allbinary::business::user::UserInterface_jstatics', org::allbinary::business::user::UserInterface_jstatics);
#jdeclare: setUserName_1 setPrefixName_1 setFirstName_1 setLastName_1 setMiddleName_1 setSuffixName_1 setCompany_1 setPositionAtCompany_1 setMainEmail_1 setSecondaryEmail_1 setHomePhone_1 setCellPhone_1 setWorkPhone_1 setOtherContact_1 setElectronicContact_1 setFax_1 setRole_1 setEncryption_1 setSecret_1 setPassword_1 setPermissions_1 enable_0 setEnable_1 getUserName_0 getPrefixName_0 getFirstName_0 getLastName_0 getMiddleName_0 getSuffixName_0 getCompany_0 getPositionAtCompany_0 getMainEmail_0 getSecondaryEmail_0 getHomePhone_0 getCellPhone_0 getWorkPhone_0 getOtherContact_0 getElectronicContact_0 getFax_0 getRole_0 getEncryption_0 getSecret_0 getPassword_0 getPermissions_0 getUserConfigurationInterface_0 setUserConfigurationInterface_1 toPasswordHashMap_0 validateSession_1 updateSession_1 isSessionValid_0

