# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::BasicAnimationInterfaceFactoryInterface;
my $jci_AnimationInterfaceFactoryInterface;

role org::allbinary::animation::AnimationInterfaceFactoryInterface does org::allbinary::animation::BasicAnimationInterfaceFactoryInterface {
}

class org::allbinary::animation::AnimationInterfaceFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_AnimationInterfaceFactoryInterface;
        $jci_AnimationInterfaceFactoryInterface = True;
    }
    
    
}


JR.register('org::allbinary::animation::AnimationInterfaceFactoryInterface', org::allbinary::animation::AnimationInterfaceFactoryInterface);
JR.register('org::allbinary::animation::AnimationInterfaceFactoryInterface_jstatics', org::allbinary::animation::AnimationInterfaceFactoryInterface_jstatics);
#jdeclare: getInstance_1 setInitialScale_1

