# Generated Code Do Not Modify
# package org.allbinary.android.input.motion.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_AnalogControllerConfigurationEventHandler;
my $jsf_AnalogControllerConfigurationEventHandler__instance = Any;

class org::allbinary::android::input::motion::event::AnalogControllerConfigurationEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_AnalogControllerConfigurationEventHandler or org::allbinary::android::input::motion::event::AnalogControllerConfigurationEventHandler.jclinit; }

    method jclinit() {
        return if $jci_AnalogControllerConfigurationEventHandler;
        $jci_AnalogControllerConfigurationEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_AnalogControllerConfigurationEventHandler__instance = JR.c('org::allbinary::android::input::motion::event::AnalogControllerConfigurationEventHandler').new.jinit_AnalogControllerConfigurationEventHandler_0();
    }
    method jsget_instance() is rw { $jci_AnalogControllerConfigurationEventHandler or org::allbinary::android::input::motion::event::AnalogControllerConfigurationEventHandler.jclinit; $jsf_AnalogControllerConfigurationEventHandler__instance }

    method initFields_AnalogControllerConfigurationEventHandler() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method getInstance_0() {
        $jci_AnalogControllerConfigurationEventHandler or org::allbinary::android::input::motion::event::AnalogControllerConfigurationEventHandler.jclinit;
        return $jsf_AnalogControllerConfigurationEventHandler__instance;
    }
    method jinit_AnalogControllerConfigurationEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_AnalogControllerConfigurationEventHandler();
        self;
    }
    method addListener_1($analogControllerConfigurationEventListenerInterface is copy) {
        if ((!$!jf_list.contains_1($analogControllerConfigurationEventListenerInterface))) {
            $!jf_list.add_1($analogControllerConfigurationEventListenerInterface);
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
                $playerGameInput.onAnalogControllerConfigurationEvent_1($eventObject);
                CATCH { default {
                    my $jcaughtN67676 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN67676, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN67676;
                self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN67676);
                    }
                } }
            }
        }
        }
        self.org::allbinary::logic::util::event::handler::BasicEventHandler::fireEvent_1($eventObject);
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $analogControllerConfigurationEventListenerInterface = ($eventListenerInterface);
        $analogControllerConfigurationEventListenerInterface.onAnalogControllerConfigurationEvent_1($eventObject);
    }
}


JR.register('org::allbinary::android::input::motion::event::AnalogControllerConfigurationEventHandler', org::allbinary::android::input::motion::event::AnalogControllerConfigurationEventHandler);

