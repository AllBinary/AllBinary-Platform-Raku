# Generated Code Do Not Modify
# package org.allbinary.animation.transition
use v6.d;
need JR;
need java::lang::Object;
my $jci_AnimationListenerInterface;

role org::allbinary::animation::transition::AnimationListenerInterface {
}

class org::allbinary::animation::transition::AnimationListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_AnimationListenerInterface;
        $jci_AnimationListenerInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::animation::transition::AnimationListenerInterface', org::allbinary::animation::transition::AnimationListenerInterface);
JR.register('org::allbinary::animation::transition::AnimationListenerInterface_jstatics', org::allbinary::animation::transition::AnimationListenerInterface_jstatics);
#jdeclare: onPlatformAnimationStart_0 onPlatformAnimationEnd_0 onPlatformAnimationRepeat_0

