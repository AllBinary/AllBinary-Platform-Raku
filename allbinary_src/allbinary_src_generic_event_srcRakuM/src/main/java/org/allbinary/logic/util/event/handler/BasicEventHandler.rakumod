# Generated Code Do Not Modify
# package org.allbinary.logic.util.event.handler
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandlerInterface;
my $jci_BasicEventHandler;
my $jsf_BasicEventHandler__PERFORMANCE_MESSAGE = 'Use Custom onEvent Methods for needed optimization';

class org::allbinary::logic::util::event::handler::BasicEventHandler is java::lang::Object does org::allbinary::logic::util::event::handler::BasicEventHandlerInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_eventListenerInterfaceList is rw = Any;

    submethod TWEAK() { $jci_BasicEventHandler or org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit; }

    method jclinit() {
        return if $jci_BasicEventHandler;
        $jci_BasicEventHandler = True;
    }
    method jsget_PERFORMANCE_MESSAGE() is rw { $jci_BasicEventHandler or org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit; $jsf_BasicEventHandler__PERFORMANCE_MESSAGE }

    method initFields_BasicEventHandler() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_BasicEventHandler_0() {
        self.jinit_Object_0();
        self.initFields_BasicEventHandler();
        $!jf_eventListenerInterfaceList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $LISTENER = ' Listener: ';
        $stringBuffer.append_1('Total Listeners: ');
        $stringBuffer.appendint_1($!jf_eventListenerInterfaceList.size_0());
        my $eventListenerInterface = Any;
        my $index = 0;
        while (($index < $!jf_eventListenerInterfaceList.size_0())) {
            {
                $eventListenerInterface = $!jf_eventListenerInterfaceList.jf_objectArray[$index];
                $stringBuffer.append_1($LISTENER);
                $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($eventListenerInterface));
                CATCH { default {
                    my $jcaughtN68505 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN68505, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN68505;
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_TOSTRING, $e);
                    } else {
                        JR.throw($jcaughtN68505);
                    }
                } }
            }
            JR.inc('INT', $index, 1);
        }
        return $stringBuffer.toString_0();
    }
    method removeAllListeners_0() {
        $!jf_eventListenerInterfaceList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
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
        my $index = 0;
        my $eventListenerInterface = Any;
        while (($index < $!jf_eventListenerInterfaceList.size_0())) {
            {
                $eventListenerInterface = $!jf_eventListenerInterfaceList.jf_objectArray[$index];
                self.process_2($eventObject, $eventListenerInterface);
                CATCH { default {
                    my $jcaughtN69484 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN69484, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN69484;
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN69484);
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
}


JR.register('org::allbinary::logic::util::event::handler::BasicEventHandler', org::allbinary::logic::util::event::handler::BasicEventHandler);

