# Generated Code Do Not Modify
# package org.allbinary.input.motion.touch.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent;
my $jci_ReleaseTouchInputToGameKeyEventAction;
my $jsf_ReleaseTouchInputToGameKeyEventAction__instance = Any;

class org::allbinary::input::motion::touch::action::ReleaseTouchInputToGameKeyEventAction is org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent {
    has $.jf_NONE is rw = Any;

    submethod TWEAK() { $jci_ReleaseTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::ReleaseTouchInputToGameKeyEventAction.jclinit; }

    method jclinit() {
        return if $jci_ReleaseTouchInputToGameKeyEventAction;
        $jci_ReleaseTouchInputToGameKeyEventAction = True;
        org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit;
        $jsf_ReleaseTouchInputToGameKeyEventAction__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_ReleaseTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::ReleaseTouchInputToGameKeyEventAction.jclinit; $jsf_ReleaseTouchInputToGameKeyEventAction__instance }

    method initFields_ReleaseTouchInputToGameKeyEventAction() {
        $!jf_NONE = JR.c('org::allbinary::game::input::GameKeyFactory').getInstance_0().jf_NONE;
        self;
    }
    method getInstance_0() {
        $jci_ReleaseTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::ReleaseTouchInputToGameKeyEventAction.jclinit;
        if ((JR.same($jsf_ReleaseTouchInputToGameKeyEventAction__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_ReleaseTouchInputToGameKeyEventAction__instance = JR.c('org::allbinary::input::motion::touch::action::ReleaseTouchInputToGameKeyEventAction').new.jinit_ReleaseTouchInputToGameKeyEventAction_0();
        }
        return $jsf_ReleaseTouchInputToGameKeyEventAction__instance;
    }
    method jinit_ReleaseTouchInputToGameKeyEventAction_0() {
        self.jinit_GameKeyCompleteMotionGestureInputEvent_3('Release Action', JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_RELEASED, JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        self.initFields_ReleaseTouchInputToGameKeyEventAction();
        {
            self.setGameKey_1($!jf_NONE);
            self.setGameKeyEvent_1(JR.c('org::allbinary::game::input::event::GameKeyEventFactory').getInstance_0().getInstanceForInput_2(self, $!jf_NONE));
            CATCH { default {
                my $jcaughtN68236 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68236, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68236;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            self.jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_CONSTRUCTOR, $e);
                } else {
                    JR.throw($jcaughtN68236);
                }
            } }
        }
        self;
    }
    method update_0() {
    }
}


JR.register('org::allbinary::input::motion::touch::action::ReleaseTouchInputToGameKeyEventAction', org::allbinary::input::motion::touch::action::ReleaseTouchInputToGameKeyEventAction);

