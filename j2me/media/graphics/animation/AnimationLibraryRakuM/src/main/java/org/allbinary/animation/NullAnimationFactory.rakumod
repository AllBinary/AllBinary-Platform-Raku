# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
need org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface;
need org::allbinary::animation::Animation;
my $jci_NullAnimationFactory;
my $jsf_NullAnimationFactory__NULL_NOT_FOR_USE_ANIMATION_FACTORY = Any;
my $jsf_NullAnimationFactory__NULL_ANIMATION_FACTORY = Any;
my $jci_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1;

class org::allbinary::animation::NullAnimationFactory is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface does org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface {
    has $.jf_NULL_ANIMATION is rw = Any;
    has $.jf_EMPTY_ARRAY is rw = Any;

    submethod TWEAK() { $jci_NullAnimationFactory or org::allbinary::animation::NullAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_NullAnimationFactory;
        $jci_NullAnimationFactory = True;
        $jsf_NullAnimationFactory__NULL_NOT_FOR_USE_ANIMATION_FACTORY = JR.c('org::allbinary::animation::NullAnimationFactory').new.jinit_NullAnimationFactory_0();
        $jsf_NullAnimationFactory__NULL_ANIMATION_FACTORY = JR.c('org::allbinary::animation::NullAnimationFactory').new.jinit_NullAnimationFactory_0();
    }
    method jsget_NULL_NOT_FOR_USE_ANIMATION_FACTORY() is rw { $jci_NullAnimationFactory or org::allbinary::animation::NullAnimationFactory.jclinit; $jsf_NullAnimationFactory__NULL_NOT_FOR_USE_ANIMATION_FACTORY }
    method jsget_NULL_ANIMATION_FACTORY() is rw { $jci_NullAnimationFactory or org::allbinary::animation::NullAnimationFactory.jclinit; $jsf_NullAnimationFactory__NULL_ANIMATION_FACTORY }

    method initFields_NullAnimationFactory() {
        $!jf_NULL_ANIMATION = JR.c('org::allbinary::animation::NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1').new.jinit_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1_0();
        $!jf_EMPTY_ARRAY = JR.newArray(0, Any);
        self;
    }
    method jinit_NullAnimationFactory_0() {
        self.jinit_Object_0();
        self.initFields_NullAnimationFactory();
        self;
    }
    method getFactoryInstance_0() {
        $jci_NullAnimationFactory or org::allbinary::animation::NullAnimationFactory.jclinit;
        return $jsf_NullAnimationFactory__NULL_ANIMATION_FACTORY;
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

class org::allbinary::animation::NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1 is org::allbinary::animation::Animation {

    submethod TWEAK() { $jci_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1 or org::allbinary::animation::NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1.jclinit; }

    method jclinit() {
        return if $jci_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1;
        $jci_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1 = True;
        org::allbinary::animation::Animation.jclinit;
    }

    method initFields_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1() {
        self;
    }
        method jinit_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1_0() {
            self.jinit_Animation_0();
            self.initFields_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1();
            self;
        }
        method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        }
}


JR.register('org::allbinary::animation::NullAnimationFactory', org::allbinary::animation::NullAnimationFactory);
JR.register('org::allbinary::animation::NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1', org::allbinary::animation::NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1);

