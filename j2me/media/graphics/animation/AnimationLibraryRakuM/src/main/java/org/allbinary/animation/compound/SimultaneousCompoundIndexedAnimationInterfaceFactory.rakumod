# Generated Code Do Not Modify
# package org.allbinary.animation.compound
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::compound::CompoundAnimationInterfaceFactory;
my $jci_SimultaneousCompoundIndexedAnimationInterfaceFactory;

class org::allbinary::animation::compound::SimultaneousCompoundIndexedAnimationInterfaceFactory is org::allbinary::animation::compound::CompoundAnimationInterfaceFactory {

    submethod TWEAK() { $jci_SimultaneousCompoundIndexedAnimationInterfaceFactory or org::allbinary::animation::compound::SimultaneousCompoundIndexedAnimationInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_SimultaneousCompoundIndexedAnimationInterfaceFactory;
        $jci_SimultaneousCompoundIndexedAnimationInterfaceFactory = True;
        org::allbinary::animation::compound::CompoundAnimationInterfaceFactory.jclinit;
    }

    method initFields_SimultaneousCompoundIndexedAnimationInterfaceFactory() {
        self;
    }
    method jinit_SimultaneousCompoundIndexedAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray is copy, $animationBehaviorFactory is copy) {
        self.jinit_CompoundAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory);
        self.initFields_SimultaneousCompoundIndexedAnimationInterfaceFactory();
        self;
    }
    method createArray_1($size is copy) {
        return JR.newArray($size, Any);
    }
    method createAnimation_1($animationArray is copy) {
        return JR.c('org::allbinary::animation::compound::SimultaneousCompoundIndexedAnimation').new.jinit_SimultaneousCompoundIndexedAnimation_2($animationArray, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
    }
}


JR.register('org::allbinary::animation::compound::SimultaneousCompoundIndexedAnimationInterfaceFactory', org::allbinary::animation::compound::SimultaneousCompoundIndexedAnimationInterfaceFactory);

