# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbeLicenseInterface;

role org::allbinary::logic::system::security::licensing::AbeLicenseInterface {
}

class org::allbinary::logic::system::security::licensing::AbeLicenseInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_AbeLicenseInterface;
        $jci_AbeLicenseInterface = True;
    }
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::logic::system::security::licensing::AbeLicenseInterface', org::allbinary::logic::system::security::licensing::AbeLicenseInterface);
JR.register('org::allbinary::logic::system::security::licensing::AbeLicenseInterface_jstatics', org::allbinary::logic::system::security::licensing::AbeLicenseInterface_jstatics);
#jdeclare: hasKey_0 getKey_1 getLicenseId_0 getServers_0 getSpecial_0 getLicenseType_0 isValid_0 toString_0

