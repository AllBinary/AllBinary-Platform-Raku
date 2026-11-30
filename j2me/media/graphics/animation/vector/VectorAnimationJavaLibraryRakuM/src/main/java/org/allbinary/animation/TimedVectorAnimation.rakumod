# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::VectorAnimation;
my $jci_TimedVectorAnimation;

class org::allbinary::animation::TimedVectorAnimation is org::allbinary::animation::VectorAnimation {
    has $.jf_timeElapsedHelper is rw = Any;

    submethod TWEAK() { $jci_TimedVectorAnimation or org::allbinary::animation::TimedVectorAnimation.jclinit; }

    method jclinit() {
        return if $jci_TimedVectorAnimation;
        $jci_TimedVectorAnimation = True;
        org::allbinary::animation::VectorAnimation.jclinit;
    }

    method initFields_TimedVectorAnimation() {
        $!jf_timeElapsedHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(200);
        self;
    }
    method jinit_TimedVectorAnimation_3($currentPoints is copy, $basicColor is copy, $animationBehavior is copy) {
        self.jinit_VectorAnimation_3($currentPoints, $basicColor, $animationBehavior);
        self.initFields_TimedVectorAnimation();
        self;
    }
    method nextFrame_0() {
        if ($!jf_timeElapsedHelper.isTime_1(JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0().jf_startTime)) {
            self.org::allbinary::animation::VectorAnimation::nextFrame_0();
        }
    }
}


JR.register('org::allbinary::animation::TimedVectorAnimation', org::allbinary::animation::TimedVectorAnimation);

