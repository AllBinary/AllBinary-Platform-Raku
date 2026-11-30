# Generated Code Do Not Modify
# package org.allbinary.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_TouchJ2ME;

class org::allbinary::input::TouchJ2ME is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_DEVICE_ID is rw = 0;
    has $.jf_motionRecognizer is rw = Any;

    submethod TWEAK() { $jci_TouchJ2ME or org::allbinary::input::TouchJ2ME.jclinit; }

    method jclinit() {
        return if $jci_TouchJ2ME;
        $jci_TouchJ2ME = True;
    }

    method initFields_TouchJ2ME() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_DEVICE_ID = 0;
        $!jf_motionRecognizer = JR.c('org::allbinary::input::motion::AllMotionRecognizer').new.jinit_AllMotionRecognizer_0();
        self;
    }
    method jinit_TouchJ2ME_0() {
        self.jinit_Object_0();
        self.initFields_TouchJ2ME();
        my $motionGesturesHandler = $!jf_motionRecognizer.getMotionGestureRecognizer_0().getMotionGesturesHandler_0();
        $motionGesturesHandler.addListenerInterface_1(JR.c('org::allbinary::input::motion::gesture::observer::GameMotionGestureListener').new.jinit_GameMotionGestureListener_1(JR.c('org::allbinary::input::motion::gesture::observer::MotionGestureReceiveInterfaceFactory').getInstance_0()));
        self;
    }
    method pointerDragged_2($x is copy, $y is copy) {
        {
            $!jf_motionRecognizer.processDraggedMotionEvent_4($x, $y, $!jf_DEVICE_ID, 0);
            CATCH { default {
                my $jcaughtN68606 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68606, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68606;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'pointerDragged', $e);
                } else {
                    JR.throw($jcaughtN68606);
                }
            } }
        }
    }
    method pointerPressed_2($x is copy, $y is copy) {
        {
            $!jf_motionRecognizer.processStartMotionEvent_4($x, $y, $!jf_DEVICE_ID, 0);
            CATCH { default {
                my $jcaughtN68863 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68863, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68863;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'pointerPressed', $e);
                } else {
                    JR.throw($jcaughtN68863);
                }
            } }
        }
    }
    method pointerReleased_2($x is copy, $y is copy) {
        {
            $!jf_motionRecognizer.processEndMotionEvent_4($x, $y, $!jf_DEVICE_ID, 0);
            CATCH { default {
                my $jcaughtN69120 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69120, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69120;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'pointerReleased', $e);
                } else {
                    JR.throw($jcaughtN69120);
                }
            } }
        }
    }
}


JR.register('org::allbinary::input::TouchJ2ME', org::allbinary::input::TouchJ2ME);

