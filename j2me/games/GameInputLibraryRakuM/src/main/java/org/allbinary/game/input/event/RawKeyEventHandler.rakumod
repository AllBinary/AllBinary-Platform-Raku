# Generated Code Do Not Modify
# package org.allbinary.game.input.event
use v6.d;
need JR;
need java::lang::Object;
my $jci_RawKeyEventHandler;
my $jsf_RawKeyEventHandler__instance = Any;
my $jsf_RawKeyEventHandler__TOTAL_LISTENERS = 'Total Listeners: ';
my $jsf_RawKeyEventHandler__LISTENER_LABEL = ' Listener: ';

class org::allbinary::game::input::event::RawKeyEventHandler is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_eventListenerInterfaceList is rw = Any;

    submethod TWEAK() { $jci_RawKeyEventHandler or org::allbinary::game::input::event::RawKeyEventHandler.jclinit; }

    method jclinit() {
        return if $jci_RawKeyEventHandler;
        $jci_RawKeyEventHandler = True;
        $jsf_RawKeyEventHandler__instance = JR.c('org::allbinary::game::input::event::RawKeyEventHandler').new.jinit_RawKeyEventHandler_0();
    }
    method jsget_instance() is rw { $jci_RawKeyEventHandler or org::allbinary::game::input::event::RawKeyEventHandler.jclinit; $jsf_RawKeyEventHandler__instance }
    method jsget_TOTAL_LISTENERS() is rw { $jci_RawKeyEventHandler or org::allbinary::game::input::event::RawKeyEventHandler.jclinit; $jsf_RawKeyEventHandler__TOTAL_LISTENERS }
    method jsget_LISTENER_LABEL() is rw { $jci_RawKeyEventHandler or org::allbinary::game::input::event::RawKeyEventHandler.jclinit; $jsf_RawKeyEventHandler__LISTENER_LABEL }

    method initFields_RawKeyEventHandler() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_RawKeyEventHandler or org::allbinary::game::input::event::RawKeyEventHandler.jclinit;
        return $jsf_RawKeyEventHandler__instance;
    }
    method jinit_RawKeyEventHandler_0() {
        self.jinit_Object_0();
        self.initFields_RawKeyEventHandler();
        $!jf_eventListenerInterfaceList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method removeAllListeners_0() {
        $!jf_eventListenerInterfaceList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
    }
    method addListeners_1($vector is copy) {
        my $eventListenerInterface = Any;
        my $size = $vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $eventListenerInterface = $vector.get_1($index);
            self.addListener_1($eventListenerInterface);
        }
        }
    }
    method addListenerSingleThreaded_1($eventListenerInterface is copy) {
        if ((!$!jf_eventListenerInterfaceList.contains_1($eventListenerInterface))) {
            $!jf_eventListenerInterfaceList.add_1($eventListenerInterface);
        }
    }
    method addListener_1($eventListenerInterface is copy) {
        if ((!$!jf_eventListenerInterfaceList.contains_1($eventListenerInterface))) {
            $!jf_eventListenerInterfaceList.add_1($eventListenerInterface);
        }
    }
    method removeListenerSingleThreaded_1($eventListenerInterface is copy) {
        $!jf_eventListenerInterfaceList.remove_1($eventListenerInterface);
    }
    method removeListener_1($eventListenerInterface is copy) {
        $!jf_eventListenerInterfaceList.remove_1($eventListenerInterface);
    }
    method fireEvent_3($keyCode is copy, $deviceId is copy, $repeated is copy) {
        my $eventListenerInterface = Any;
        my $index = 0;
        while (($index < $!jf_eventListenerInterfaceList.size_0())) {
            {
                $eventListenerInterface = $!jf_eventListenerInterfaceList.get_1($index);
                self.process_4($keyCode, $deviceId, $repeated, $eventListenerInterface);
                CATCH { default {
                    my $jcaughtN68941 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN68941, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN68941;
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN68941);
                    }
                } }
            }
            JR.inc('INT', $index, 1);
        }
    }
    method process_4($keyCode is copy, $deviceId is copy, $repeated is copy, $eventListenerInterface is copy) {
        $eventListenerInterface.onEventRaw_3($keyCode, $deviceId, $repeated);
    }
    method getEventListenerInterfaceListP_0() {
        return $!jf_eventListenerInterfaceList;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($jsf_RawKeyEventHandler__TOTAL_LISTENERS);
        $stringBuffer.appendint_1($!jf_eventListenerInterfaceList.size_0());
        my $eventListenerInterface = Any;
        my $index = 0;
        while (($index < $!jf_eventListenerInterfaceList.size_0())) {
            {
                $eventListenerInterface = $!jf_eventListenerInterfaceList.get_1($index);
                $stringBuffer.append_1($jsf_RawKeyEventHandler__LISTENER_LABEL);
                $stringBuffer.append_1($eventListenerInterface.toString_0());
                CATCH { default {
                    my $jcaughtN69858 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN69858, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN69858;
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_TOSTRING, $e);
                    } else {
                        JR.throw($jcaughtN69858);
                    }
                } }
            }
            JR.inc('INT', $index, 1);
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::input::event::RawKeyEventHandler', org::allbinary::game::input::event::RawKeyEventHandler);

