# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_LockedUtilInterface;

role org::allbinary::logic::system::security::licensing::LockedUtilInterface {
}

class org::allbinary::logic::system::security::licensing::LockedUtilInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_LockedUtilInterface;
        $jci_LockedUtilInterface = True;
    }
    
    
}


JR.register('org::allbinary::logic::system::security::licensing::LockedUtilInterface', org::allbinary::logic::system::security::licensing::LockedUtilInterface);
JR.register('org::allbinary::logic::system::security::licensing::LockedUtilInterface_jstatics', org::allbinary::logic::system::security::licensing::LockedUtilInterface_jstatics);
#jdeclare: isLocked_0 isLockedFeature_1

