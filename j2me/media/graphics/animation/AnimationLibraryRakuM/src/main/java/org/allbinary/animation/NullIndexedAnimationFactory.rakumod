# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
need org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface;
my $jci_NullIndexedAnimationFactory;
my $jsf_NullIndexedAnimationFactory__NULL_INDEXED_ANIMATION_ARRAY = Any;
my $jsf_NullIndexedAnimationFactory__NULL_INDEXED_ANIMATION_FACTORY = Any;

class org::allbinary::animation::NullIndexedAnimationFactory is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface does org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface {
    has $.jf_NULL_ANIMATION is rw = Any;

    submethod TWEAK() { $jci_NullIndexedAnimationFactory or org::allbinary::animation::NullIndexedAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_NullIndexedAnimationFactory;
        $jci_NullIndexedAnimationFactory = True;
        $jsf_NullIndexedAnimationFactory__NULL_INDEXED_ANIMATION_ARRAY = JR.newArray(0, Any);
        $jsf_NullIndexedAnimationFactory__NULL_INDEXED_ANIMATION_FACTORY = JR.c('org::allbinary::animation::NullIndexedAnimationFactory').new.jinit_NullIndexedAnimationFactory_0();
    }
    method jsget_NULL_INDEXED_ANIMATION_ARRAY() is rw { $jci_NullIndexedAnimationFactory or org::allbinary::animation::NullIndexedAnimationFactory.jclinit; $jsf_NullIndexedAnimationFactory__NULL_INDEXED_ANIMATION_ARRAY }
    method jsget_NULL_INDEXED_ANIMATION_FACTORY() is rw { $jci_NullIndexedAnimationFactory or org::allbinary::animation::NullIndexedAnimationFactory.jclinit; $jsf_NullIndexedAnimationFactory__NULL_INDEXED_ANIMATION_FACTORY }

    method initFields_NullIndexedAnimationFactory() {
        $!jf_NULL_ANIMATION = JR.c('org::allbinary::animation::NullIndexedAnimationInner').new.jinit_NullIndexedAnimationInner_0();
        self;
    }
    method jinit_NullIndexedAnimationFactory_0() {
        self.jinit_Object_0();
        self.initFields_NullIndexedAnimationFactory();
        self;
    }
    method getFactoryInstance_0() {
        $jci_NullIndexedAnimationFactory or org::allbinary::animation::NullIndexedAnimationFactory.jclinit;
        return $jsf_NullIndexedAnimationFactory__NULL_INDEXED_ANIMATION_FACTORY;
    }
    method getInstance_1($instanceId is copy) {
        return $!jf_NULL_ANIMATION;
    }
    method getInstanceAnimation_1($animationInterface is copy) {
        return $!jf_NULL_ANIMATION;
    }
    method setInitialScale_1($scaleProperties is copy) {
    }
}


JR.register('org::allbinary::animation::NullIndexedAnimationFactory', org::allbinary::animation::NullIndexedAnimationFactory);

