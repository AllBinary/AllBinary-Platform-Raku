# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
my $jci_VectorRotationAnimationInterfaceFactory;

class org::allbinary::animation::VectorRotationAnimationInterfaceFactory is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface {
    has $.jf_currentPoints is rw = Any;
    has $.jf_basicColor is rw = Any;
    has $.jf_animationBehaviorFactory is rw = Any;

    submethod TWEAK() { $jci_VectorRotationAnimationInterfaceFactory or org::allbinary::animation::VectorRotationAnimationInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_VectorRotationAnimationInterfaceFactory;
        $jci_VectorRotationAnimationInterfaceFactory = True;
    }

    method initFields_VectorRotationAnimationInterfaceFactory() {
        $!jf_currentPoints = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY_ARRAY_ARRAY;
        $!jf_basicColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE;
        self;
    }
    method jinit_VectorRotationAnimationInterfaceFactory_3($currentPoints is copy, $basicColor is copy, $animationBehaviorFactory is copy) {
        self.jinit_Object_0();
        self.initFields_VectorRotationAnimationInterfaceFactory();
        $!jf_currentPoints = $currentPoints;
        self.setBasicColorP_1($basicColor);
        $!jf_animationBehaviorFactory = $animationBehaviorFactory;
        self;
    }
    method getInstance_1($instanceId is copy) {
        return JR.c('org::allbinary::animation::VectorRotationAnimation').new.jinit_VectorRotationAnimation_3($!jf_currentPoints, self.getBasicColorP_0(), $!jf_animationBehaviorFactory.getOrCreateInstance_0());
    }
    method setBasicColorP_1($basicColor is copy) {
        $!jf_basicColor = $basicColor;
    }
    method getBasicColorP_0() {
        return $!jf_basicColor;
    }
    method setInitialScale_1($scaleProperties is copy) {
    }
}


JR.register('org::allbinary::animation::VectorRotationAnimationInterfaceFactory', org::allbinary::animation::VectorRotationAnimationInterfaceFactory);

