# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface;
my $jci_VectorExplosionAnimationFactory;

class org::allbinary::animation::VectorExplosionAnimationFactory is java::lang::Object does org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface {
    has $.jf_vectorExplosionGenerator is rw = Any;
    has $.jf_basicColor is rw = Any;
    has $.jf_animationBehaviorFactory is rw = Any;

    submethod TWEAK() { $jci_VectorExplosionAnimationFactory or org::allbinary::animation::VectorExplosionAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_VectorExplosionAnimationFactory;
        $jci_VectorExplosionAnimationFactory = True;
    }

    method initFields_VectorExplosionAnimationFactory() {
        $!jf_vectorExplosionGenerator = JR.c('org::allbinary::animation::VectorExplosionGenerator').getInstance_0();
        $!jf_basicColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE;
        self;
    }
    method jinit_VectorExplosionAnimationFactory_2($basicColor is copy, $animationBehaviorFactory is copy) {
        self.jinit_Object_0();
        self.initFields_VectorExplosionAnimationFactory();
        $!jf_animationBehaviorFactory = $animationBehaviorFactory;
        self.setBasicColorP_1($basicColor);
        self;
    }
    method getInstanceAnimation_1($animationInterface is copy) {
        my $vectorRotationAnimationInterface = $animationInterface;
        my $frame = $vectorRotationAnimationInterface.getFrame_0();
        my $framePoints = $vectorRotationAnimationInterface.getPoints_1($frame);
        my $points = $!jf_vectorExplosionGenerator.getInstance_3($framePoints, 6, $!jf_vectorExplosionGenerator.jf_ROTATION);
        return JR.c('org::allbinary::animation::VectorRotationAnimation').new.jinit_VectorRotationAnimation_3($points, self.getBasicColorP_0(), $!jf_animationBehaviorFactory.getOrCreateInstance_0());
    }
    method setBasicColorP_1($basicColor is copy) {
        $!jf_basicColor = $basicColor;
    }
    method getBasicColorP_0() {
        return $!jf_basicColor;
    }
}


JR.register('org::allbinary::animation::VectorExplosionAnimationFactory', org::allbinary::animation::VectorExplosionAnimationFactory);

