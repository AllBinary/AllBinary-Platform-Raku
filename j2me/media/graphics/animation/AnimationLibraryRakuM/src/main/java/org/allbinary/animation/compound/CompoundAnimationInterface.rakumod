# Generated Code Do Not Modify
# package org.allbinary.animation.compound
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterface;
my $jci_CompoundAnimationInterface;

role org::allbinary::animation::compound::CompoundAnimationInterface does org::allbinary::animation::AnimationInterface {
}

class org::allbinary::animation::compound::CompoundAnimationInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_CompoundAnimationInterface;
        $jci_CompoundAnimationInterface = True;
    }
    
    
    
    
}


JR.register('org::allbinary::animation::compound::CompoundAnimationInterface', org::allbinary::animation::compound::CompoundAnimationInterface);
JR.register('org::allbinary::animation::compound::CompoundAnimationInterface_jstatics', org::allbinary::animation::compound::CompoundAnimationInterface_jstatics);
#jdeclare: nextAnimation_0 previousAnimation_0 setAnimation_1 getCurrentAnimation_0

