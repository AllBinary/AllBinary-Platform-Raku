# Generated Code Do Not Modify
# package org.allbinary.animation.vector
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
my $jci_LineAnimationFactory;

class org::allbinary::animation::vector::LineAnimationFactory is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface {
    has $.jf_basicColor is rw = Any;

    submethod TWEAK() { $jci_LineAnimationFactory or org::allbinary::animation::vector::LineAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_LineAnimationFactory;
        $jci_LineAnimationFactory = True;
    }

    method initFields_LineAnimationFactory() {
        self;
    }
    method jinit_LineAnimationFactory_1($basicColor is copy) {
        self.jinit_Object_0();
        self.initFields_LineAnimationFactory();
        $!jf_basicColor = $basicColor;
        self;
    }
    method getInstance_1($instanceId is copy) {
        return JR.c('org::allbinary::animation::vector::LineAnimation').new.jinit_LineAnimation_1($!jf_basicColor);
    }
    method setInitialScale_1($scaleProperties is copy) {
    }
}


JR.register('org::allbinary::animation::vector::LineAnimationFactory', org::allbinary::animation::vector::LineAnimationFactory);

