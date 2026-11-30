# Generated Code Do Not Modify
# package org.allbinary.animation.transition
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::transition::AnimationListenerInterface;
my $jci_RunAtEndAnimationListener;

class org::allbinary::animation::transition::RunAtEndAnimationListener is java::lang::Object does org::allbinary::animation::transition::AnimationListenerInterface {
    has $.jf_runnable is rw = Any;

    submethod TWEAK() { $jci_RunAtEndAnimationListener or org::allbinary::animation::transition::RunAtEndAnimationListener.jclinit; }

    method jclinit() {
        return if $jci_RunAtEndAnimationListener;
        $jci_RunAtEndAnimationListener = True;
    }

    method initFields_RunAtEndAnimationListener() {
        self;
    }
    method jinit_RunAtEndAnimationListener_1($runnable is copy) {
        self.jinit_Object_0();
        self.initFields_RunAtEndAnimationListener();
        $!jf_runnable = $runnable;
        self;
    }
    method onPlatformAnimationStart_0() {
    }
    method onPlatformAnimationEnd_0() {
    }
    method onPlatformAnimationRepeat_0() {
    }
}


JR.register('org::allbinary::animation::transition::RunAtEndAnimationListener', org::allbinary::animation::transition::RunAtEndAnimationListener);

