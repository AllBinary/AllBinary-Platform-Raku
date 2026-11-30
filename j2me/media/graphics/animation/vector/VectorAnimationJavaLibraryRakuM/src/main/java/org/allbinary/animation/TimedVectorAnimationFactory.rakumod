# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::VectorAnimationFactoryInterface;
my $jci_TimedVectorAnimationFactory;

class org::allbinary::animation::TimedVectorAnimationFactory is java::lang::Object does org::allbinary::animation::VectorAnimationFactoryInterface {

    submethod TWEAK() { $jci_TimedVectorAnimationFactory or org::allbinary::animation::TimedVectorAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_TimedVectorAnimationFactory;
        $jci_TimedVectorAnimationFactory = True;
    }

    method initFields_TimedVectorAnimationFactory() {
        self;
    }

    method jinit_TimedVectorAnimationFactory_0() {
        self.jinit_Object_0();
        self.initFields_TimedVectorAnimationFactory();
        self;
    }
    method getInstance_2($points is copy, $basicColor is copy) {
        return JR.c('org::allbinary::animation::TimedVectorAnimation').new.jinit_TimedVectorAnimation_3($points, $basicColor, JR.c('org::allbinary::animation::AnimationBehavior').getInstance_0());
    }
}


JR.register('org::allbinary::animation::TimedVectorAnimationFactory', org::allbinary::animation::TimedVectorAnimationFactory);

