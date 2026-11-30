# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::BasicAnimationInterfaceFactoryInterface;
my $jci_ProceduralAnimationInterfaceFactoryInterface;

role org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface does org::allbinary::animation::BasicAnimationInterfaceFactoryInterface {
}

class org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ProceduralAnimationInterfaceFactoryInterface;
        $jci_ProceduralAnimationInterfaceFactoryInterface = True;
    }
    
}


JR.register('org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface', org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface);
JR.register('org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface_jstatics', org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface_jstatics);
#jdeclare: getInstanceAnimation_1

