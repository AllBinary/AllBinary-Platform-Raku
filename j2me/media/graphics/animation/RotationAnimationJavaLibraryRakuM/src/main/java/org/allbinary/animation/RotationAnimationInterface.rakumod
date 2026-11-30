# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::IndexedAnimationInterface;
need org::allbinary::direction::DirectionalInterface;
my $jci_RotationAnimationInterface;

role org::allbinary::animation::RotationAnimationInterface does org::allbinary::animation::IndexedAnimationInterface does org::allbinary::direction::DirectionalInterface {
}

class org::allbinary::animation::RotationAnimationInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_RotationAnimationInterface;
        $jci_RotationAnimationInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::animation::RotationAnimationInterface', org::allbinary::animation::RotationAnimationInterface);
JR.register('org::allbinary::animation::RotationAnimationInterface_jstatics', org::allbinary::animation::RotationAnimationInterface_jstatics);
#jdeclare: getAngleInfoP_0 nextRotation_0 previousRotation_0

