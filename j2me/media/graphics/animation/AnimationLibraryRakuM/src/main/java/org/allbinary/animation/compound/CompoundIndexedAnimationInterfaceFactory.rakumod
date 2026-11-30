# Generated Code Do Not Modify
# package org.allbinary.animation.compound
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::compound::CompoundAnimationInterfaceFactory;
my $jci_CompoundIndexedAnimationInterfaceFactory;

class org::allbinary::animation::compound::CompoundIndexedAnimationInterfaceFactory is org::allbinary::animation::compound::CompoundAnimationInterfaceFactory {

    submethod TWEAK() { $jci_CompoundIndexedAnimationInterfaceFactory or org::allbinary::animation::compound::CompoundIndexedAnimationInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_CompoundIndexedAnimationInterfaceFactory;
        $jci_CompoundIndexedAnimationInterfaceFactory = True;
        org::allbinary::animation::compound::CompoundAnimationInterfaceFactory.jclinit;
    }

    method initFields_CompoundIndexedAnimationInterfaceFactory() {
        self;
    }
    method jinit_CompoundIndexedAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray is copy, $animationBehaviorFactory is copy) {
        self.jinit_CompoundAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory);
        self.initFields_CompoundIndexedAnimationInterfaceFactory();
        self;
    }
    method createArray_1($size is copy) {
        return JR.newArray($size, Any);
    }
    method createAnimation_1($animationArray is copy) {
        return JR.c('org::allbinary::animation::compound::CompoundIndexedAnimation').new.jinit_CompoundIndexedAnimation_2($animationArray, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
    }
}


JR.register('org::allbinary::animation::compound::CompoundIndexedAnimationInterfaceFactory', org::allbinary::animation::compound::CompoundIndexedAnimationInterfaceFactory);

