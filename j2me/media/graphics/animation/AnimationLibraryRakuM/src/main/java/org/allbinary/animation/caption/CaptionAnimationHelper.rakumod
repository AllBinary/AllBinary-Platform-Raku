# Generated Code Do Not Modify
# package org.allbinary.animation.caption
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::caption::CaptionAnimationHelperBase;
my $jci_CaptionAnimationHelper;

class org::allbinary::animation::caption::CaptionAnimationHelper is org::allbinary::animation::caption::CaptionAnimationHelperBase {
    has $.jf_timeHelper is rw = Any;
    has $.jf_textAnimation is rw = Any;
    has $.jf_captionAnimation is rw = Any;
    has $.jf_animation is rw = Any;

    submethod TWEAK() { $jci_CaptionAnimationHelper or org::allbinary::animation::caption::CaptionAnimationHelper.jclinit; }

    method jclinit() {
        return if $jci_CaptionAnimationHelper;
        $jci_CaptionAnimationHelper = True;
        org::allbinary::animation::caption::CaptionAnimationHelperBase.jclinit;
    }

    method initFields_CaptionAnimationHelper() {
        $!jf_timeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(620);
        $!jf_textAnimation = JR.c('org::allbinary::animation::text::TextAnimation').new.jinit_TextAnimation_2(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::animation::AnimationBehavior').getInstance_0());
        $!jf_animation = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
        self;
    }
    method jinit_CaptionAnimationHelper_5($captionAnimation is copy, $captionDx is copy, $captionDy is copy, $dx is copy, $dy is copy) {
        self.jinit_CaptionAnimationHelperBase_0();
        self.initFields_CaptionAnimationHelper();
        $!jf_captionAnimation = JR.c('org::allbinary::animation::caption::CaptionAnimation').new.jinit_CaptionAnimation_6($captionAnimation, $!jf_textAnimation, $captionDx, $captionDy, $dx, $dy);
        self;
    }
    method isShowing_0() {
        if ((JR.same($!jf_animation, $!jf_captionAnimation))) {
            return True;
        } else {
            return False;
        }
    }
    method tick_0() {
        if ($!jf_timeHelper.isTime_1(JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0().jf_startTime)) {
            $!jf_animation = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
        }
    }
    method update_2($message is copy, $basicColor is copy) {
        $!jf_textAnimation.setBasicColorP_1($basicColor);
        $!jf_textAnimation.setText_1($message);
        $!jf_animation = $!jf_captionAnimation;
        $!jf_timeHelper.setStartTimeTNT_0();
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $!jf_animation.paintXY_3($graphics, $x, $y);
    }
}


JR.register('org::allbinary::animation::caption::CaptionAnimationHelper', org::allbinary::animation::caption::CaptionAnimationHelper);

