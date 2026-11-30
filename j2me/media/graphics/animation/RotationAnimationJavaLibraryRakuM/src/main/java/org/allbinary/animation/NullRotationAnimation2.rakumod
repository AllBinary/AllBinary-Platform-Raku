# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::NullRotationAnimation;
my $jci_NullRotationAnimation2;

class org::allbinary::animation::NullRotationAnimation2 is org::allbinary::animation::NullRotationAnimation {

    submethod TWEAK() { $jci_NullRotationAnimation2 or org::allbinary::animation::NullRotationAnimation2.jclinit; }

    method jclinit() {
        return if $jci_NullRotationAnimation2;
        $jci_NullRotationAnimation2 = True;
        org::allbinary::animation::NullRotationAnimation.jclinit;
    }

    method initFields_NullRotationAnimation2() {
        self;
    }
    method jinit_NullRotationAnimation2_0() {
        self.jinit_NullRotationAnimation_3(JR.c('org::allbinary::math::AngleInfo').getInstance_1(JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_QUARTER_TOTAL_ANGLE), JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1(4), JR.c('org::allbinary::animation::IndexedAnimationBehavior').new.jinit_IndexedAnimationBehavior_2(1, 250));
        self.initFields_NullRotationAnimation2();
        self;
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
    }
}


JR.register('org::allbinary::animation::NullRotationAnimation2', org::allbinary::animation::NullRotationAnimation2);

