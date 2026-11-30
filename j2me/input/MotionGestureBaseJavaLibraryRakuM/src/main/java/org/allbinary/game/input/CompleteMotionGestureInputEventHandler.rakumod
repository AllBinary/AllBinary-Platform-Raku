# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_CompleteMotionGestureInputEventHandler;
my $jsf_CompleteMotionGestureInputEventHandler__SINGLETON = Any;

class org::allbinary::game::input::CompleteMotionGestureInputEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_CompleteMotionGestureInputEventHandler or org::allbinary::game::input::CompleteMotionGestureInputEventHandler.jclinit; }

    method jclinit() {
        return if $jci_CompleteMotionGestureInputEventHandler;
        $jci_CompleteMotionGestureInputEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_CompleteMotionGestureInputEventHandler__SINGLETON = JR.c('org::allbinary::game::input::CompleteMotionGestureInputEventHandler').new.jinit_CompleteMotionGestureInputEventHandler_0();
    }
    method jsget_SINGLETON() is rw { $jci_CompleteMotionGestureInputEventHandler or org::allbinary::game::input::CompleteMotionGestureInputEventHandler.jclinit; $jsf_CompleteMotionGestureInputEventHandler__SINGLETON }

    method initFields_CompleteMotionGestureInputEventHandler() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method getInstance_0() {
        $jci_CompleteMotionGestureInputEventHandler or org::allbinary::game::input::CompleteMotionGestureInputEventHandler.jclinit;
        return $jsf_CompleteMotionGestureInputEventHandler__SINGLETON;
    }
    method jinit_CompleteMotionGestureInputEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_CompleteMotionGestureInputEventHandler();
        self;
    }
    method addListener_1($completeMotionGestureInputEventListener is copy) {
        if ((!$!jf_list.contains_1($completeMotionGestureInputEventListener))) {
            $!jf_list.add_1($completeMotionGestureInputEventListener);
        }
    }
    method removeAllListeners_0() {
        $!jf_list.clear_0();
        self.org::allbinary::logic::util::event::handler::BasicEventHandler::removeAllListeners_0();
    }
    method removeListener_1($eventListenerInterface is copy) {
        $!jf_list.remove_1($eventListenerInterface);
        self.org::allbinary::logic::util::event::handler::BasicEventHandler::removeListener_1($eventListenerInterface);
    }
    method fireEvent_1($eventObject is copy) {
        {
            my $index = $!jf_list.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            {
                my $completeMotionGestureInputEventListener = $!jf_list.jf_objectArray[$index];
                $completeMotionGestureInputEventListener.onCompleteMotionGestureInputEvent_1($eventObject);
                CATCH { default {
                    my $jcaughtN67809 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN67809, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN67809;
                self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN67809);
                    }
                } }
            }
        }
        }
        self.org::allbinary::logic::util::event::handler::BasicEventHandler::fireEvent_1($eventObject);
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $completeMotionGestureInputEventListenerInterface = $eventListenerInterface;
        $completeMotionGestureInputEventListenerInterface.onCompleteMotionGestureInputEvent_1($eventObject);
    }
}


JR.register('org::allbinary::game::input::CompleteMotionGestureInputEventHandler', org::allbinary::game::input::CompleteMotionGestureInputEventHandler);

