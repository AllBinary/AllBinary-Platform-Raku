# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_AnimationListener;

role org::allbinary::animation::AnimationListener does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::animation::AnimationListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_AnimationListener;
        $jci_AnimationListener = True;
    }
    
}


JR.register('org::allbinary::animation::AnimationListener', org::allbinary::animation::AnimationListener);
JR.register('org::allbinary::animation::AnimationListener_jstatics', org::allbinary::animation::AnimationListener_jstatics);
#jdeclare: onEnd_0

