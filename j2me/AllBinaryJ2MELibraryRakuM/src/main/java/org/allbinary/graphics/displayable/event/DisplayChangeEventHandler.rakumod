# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_DisplayChangeEventHandler;
my $jsf_DisplayChangeEventHandler__SINGLETON = Any;

class org::allbinary::graphics::displayable::event::DisplayChangeEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {

    submethod TWEAK() { $jci_DisplayChangeEventHandler or org::allbinary::graphics::displayable::event::DisplayChangeEventHandler.jclinit; }

    method jclinit() {
        return if $jci_DisplayChangeEventHandler;
        $jci_DisplayChangeEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_DisplayChangeEventHandler__SINGLETON = JR.c('org::allbinary::graphics::displayable::event::DisplayChangeEventHandler').new.jinit_DisplayChangeEventHandler_0();
    }
    method jsget_SINGLETON() is rw { $jci_DisplayChangeEventHandler or org::allbinary::graphics::displayable::event::DisplayChangeEventHandler.jclinit; $jsf_DisplayChangeEventHandler__SINGLETON }

    method initFields_DisplayChangeEventHandler() {
        self;
    }
    method getInstance_0() {
        $jci_DisplayChangeEventHandler or org::allbinary::graphics::displayable::event::DisplayChangeEventHandler.jclinit;
        return $jsf_DisplayChangeEventHandler__SINGLETON;
    }
    method jinit_DisplayChangeEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_DisplayChangeEventHandler();
        self;
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $displayChangeEventListener = ($eventListenerInterface);
        $displayChangeEventListener.onDisplayChangeEvent_1($eventObject);
    }
}


JR.register('org::allbinary::graphics::displayable::event::DisplayChangeEventHandler', org::allbinary::graphics::displayable::event::DisplayChangeEventHandler);

