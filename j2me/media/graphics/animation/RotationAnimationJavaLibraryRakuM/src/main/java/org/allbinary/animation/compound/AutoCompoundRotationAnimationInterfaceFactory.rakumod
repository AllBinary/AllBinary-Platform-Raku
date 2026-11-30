# Generated Code Do Not Modify
# package org.allbinary.animation.compound
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::compound::CompoundAnimationInterfaceFactory;
my $jci_AutoCompoundRotationAnimationInterfaceFactory;

class org::allbinary::animation::compound::AutoCompoundRotationAnimationInterfaceFactory is org::allbinary::animation::compound::CompoundAnimationInterfaceFactory {

    submethod TWEAK() { $jci_AutoCompoundRotationAnimationInterfaceFactory or org::allbinary::animation::compound::AutoCompoundRotationAnimationInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_AutoCompoundRotationAnimationInterfaceFactory;
        $jci_AutoCompoundRotationAnimationInterfaceFactory = True;
        org::allbinary::animation::compound::CompoundAnimationInterfaceFactory.jclinit;
    }

    method initFields_AutoCompoundRotationAnimationInterfaceFactory() {
        self;
    }
    method jinit_AutoCompoundRotationAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray is copy, $animationBehaviorFactory is copy) {
        self.jinit_CompoundAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory);
        self.initFields_AutoCompoundRotationAnimationInterfaceFactory();
        self;
    }
    method createArray_1($size is copy) {
        return JR.newArray($size, Any);
    }
    method createAnimation_1($animationInterfaceArray is copy) {
        return JR.c('org::allbinary::animation::compound::AutoCompoundRotationAnimation').new.jinit_AutoCompoundRotationAnimation_2($animationInterfaceArray, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
    }
}


JR.register('org::allbinary::animation::compound::AutoCompoundRotationAnimationInterfaceFactory', org::allbinary::animation::compound::AutoCompoundRotationAnimationInterfaceFactory);

