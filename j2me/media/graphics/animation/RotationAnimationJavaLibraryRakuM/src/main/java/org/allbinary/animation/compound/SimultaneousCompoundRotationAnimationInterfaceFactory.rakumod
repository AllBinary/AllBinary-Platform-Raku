# Generated Code Do Not Modify
# package org.allbinary.animation.compound
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::compound::CompoundAnimationInterfaceFactory;
my $jci_SimultaneousCompoundRotationAnimationInterfaceFactory;

class org::allbinary::animation::compound::SimultaneousCompoundRotationAnimationInterfaceFactory is org::allbinary::animation::compound::CompoundAnimationInterfaceFactory {

    submethod TWEAK() { $jci_SimultaneousCompoundRotationAnimationInterfaceFactory or org::allbinary::animation::compound::SimultaneousCompoundRotationAnimationInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_SimultaneousCompoundRotationAnimationInterfaceFactory;
        $jci_SimultaneousCompoundRotationAnimationInterfaceFactory = True;
        org::allbinary::animation::compound::CompoundAnimationInterfaceFactory.jclinit;
    }

    method initFields_SimultaneousCompoundRotationAnimationInterfaceFactory() {
        self;
    }
    method jinit_SimultaneousCompoundRotationAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray is copy, $animationBehaviorFactory is copy) {
        self.jinit_CompoundAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory);
        self.initFields_SimultaneousCompoundRotationAnimationInterfaceFactory();
        if ((JR.same($animationBehaviorFactory, JR.c('org::allbinary::animation::AnimationBehaviorFactory').getInstance_0()))) {
            JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2('Using default AnimationBehaviorFactory with IndexedAnimationFactory', self);
        }
        self;
    }
    method createArray_1($size is copy) {
        return JR.newArray($size, Any);
    }
    method createAnimation_1($animationInterfaceArray is copy) {
        return JR.c('org::allbinary::animation::compound::SimultaneousCompoundRotationAnimation').new.jinit_SimultaneousCompoundRotationAnimation_2($animationInterfaceArray, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
    }
}


JR.register('org::allbinary::animation::compound::SimultaneousCompoundRotationAnimationInterfaceFactory', org::allbinary::animation::compound::SimultaneousCompoundRotationAnimationInterfaceFactory);

