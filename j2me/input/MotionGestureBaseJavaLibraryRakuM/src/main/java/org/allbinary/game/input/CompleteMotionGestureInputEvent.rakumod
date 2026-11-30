# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
need org::allbinary::game::input::CompleteMotionGestureInputInterface;
my $jci_CompleteMotionGestureInputEvent;

class org::allbinary::game::input::CompleteMotionGestureInputEvent is org::allbinary::logic::util::event::AllBinaryEventObject does org::allbinary::game::input::CompleteMotionGestureInputInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_motionGestureInput is rw = Any;

    submethod TWEAK() { $jci_CompleteMotionGestureInputEvent or org::allbinary::game::input::CompleteMotionGestureInputEvent.jclinit; }

    method jclinit() {
        return if $jci_CompleteMotionGestureInputEvent;
        $jci_CompleteMotionGestureInputEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_CompleteMotionGestureInputEvent() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_name = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_motionGestureInput = JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_NO_MOTION;
        self;
    }
    method jinit_CompleteMotionGestureInputEvent_2($name is copy, $motionGestureInput is copy) {
        self.jinit_AllBinaryEventObject_1($motionGestureInput);
        self.initFields_CompleteMotionGestureInputEvent();
        self.setName_1($name);
        {
            self.setMotionGestureInput_1($motionGestureInput);
            CATCH { default {
                my $jcaughtN67965 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67965, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67965;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'InputToGameKeyEventAction', $e);
                } else {
                    JR.throw($jcaughtN67965);
                }
            } }
        }
        self;
    }
    method setName_1($name is copy) {
        $!jf_name = $name;
    }
    method getName_0() {
        return $!jf_name;
    }
    method setMotionGestureInput_1($motionGestureInput is copy) {
        $!jf_motionGestureInput = $motionGestureInput;
    }
    method getMotionGestureInput_0() {
        return $!jf_motionGestureInput;
    }
}


JR.register('org::allbinary::game::input::CompleteMotionGestureInputEvent', org::allbinary::game::input::CompleteMotionGestureInputEvent);

