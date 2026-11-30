# Generated Code Do Not Modify
# package org.allbinary.business.advertisement
use v6.d;
need JR;
need java::lang::Object;
my $jci_BottomLimiter;
my $jsf_BottomLimiter__instance = Any;

class org::allbinary::business::advertisement::BottomLimiter is java::lang::Object {
    has $.jf_bottom is rw = 0;
    has $.jf_deltaY is rw = 0;
    has $.jf_lower is rw = 0;
    has $.jf_higher is rw = 0;

    submethod TWEAK() { $jci_BottomLimiter or org::allbinary::business::advertisement::BottomLimiter.jclinit; }

    method jclinit() {
        return if $jci_BottomLimiter;
        $jci_BottomLimiter = True;
        $jsf_BottomLimiter__instance = JR.c('org::allbinary::business::advertisement::BottomLimiter').new.jinit_BottomLimiter_0();
    }
    method jsget_instance() is rw { $jci_BottomLimiter or org::allbinary::business::advertisement::BottomLimiter.jclinit; $jsf_BottomLimiter__instance }

    method initFields_BottomLimiter() {
        self;
    }
    method getInstance_0() {
        $jci_BottomLimiter or org::allbinary::business::advertisement::BottomLimiter.jclinit;
        return $jsf_BottomLimiter__instance;
    }
    method jinit_BottomLimiter_0() {
        self.jinit_Object_0();
        self.initFields_BottomLimiter();
        self;
    }
    method init_2($lower is copy, $higher is copy) {
        $!jf_lower = $lower;
        $!jf_higher = $higher;
    }
    method update_0() {
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        my $gameAdState = JR.c('org::allbinary::business::advertisement::GameAdStateFactory').getInstance_0().getCurrentInstance_0();
        if ($gameAdState.isShowingAt_0()) {
            $!jf_deltaY = $!jf_higher;
        } else {
            $!jf_deltaY = $!jf_lower;
        }
        $!jf_bottom = JR.i32($displayInfo.getLastHeight_0() - $!jf_deltaY);
    }
    method getDeltaY_0() {
        return $!jf_deltaY;
    }
    method getBottom_0() {
        return $!jf_bottom;
    }
}


JR.register('org::allbinary::business::advertisement::BottomLimiter', org::allbinary::business::advertisement::BottomLimiter);

