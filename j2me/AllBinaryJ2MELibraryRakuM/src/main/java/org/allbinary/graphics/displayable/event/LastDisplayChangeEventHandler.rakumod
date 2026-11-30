# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_LastDisplayChangeEventHandler;
my $jsf_LastDisplayChangeEventHandler__SINGLETON = Any;

class org::allbinary::graphics::displayable::event::LastDisplayChangeEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {

    submethod TWEAK() { $jci_LastDisplayChangeEventHandler or org::allbinary::graphics::displayable::event::LastDisplayChangeEventHandler.jclinit; }

    method jclinit() {
        return if $jci_LastDisplayChangeEventHandler;
        $jci_LastDisplayChangeEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_LastDisplayChangeEventHandler__SINGLETON = JR.c('org::allbinary::graphics::displayable::event::LastDisplayChangeEventHandler').new.jinit_LastDisplayChangeEventHandler_0();
    }
    method jsget_SINGLETON() is rw { $jci_LastDisplayChangeEventHandler or org::allbinary::graphics::displayable::event::LastDisplayChangeEventHandler.jclinit; $jsf_LastDisplayChangeEventHandler__SINGLETON }

    method initFields_LastDisplayChangeEventHandler() {
        self;
    }
    method getInstance_0() {
        $jci_LastDisplayChangeEventHandler or org::allbinary::graphics::displayable::event::LastDisplayChangeEventHandler.jclinit;
        return $jsf_LastDisplayChangeEventHandler__SINGLETON;
    }
    method jinit_LastDisplayChangeEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_LastDisplayChangeEventHandler();
        self;
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $displayChangeEventListener = ($eventListenerInterface);
        $displayChangeEventListener.onDisplayChangeEvent_1($eventObject);
    }
}


JR.register('org::allbinary::graphics::displayable::event::LastDisplayChangeEventHandler', org::allbinary::graphics::displayable::event::LastDisplayChangeEventHandler);

