# Generated Code Do Not Modify
# package org.allbinary.view.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_ViewPositionEventHandler;
my $jsf_ViewPositionEventHandler__SINGLETON = Any;

class org::allbinary::view::event::ViewPositionEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_ViewPositionEventHandler or org::allbinary::view::event::ViewPositionEventHandler.jclinit; }

    method jclinit() {
        return if $jci_ViewPositionEventHandler;
        $jci_ViewPositionEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_ViewPositionEventHandler__SINGLETON = JR.c('org::allbinary::view::event::ViewPositionEventHandler').new.jinit_ViewPositionEventHandler_0();
    }
    method jsget_SINGLETON() is rw { $jci_ViewPositionEventHandler or org::allbinary::view::event::ViewPositionEventHandler.jclinit; $jsf_ViewPositionEventHandler__SINGLETON }

    method initFields_ViewPositionEventHandler() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method getInstance_0() {
        $jci_ViewPositionEventHandler or org::allbinary::view::event::ViewPositionEventHandler.jclinit;
        return $jsf_ViewPositionEventHandler__SINGLETON;
    }
    method jinit_ViewPositionEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_ViewPositionEventHandler();
        self;
    }
    method addListener_1($layerInterface is copy) {
        if ((!$!jf_list.contains_1($layerInterface))) {
            $!jf_list.add_1($layerInterface);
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
                my $layerInterface = $!jf_list.jf_objectArray[$index];
                $layerInterface.onChangeEvent_1($eventObject);
                CATCH { default {
                    my $jcaughtN69694 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN69694, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN69694;
                self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN69694);
                    }
                } }
            }
        }
        }
        self.org::allbinary::logic::util::event::handler::BasicEventHandler::fireEvent_1($eventObject);
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $viewPositionEventListenerInterface = ($eventListenerInterface);
        $viewPositionEventListenerInterface.onChangeEvent_1($eventObject);
    }
}


JR.register('org::allbinary::view::event::ViewPositionEventHandler', org::allbinary::view::event::ViewPositionEventHandler);

