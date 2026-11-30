# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::VectorAnimationFactoryInterface;
my $jci_VectorAnimationFactory;

class org::allbinary::animation::VectorAnimationFactory is java::lang::Object does org::allbinary::animation::VectorAnimationFactoryInterface {

    submethod TWEAK() { $jci_VectorAnimationFactory or org::allbinary::animation::VectorAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_VectorAnimationFactory;
        $jci_VectorAnimationFactory = True;
    }

    method initFields_VectorAnimationFactory() {
        self;
    }

    method jinit_VectorAnimationFactory_0() {
        self.jinit_Object_0();
        self.initFields_VectorAnimationFactory();
        self;
    }
    method getInstance_2($points is copy, $basicColor is copy) {
        return JR.c('org::allbinary::animation::VectorAnimation').new.jinit_VectorAnimation_3($points, $basicColor, JR.c('org::allbinary::animation::AnimationBehavior').getInstance_0());
    }
}


JR.register('org::allbinary::animation::VectorAnimationFactory', org::allbinary::animation::VectorAnimationFactory);

