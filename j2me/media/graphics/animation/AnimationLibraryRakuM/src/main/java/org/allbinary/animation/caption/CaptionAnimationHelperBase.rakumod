# Generated Code Do Not Modify
# package org.allbinary.animation.caption
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::Animation;
my $jci_CaptionAnimationHelperBase;
my $jsf_CaptionAnimationHelperBase__INSTANCE = Any;

class org::allbinary::animation::caption::CaptionAnimationHelperBase is org::allbinary::animation::Animation {

    submethod TWEAK() { $jci_CaptionAnimationHelperBase or org::allbinary::animation::caption::CaptionAnimationHelperBase.jclinit; }

    method jclinit() {
        return if $jci_CaptionAnimationHelperBase;
        $jci_CaptionAnimationHelperBase = True;
        org::allbinary::animation::Animation.jclinit;
        $jsf_CaptionAnimationHelperBase__INSTANCE = JR.c('org::allbinary::animation::caption::CaptionAnimationHelperBase').new.jinit_CaptionAnimationHelperBase_0();
    }
    method jsget_INSTANCE() is rw { $jci_CaptionAnimationHelperBase or org::allbinary::animation::caption::CaptionAnimationHelperBase.jclinit; $jsf_CaptionAnimationHelperBase__INSTANCE }

    method initFields_CaptionAnimationHelperBase() {
        self;
    }

    method jinit_CaptionAnimationHelperBase_0() {
        self.jinit_Animation_0();
        self.initFields_CaptionAnimationHelperBase();
        self;
    }
    method isShowing_0() {
        return False;
    }
    method tick_0() {
    }
    method update_2($message is copy, $basicColor is copy) {
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
    }
}


JR.register('org::allbinary::animation::caption::CaptionAnimationHelperBase', org::allbinary::animation::caption::CaptionAnimationHelperBase);

