# Generated Code Do Not Modify
# package org.allbinary.animation.compound
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::compound::CompoundAnimationInterfaceFactory;
my $jci_CompoundRotationAnimationInterfaceFactory;

class org::allbinary::animation::compound::CompoundRotationAnimationInterfaceFactory is org::allbinary::animation::compound::CompoundAnimationInterfaceFactory {

    submethod TWEAK() { $jci_CompoundRotationAnimationInterfaceFactory or org::allbinary::animation::compound::CompoundRotationAnimationInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_CompoundRotationAnimationInterfaceFactory;
        $jci_CompoundRotationAnimationInterfaceFactory = True;
        org::allbinary::animation::compound::CompoundAnimationInterfaceFactory.jclinit;
    }

    method initFields_CompoundRotationAnimationInterfaceFactory() {
        self;
    }
    method jinit_CompoundRotationAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray is copy, $animationBehaviorFactory is copy) {
        self.jinit_CompoundAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory);
        self.initFields_CompoundRotationAnimationInterfaceFactory();
        if ((JR.same($animationBehaviorFactory, JR.c('org::allbinary::animation::AnimationBehaviorFactory').getInstance_0()))) {
            JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2('Using default AnimationBehaviorFactory with IndexedAnimationFactory', self);
        }
        self;
    }
    method createArray_1($size is copy) {
        return JR.newArray($size, Any);
    }
    method createAnimation_1($animationInterfaceArray is copy) {
        return JR.c('org::allbinary::animation::compound::CompoundRotationAnimation').new.jinit_CompoundRotationAnimation_2($animationInterfaceArray, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
    }
}


JR.register('org::allbinary::animation::compound::CompoundRotationAnimationInterfaceFactory', org::allbinary::animation::compound::CompoundRotationAnimationInterfaceFactory);

