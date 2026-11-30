# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
my $jci_AnimationInterfaceFactoryInterfaceComposite;

class org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface {
    has $.jf_animationInterfaceFactoryInterfaceArray is rw = Any;

    submethod TWEAK() { $jci_AnimationInterfaceFactoryInterfaceComposite or org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite.jclinit; }

    method jclinit() {
        return if $jci_AnimationInterfaceFactoryInterfaceComposite;
        $jci_AnimationInterfaceFactoryInterfaceComposite = True;
    }

    method initFields_AnimationInterfaceFactoryInterfaceComposite() {
        self;
    }
    method jinit_AnimationInterfaceFactoryInterfaceComposite_1($basicAnimationInterfaceFactoryInterfaceArray is copy) {
        self.jinit_Object_0();
        self.initFields_AnimationInterfaceFactoryInterfaceComposite();
        $!jf_animationInterfaceFactoryInterfaceArray = $basicAnimationInterfaceFactoryInterfaceArray;
        self;
    }
    method getInstance_1($instanceId is copy) {
        return JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
    }
    method getAnimationInterfaceFactoryInterfaceArray_0() {
        return $!jf_animationInterfaceFactoryInterfaceArray;
    }
    method setInitialScale_1($scaleProperties is copy) {
    }
}


JR.register('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite', org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite);

