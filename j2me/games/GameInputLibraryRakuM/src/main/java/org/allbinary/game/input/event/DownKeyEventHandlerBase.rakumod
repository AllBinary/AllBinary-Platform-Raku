# Generated Code Do Not Modify
# package org.allbinary.game.input.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_DownKeyEventHandlerBase;
my $jsf_DownKeyEventHandlerBase__TOTAL_LISTENERS = ' Total PlayerGameInput Listeners: ';
my $jsf_DownKeyEventHandlerBase__LISTENER_LABEL = ' PlayerGameInput Listener: ';

class org::allbinary::game::input::event::DownKeyEventHandlerBase is org::allbinary::logic::util::event::handler::BasicEventHandler {
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_DownKeyEventHandlerBase or org::allbinary::game::input::event::DownKeyEventHandlerBase.jclinit; }

    method jclinit() {
        return if $jci_DownKeyEventHandlerBase;
        $jci_DownKeyEventHandlerBase = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
    }
    method jsget_TOTAL_LISTENERS() is rw { $jci_DownKeyEventHandlerBase or org::allbinary::game::input::event::DownKeyEventHandlerBase.jclinit; $jsf_DownKeyEventHandlerBase__TOTAL_LISTENERS }
    method jsget_LISTENER_LABEL() is rw { $jci_DownKeyEventHandlerBase or org::allbinary::game::input::event::DownKeyEventHandlerBase.jclinit; $jsf_DownKeyEventHandlerBase__LISTENER_LABEL }

    method initFields_DownKeyEventHandlerBase() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_DownKeyEventHandlerBase_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_DownKeyEventHandlerBase();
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
    method removeListenerSingleThreaded_1($eventListenerInterface is copy) {
        $!jf_list.remove_1($eventListenerInterface);
        self.org::allbinary::logic::util::event::handler::BasicEventHandler::removeListenerSingleThreaded_1($eventListenerInterface);
    }
    method removeListener_1($eventListenerInterface is copy) {
        $!jf_list.remove_1($eventListenerInterface);
        self.org::allbinary::logic::util::event::handler::BasicEventHandler::removeListener_1($eventListenerInterface);
    }
    method fireEventI_1($eventObject is copy) {
        {
            my $index = $!jf_list.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            {
                my $playerGameInput = $!jf_list.jf_objectArray[$index];
                $playerGameInput.onDownKey_1($eventObject);
                CATCH { default {
                    my $jcaughtN68402 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN68402, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN68402;
                self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN68402);
                    }
                } }
            }
        }
        }
        my $index = 0;
        my $eventListenerInterface = Any;
        while (($index < self.jf_eventListenerInterfaceList.size_0())) {
            {
                $eventListenerInterface = self.jf_eventListenerInterfaceList.get_1($index);
                self.processI_2($eventObject, $eventListenerInterface);
                CATCH { default {
                    my $jcaughtN68761 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN68761, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN68761;
                self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN68761);
                    }
                } }
            }
            JR.inc('INT', $index, 1);
        }
    }
    method fireEventForGameKeyEvent_1($eventObject is copy) {
        my $size = $!jf_list.size_0();
        {
            my $index = $size;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            {
                my $playerGameInput = $!jf_list.jf_objectArray[$index];
                $playerGameInput.onDownKeyEvent_1($eventObject);
                CATCH { default {
                    my $jcaughtN69152 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN69152, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN69152;
                self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN69152);
                    }
                } }
            }
        }
        }
        my $index = 0;
        my $eventListenerInterface = Any;
        while (($index < self.jf_eventListenerInterfaceList.size_0())) {
            {
                $eventListenerInterface = self.jf_eventListenerInterfaceList.get_1($index);
                self.processEvent_2($eventObject, $eventListenerInterface);
                CATCH { default {
                    my $jcaughtN69496 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN69496, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN69496;
                self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN69496);
                    }
                } }
            }
            JR.inc('INT', $index, 1);
        }
    }
    method processI_2($eventObject is copy, $eventListenerInterface is copy) {
        my $downKeyEventListenerInterface = $eventListenerInterface;
        $downKeyEventListenerInterface.onDownKey_1($eventObject);
    }
    method processEvent_2($eventObject is copy, $eventListenerInterface is copy) {
        my $downKeyEventListenerInterface = $eventListenerInterface;
        $downKeyEventListenerInterface.onDownKeyEvent_1($eventObject);
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.org::allbinary::logic::util::event::handler::BasicEventHandler::toString_0());
        $stringBuffer.append_1($jsf_DownKeyEventHandlerBase__TOTAL_LISTENERS);
        $stringBuffer.appendint_1($!jf_list.size_0());
        my $eventListenerInterface = Any;
        {
            my $index = 0;
            loop (; ($index < $!jf_list.size_0()); JR.inc('INT', $index, 1)) {
            {
                $eventListenerInterface = $!jf_list.get_1($index);
                $stringBuffer.append_1($jsf_DownKeyEventHandlerBase__LISTENER_LABEL);
                $stringBuffer.append_1($eventListenerInterface.toString_0());
                CATCH { default {
                    my $jcaughtN70450 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN70450, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN70450;
                self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_TOSTRING, $e);
                    } else {
                        JR.throw($jcaughtN70450);
                    }
                } }
            }
        }
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::input::event::DownKeyEventHandlerBase', org::allbinary::game::input::event::DownKeyEventHandlerBase);

