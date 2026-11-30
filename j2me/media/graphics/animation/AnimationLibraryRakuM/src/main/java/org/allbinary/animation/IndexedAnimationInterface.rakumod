# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::SequentialAnimationInterface;
my $jci_IndexedAnimationInterface;

role org::allbinary::animation::IndexedAnimationInterface does org::allbinary::animation::SequentialAnimationInterface {
}

class org::allbinary::animation::IndexedAnimationInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_IndexedAnimationInterface;
        $jci_IndexedAnimationInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::animation::IndexedAnimationInterface', org::allbinary::animation::IndexedAnimationInterface);
JR.register('org::allbinary::animation::IndexedAnimationInterface_jstatics', org::allbinary::animation::IndexedAnimationInterface_jstatics);
#jdeclare: reset_0 setFrame_1 getFrame_0

