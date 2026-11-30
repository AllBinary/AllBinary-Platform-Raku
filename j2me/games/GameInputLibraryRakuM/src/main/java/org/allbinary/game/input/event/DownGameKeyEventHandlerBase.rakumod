# Generated Code Do Not Modify
# package org.allbinary.game.input.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_DownGameKeyEventHandlerBase;
my $jsf_DownGameKeyEventHandlerBase__TOTAL_LISTENERS = ' Total PlayerGameInput Listeners: ';
my $jsf_DownGameKeyEventHandlerBase__LISTENER_LABEL = ' PlayerGameInput Listener: ';

class org::allbinary::game::input::event::DownGameKeyEventHandlerBase is org::allbinary::logic::util::event::handler::BasicEventHandler {
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_DownGameKeyEventHandlerBase or org::allbinary::game::input::event::DownGameKeyEventHandlerBase.jclinit; }

    method jclinit() {
        return if $jci_DownGameKeyEventHandlerBase;
        $jci_DownGameKeyEventHandlerBase = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
    }
    method jsget_TOTAL_LISTENERS() is rw { $jci_DownGameKeyEventHandlerBase or org::allbinary::game::input::event::DownGameKeyEventHandlerBase.jclinit; $jsf_DownGameKeyEventHandlerBase__TOTAL_LISTENERS }
    method jsget_LISTENER_LABEL() is rw { $jci_DownGameKeyEventHandlerBase or org::allbinary::game::input::event::DownGameKeyEventHandlerBase.jclinit; $jsf_DownGameKeyEventHandlerBase__LISTENER_LABEL }

    method initFields_DownGameKeyEventHandlerBase() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_DownGameKeyEventHandlerBase_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_DownGameKeyEventHandlerBase();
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
    method fireEvent_1($eventObject is copy) {
        {
            my $index = $!jf_list.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            {
                my $playerGameInput = $!jf_list.jf_objectArray[$index];
                $playerGameInput.onDownGameKeyEvent_1($eventObject);
                CATCH { default {
                    my $jcaughtN68262 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN68262, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN68262;
                self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN68262);
                    }
                } }
            }
        }
        }
        self.org::allbinary::logic::util::event::handler::BasicEventHandler::fireEvent_1($eventObject);
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $downGameKeyEventListenerInterface = $eventListenerInterface;
        $downGameKeyEventListenerInterface.onDownGameKeyEvent_1($eventObject);
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.org::allbinary::logic::util::event::handler::BasicEventHandler::toString_0());
        $stringBuffer.append_1($jsf_DownGameKeyEventHandlerBase__TOTAL_LISTENERS);
        $stringBuffer.appendint_1($!jf_list.size_0());
        my $eventListenerInterface = Any;
        my $size = $!jf_list.size_0();
        my $index = 0;
        while (($index < $size)) {
            {
                $eventListenerInterface = $!jf_list.get_1($index);
                $stringBuffer.append_1($jsf_DownGameKeyEventHandlerBase__LISTENER_LABEL);
                $stringBuffer.append_1($eventListenerInterface.toString_0());
                CATCH { default {
                    my $jcaughtN69201 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN69201, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN69201;
                self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_TOSTRING, $e);
                    } else {
                        JR.throw($jcaughtN69201);
                    }
                } }
            }
            JR.inc('INT', $index, 1);
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::input::event::DownGameKeyEventHandlerBase', org::allbinary::game::input::event::DownGameKeyEventHandlerBase);

