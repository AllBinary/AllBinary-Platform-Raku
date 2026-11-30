# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterface;
need org::allbinary::animation::SequenceInterface;
my $jci_SequentialAnimationInterface;

role org::allbinary::animation::SequentialAnimationInterface does org::allbinary::animation::AnimationInterface does org::allbinary::animation::SequenceInterface {
}

class org::allbinary::animation::SequentialAnimationInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_SequentialAnimationInterface;
        $jci_SequentialAnimationInterface = True;
    }
    
    
}


JR.register('org::allbinary::animation::SequentialAnimationInterface', org::allbinary::animation::SequentialAnimationInterface);
JR.register('org::allbinary::animation::SequentialAnimationInterface_jstatics', org::allbinary::animation::SequentialAnimationInterface_jstatics);
#jdeclare: getSize_0 previousFrame_0

