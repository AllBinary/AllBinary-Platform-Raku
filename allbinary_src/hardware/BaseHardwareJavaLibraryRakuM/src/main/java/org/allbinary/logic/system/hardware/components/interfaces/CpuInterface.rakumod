# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.interfaces
use v6.d;
need JR;
need java::lang::Object;
my $jci_CpuInterface;

role org::allbinary::logic::system::hardware::components::interfaces::CpuInterface {
}

class org::allbinary::logic::system::hardware::components::interfaces::CpuInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_CpuInterface;
        $jci_CpuInterface = True;
    }
    
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::logic::system::hardware::components::interfaces::CpuInterface', org::allbinary::logic::system::hardware::components::interfaces::CpuInterface);
JR.register('org::allbinary::logic::system::hardware::components::interfaces::CpuInterface_jstatics', org::allbinary::logic::system::hardware::components::interfaces::CpuInterface_jstatics);
#jdeclare: getProcessor_0 getVendorId_0 getCpuFamily_0 getModel_0 getModelName_0 getStepping_0 getCpuSpeed_0 getCacheSize_0 compareTo_1

