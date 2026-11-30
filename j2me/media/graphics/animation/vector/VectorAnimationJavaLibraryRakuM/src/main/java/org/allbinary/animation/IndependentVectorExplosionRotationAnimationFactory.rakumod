# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface;
my $jci_IndependentVectorExplosionRotationAnimationFactory;

class org::allbinary::animation::IndependentVectorExplosionRotationAnimationFactory is java::lang::Object does org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface {
    has $.jf_framePoints is rw = Any;
    has $.jf_vectorInfo is rw = Any;
    has $.jf_basicColor is rw = Any;
    has $.jf_vectorAnimationFactoryInterface is rw = Any;
    has $.jf_vectorExplosionGenerator is rw = Any;

    submethod TWEAK() { $jci_IndependentVectorExplosionRotationAnimationFactory or org::allbinary::animation::IndependentVectorExplosionRotationAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_IndependentVectorExplosionRotationAnimationFactory;
        $jci_IndependentVectorExplosionRotationAnimationFactory = True;
    }

    method initFields_IndependentVectorExplosionRotationAnimationFactory() {
        $!jf_framePoints = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY_ARRAY_ARRAY;
        $!jf_vectorExplosionGenerator = JR.c('org::allbinary::animation::VectorExplosionGenerator').getInstance_0();
        self;
    }
    method jinit_IndependentVectorExplosionRotationAnimationFactory_3($vectorInfo is copy, $basicColor is copy, $vectorAnimationFactoryInterface is copy) {
        self.jinit_Object_0();
        self.initFields_IndependentVectorExplosionRotationAnimationFactory();
        $!jf_vectorInfo = $vectorInfo;
        $!jf_basicColor = $basicColor;
        $!jf_vectorAnimationFactoryInterface = $vectorAnimationFactoryInterface;
        self.init_0();
        self;
    }
    method init_0() {
        $!jf_framePoints = JR.c('org::allbinary::animation::VectorRotationGenerator').getInstance_0().getInstance_1($!jf_vectorInfo);
    }
    method getInstanceAnimation_1($animationInterface is copy) {
        my $frame = 0;
        if ((($animationInterface).defined)) {
            my $rotationAnimationInterface = $animationInterface;
            $frame = $rotationAnimationInterface.getFrame_0();
        }
        my $points = $!jf_vectorExplosionGenerator.getInstance_3($!jf_framePoints[$frame], 6, $!jf_vectorExplosionGenerator.jf_ROTATION);
        return $!jf_vectorAnimationFactoryInterface.getInstance_2($points, $!jf_basicColor);
    }
}


JR.register('org::allbinary::animation::IndependentVectorExplosionRotationAnimationFactory', org::allbinary::animation::IndependentVectorExplosionRotationAnimationFactory);

