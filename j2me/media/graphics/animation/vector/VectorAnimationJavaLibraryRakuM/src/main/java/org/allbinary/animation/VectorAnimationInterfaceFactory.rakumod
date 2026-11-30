# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
my $jci_VectorAnimationInterfaceFactory;

class org::allbinary::animation::VectorAnimationInterfaceFactory is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface {
    has $.jf_currentPoints is rw = Any;
    has $.jf_basicColor is rw = Any;
    has $.jf_animationBehaviorFactory is rw = Any;

    submethod TWEAK() { $jci_VectorAnimationInterfaceFactory or org::allbinary::animation::VectorAnimationInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_VectorAnimationInterfaceFactory;
        $jci_VectorAnimationInterfaceFactory = True;
    }

    method initFields_VectorAnimationInterfaceFactory() {
        $!jf_basicColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE;
        self;
    }
    method jinit_VectorAnimationInterfaceFactory_3($currentPoints is copy, $basicColor is copy, $animationBehaviorFactory is copy) {
        self.jinit_Object_0();
        self.initFields_VectorAnimationInterfaceFactory();
        $!jf_currentPoints = $currentPoints;
        self.setBasicColorP_1($basicColor);
        $!jf_animationBehaviorFactory = $animationBehaviorFactory;
        self;
    }
    method getInstance_1($instanceId is copy) {
        return JR.c('org::allbinary::animation::VectorAnimation').new.jinit_VectorAnimation_3($!jf_currentPoints, self.getBasicColorP_0(), $!jf_animationBehaviorFactory.getOrCreateInstance_0());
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


JR.register('org::allbinary::animation::VectorAnimationInterfaceFactory', org::allbinary::animation::VectorAnimationInterfaceFactory);

