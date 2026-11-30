# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
my $jci_AnimationBehaviorFactory;
my $jsf_AnimationBehaviorFactory__instance = Any;

class org::allbinary::animation::AnimationBehaviorFactory is java::lang::Object {

    submethod TWEAK() { $jci_AnimationBehaviorFactory or org::allbinary::animation::AnimationBehaviorFactory.jclinit; }

    method jclinit() {
        return if $jci_AnimationBehaviorFactory;
        $jci_AnimationBehaviorFactory = True;
        $jsf_AnimationBehaviorFactory__instance = JR.c('org::allbinary::animation::AnimationBehaviorFactory').new.jinit_AnimationBehaviorFactory_0();
    }
    method jsget_instance() is rw { $jci_AnimationBehaviorFactory or org::allbinary::animation::AnimationBehaviorFactory.jclinit; $jsf_AnimationBehaviorFactory__instance }

    method initFields_AnimationBehaviorFactory() {
        self;
    }

    method jinit_AnimationBehaviorFactory_0() {
        self.jinit_Object_0();
        self.initFields_AnimationBehaviorFactory();
        self;
    }
    method getInstance_0() {
        $jci_AnimationBehaviorFactory or org::allbinary::animation::AnimationBehaviorFactory.jclinit;
        return $jsf_AnimationBehaviorFactory__instance;
    }
    method getOrCreateInstance_0() {
        return JR.c('org::allbinary::animation::AnimationBehavior').getInstance_0();
    }
}


JR.register('org::allbinary::animation::AnimationBehaviorFactory', org::allbinary::animation::AnimationBehaviorFactory);

