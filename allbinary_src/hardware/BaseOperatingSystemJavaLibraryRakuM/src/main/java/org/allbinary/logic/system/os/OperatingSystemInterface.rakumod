# Generated Code Do Not Modify
# package org.allbinary.logic.system.os
use v6.d;
need JR;
need java::lang::Object;
my $jci_OperatingSystemInterface;

role org::allbinary::logic::system::os::OperatingSystemInterface {
}

class org::allbinary::logic::system::os::OperatingSystemInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_OperatingSystemInterface;
        $jci_OperatingSystemInterface = True;
    }
    
    
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::logic::system::os::OperatingSystemInterface', org::allbinary::logic::system::os::OperatingSystemInterface);
JR.register('org::allbinary::logic::system::os::OperatingSystemInterface_jstatics', org::allbinary::logic::system::os::OperatingSystemInterface_jstatics);
#jdeclare: getName_0 getVersion_0 getArch_0 getCharacterSet_0 isOverScan_0 getOverScanXPercent_0 getOverScanYPercent_0 isScalable_0 isAutoHide_0 toString_0

