# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
need org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface;
my $jci_SingletonAnimationInterfaceFactory;

class org::allbinary::animation::SingletonAnimationInterfaceFactory is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface does org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface {
    has $.jf_animationInterface is rw = Any;

    submethod TWEAK() { $jci_SingletonAnimationInterfaceFactory or org::allbinary::animation::SingletonAnimationInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_SingletonAnimationInterfaceFactory;
        $jci_SingletonAnimationInterfaceFactory = True;
    }

    method initFields_SingletonAnimationInterfaceFactory() {
        self;
    }
    method jinit_SingletonAnimationInterfaceFactory_1($animationInterface is copy) {
        self.jinit_Object_0();
        self.initFields_SingletonAnimationInterfaceFactory();
        $!jf_animationInterface = $animationInterface;
        self;
    }
    method getInstance_1($instanceId is copy) {
        return $!jf_animationInterface;
    }
    method getInstanceAnimation_1($animationInterface is copy) {
        return $!jf_animationInterface;
    }
    method setInitialScale_1($scaleProperties is copy) {
    }
}


JR.register('org::allbinary::animation::SingletonAnimationInterfaceFactory', org::allbinary::animation::SingletonAnimationInterfaceFactory);

