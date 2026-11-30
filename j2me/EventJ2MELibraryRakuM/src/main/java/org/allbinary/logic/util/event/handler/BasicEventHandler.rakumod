# Generated Code Do Not Modify
# package org.allbinary.logic.util.event.handler
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandlerInterface;
my $jci_BasicEventHandler;

class org::allbinary::logic::util::event::handler::BasicEventHandler is java::lang::Object does org::allbinary::logic::util::event::handler::BasicEventHandlerInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_eventStrings is rw = Any;
    has $.jf_eventListenerInterfaceList is rw = Any;

    submethod TWEAK() { $jci_BasicEventHandler or org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit; }

    method jclinit() {
        return if $jci_BasicEventHandler;
        $jci_BasicEventHandler = True;
    }

    method initFields_BasicEventHandler() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_eventStrings = JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0();
        self;
    }
    method jinit_BasicEventHandler_0() {
        self.jinit_Object_0();
        self.initFields_BasicEventHandler();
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
            self.addListenerInterface_1($eventListenerInterface);
        }
        }
    }
    method removeListeners_1($vector is copy) {
        my $eventListenerInterface = Any;
        my $size = $vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $eventListenerInterface = $vector.get_1($index);
            self.removeListener_1($eventListenerInterface);
        }
        }
    }
    method addListenerSingleThreaded_1($eventListenerInterface is copy) {
        if ((!$!jf_eventListenerInterfaceList.contains_1($eventListenerInterface))) {
            $!jf_eventListenerInterfaceList.add_1($eventListenerInterface);
        }
    }
    method addListenerInterface_1($eventListenerInterface is copy) {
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
    method fireEvent_1($eventObject is copy) {
        my $eventListenerInterface = Any;
        my $index = 0;
        while (($index < $!jf_eventListenerInterfaceList.size_0())) {
            {
                $eventListenerInterface = $!jf_eventListenerInterfaceList.get_1($index);
                self.process_2($eventObject, $eventListenerInterface);
                CATCH { default {
                    my $jcaughtN69616 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN69616, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN69616;
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_eventStrings.jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN69616);
                    }
                } }
            }
            JR.inc('INT', $index, 1);
        }
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        $eventListenerInterface.onEvent_1($eventObject);
    }
    method getEventListenerInterfaceListP_0() {
        return $!jf_eventListenerInterfaceList;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($!jf_eventStrings.jf_TOTAL_LISTENERS);
        $stringBuffer.appendint_1($!jf_eventListenerInterfaceList.size_0());
        my $eventListenerInterface = Any;
        my $index = 0;
        while (($index < $!jf_eventListenerInterfaceList.size_0())) {
            {
                $eventListenerInterface = $!jf_eventListenerInterfaceList.get_1($index);
                $stringBuffer.append_1($!jf_eventStrings.jf_LISTENER_LABEL);
                $stringBuffer.append_1($eventListenerInterface.toString_0());
                CATCH { default {
                    my $jcaughtN70341 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN70341, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN70341;
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_TOSTRING, $e);
                    } else {
                        JR.throw($jcaughtN70341);
                    }
                } }
            }
            JR.inc('INT', $index, 1);
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::logic::util::event::handler::BasicEventHandler', org::allbinary::logic::util::event::handler::BasicEventHandler);

