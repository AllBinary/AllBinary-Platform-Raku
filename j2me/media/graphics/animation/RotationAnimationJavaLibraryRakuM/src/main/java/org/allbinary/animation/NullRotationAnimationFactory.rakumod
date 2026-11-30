# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
need org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface;
my $jci_NullRotationAnimationFactory;
my $jsf_NullRotationAnimationFactory__NULL_ROTATION_ANIMATION_FACTORY = Any;

class org::allbinary::animation::NullRotationAnimationFactory is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface does org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface {
    has $.jf_NULL_ROTATION_ANIMATION_ARRAY is rw = Any;
    has $.jf_NULL_ANIMATION is rw = Any;

    submethod TWEAK() { $jci_NullRotationAnimationFactory or org::allbinary::animation::NullRotationAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_NullRotationAnimationFactory;
        $jci_NullRotationAnimationFactory = True;
        $jsf_NullRotationAnimationFactory__NULL_ROTATION_ANIMATION_FACTORY = JR.c('org::allbinary::animation::NullRotationAnimationFactory').new.jinit_NullRotationAnimationFactory_0();
    }
    method jsget_NULL_ROTATION_ANIMATION_FACTORY() is rw { $jci_NullRotationAnimationFactory or org::allbinary::animation::NullRotationAnimationFactory.jclinit; $jsf_NullRotationAnimationFactory__NULL_ROTATION_ANIMATION_FACTORY }

    method initFields_NullRotationAnimationFactory() {
        $!jf_NULL_ROTATION_ANIMATION_ARRAY = JR.newArray(0, Any);
        $!jf_NULL_ANIMATION = JR.c('org::allbinary::animation::NullRotationAnimation2').new.jinit_NullRotationAnimation2_0();
        self;
    }
    method jinit_NullRotationAnimationFactory_0() {
        self.jinit_Object_0();
        self.initFields_NullRotationAnimationFactory();
        self;
    }
    method getFactoryInstance_0() {
        $jci_NullRotationAnimationFactory or org::allbinary::animation::NullRotationAnimationFactory.jclinit;
        return $jsf_NullRotationAnimationFactory__NULL_ROTATION_ANIMATION_FACTORY;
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


JR.register('org::allbinary::animation::NullRotationAnimationFactory', org::allbinary::animation::NullRotationAnimationFactory);

