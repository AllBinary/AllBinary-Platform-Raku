# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
need org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface;
my $jci_NullSpecialAnimationFactory;
my $jsf_NullSpecialAnimationFactory__NULL_SPECIAL_ANIMATION_FACTORY = Any;

class org::allbinary::animation::NullSpecialAnimationFactory is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface does org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface {

    submethod TWEAK() { $jci_NullSpecialAnimationFactory or org::allbinary::animation::NullSpecialAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_NullSpecialAnimationFactory;
        $jci_NullSpecialAnimationFactory = True;
        $jsf_NullSpecialAnimationFactory__NULL_SPECIAL_ANIMATION_FACTORY = JR.c('org::allbinary::animation::NullSpecialAnimationFactory').new.jinit_NullSpecialAnimationFactory_0();
    }
    method jsget_NULL_SPECIAL_ANIMATION_FACTORY() is rw { $jci_NullSpecialAnimationFactory or org::allbinary::animation::NullSpecialAnimationFactory.jclinit; $jsf_NullSpecialAnimationFactory__NULL_SPECIAL_ANIMATION_FACTORY }

    method initFields_NullSpecialAnimationFactory() {
        self;
    }
    method jinit_NullSpecialAnimationFactory_0() {
        self.jinit_Object_0();
        self.initFields_NullSpecialAnimationFactory();
        self;
    }
    method getFactoryInstance_0() {
        $jci_NullSpecialAnimationFactory or org::allbinary::animation::NullSpecialAnimationFactory.jclinit;
        return $jsf_NullSpecialAnimationFactory__NULL_SPECIAL_ANIMATION_FACTORY;
    }
    method getInstance_1($instanceId is copy) {
        return JR.c('org::allbinary::animation::special::SpecialAnimation').getInstance_0();
    }
    method getInstanceAnimation_1($animationInterface is copy) {
        return JR.c('org::allbinary::animation::special::SpecialAnimation').getInstance_0();
    }
    method setInitialScale_1($scaleProperties is copy) {
    }
}


JR.register('org::allbinary::animation::NullSpecialAnimationFactory', org::allbinary::animation::NullSpecialAnimationFactory);

