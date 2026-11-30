# Generated Code Do Not Modify
# package org.allbinary.animation.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::IndexedAnimationInterface;
my $jci_SpecialAnimationInterface;

role org::allbinary::animation::special::SpecialAnimationInterface does org::allbinary::animation::IndexedAnimationInterface {
}

class org::allbinary::animation::special::SpecialAnimationInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_SpecialAnimationInterface;
        $jci_SpecialAnimationInterface = True;
    }
    
    
}


JR.register('org::allbinary::animation::special::SpecialAnimationInterface', org::allbinary::animation::special::SpecialAnimationInterface);
JR.register('org::allbinary::animation::special::SpecialAnimationInterface_jstatics', org::allbinary::animation::special::SpecialAnimationInterface_jstatics);
#jdeclare: setLastFrame_0 isComplete_0

