# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
my $jci_AnimationBehavior;
my $jsf_AnimationBehavior__instance = Any;

class org::allbinary::animation::AnimationBehavior is java::lang::Object {

    submethod TWEAK() { $jci_AnimationBehavior or org::allbinary::animation::AnimationBehavior.jclinit; }

    method jclinit() {
        return if $jci_AnimationBehavior;
        $jci_AnimationBehavior = True;
        $jsf_AnimationBehavior__instance = JR.c('org::allbinary::animation::AnimationBehavior').new.jinit_AnimationBehavior_0();
    }
    method jsget_instance() is rw { $jci_AnimationBehavior or org::allbinary::animation::AnimationBehavior.jclinit; $jsf_AnimationBehavior__instance }

    method initFields_AnimationBehavior() {
        self;
    }

    method jinit_AnimationBehavior_0() {
        self.jinit_Object_0();
        self.initFields_AnimationBehavior();
        self;
    }
    method getInstance_0() {
        $jci_AnimationBehavior or org::allbinary::animation::AnimationBehavior.jclinit;
        return $jsf_AnimationBehavior__instance;
    }
    method reset_0() {
    }
}


JR.register('org::allbinary::animation::AnimationBehavior', org::allbinary::animation::AnimationBehavior);

