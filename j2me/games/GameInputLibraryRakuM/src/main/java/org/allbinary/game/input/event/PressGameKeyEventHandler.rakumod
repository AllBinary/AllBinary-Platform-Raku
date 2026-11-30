# Generated Code Do Not Modify
# package org.allbinary.game.input.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_PressGameKeyEventHandler;
my $jsf_PressGameKeyEventHandler__instance = Any;

class org::allbinary::game::input::event::PressGameKeyEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_PressGameKeyEventHandler or org::allbinary::game::input::event::PressGameKeyEventHandler.jclinit; }

    method jclinit() {
        return if $jci_PressGameKeyEventHandler;
        $jci_PressGameKeyEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_PressGameKeyEventHandler__instance = JR.c('org::allbinary::game::input::event::PressGameKeyEventHandler').new.jinit_PressGameKeyEventHandler_0();
    }
    method jsget_instance() is rw { $jci_PressGameKeyEventHandler or org::allbinary::game::input::event::PressGameKeyEventHandler.jclinit; $jsf_PressGameKeyEventHandler__instance }

    method initFields_PressGameKeyEventHandler() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method getInstance_0() {
        $jci_PressGameKeyEventHandler or org::allbinary::game::input::event::PressGameKeyEventHandler.jclinit;
        return $jsf_PressGameKeyEventHandler__instance;
    }
    method jinit_PressGameKeyEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_PressGameKeyEventHandler();
        self;
    }
    method addListener_1($playerGameInput is copy) {
        if ((!$!jf_list.contains_1($playerGameInput))) {
            $!jf_list.add_1($playerGameInput);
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
                my $playerGameInput = $!jf_list.jf_objectArray[$index];
                $playerGameInput.onPressGameKeyEvent_1($eventObject);
                CATCH { default {
                    my $jcaughtN68953 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN68953, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN68953;
                self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN68953);
                    }
                } }
            }
        }
        }
        self.org::allbinary::logic::util::event::handler::BasicEventHandler::fireEvent_1($eventObject);
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $pressGameKeyEventListenerInterface = ($eventListenerInterface);
        $pressGameKeyEventListenerInterface.onPressGameKeyEvent_1($eventObject);
    }
}


JR.register('org::allbinary::game::input::event::PressGameKeyEventHandler', org::allbinary::game::input::event::PressGameKeyEventHandler);

