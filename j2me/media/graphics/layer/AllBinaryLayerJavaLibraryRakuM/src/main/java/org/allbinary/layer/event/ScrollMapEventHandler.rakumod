# Generated Code Do Not Modify
# package org.allbinary.layer.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_ScrollMapEventHandler;
my $jsf_ScrollMapEventHandler__SINGLETON = Any;

class org::allbinary::layer::event::ScrollMapEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {

    submethod TWEAK() { $jci_ScrollMapEventHandler or org::allbinary::layer::event::ScrollMapEventHandler.jclinit; }

    method jclinit() {
        return if $jci_ScrollMapEventHandler;
        $jci_ScrollMapEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_ScrollMapEventHandler__SINGLETON = JR.c('org::allbinary::layer::event::ScrollMapEventHandler').new.jinit_ScrollMapEventHandler_0();
    }
    method jsget_SINGLETON() is rw { $jci_ScrollMapEventHandler or org::allbinary::layer::event::ScrollMapEventHandler.jclinit; $jsf_ScrollMapEventHandler__SINGLETON }

    method initFields_ScrollMapEventHandler() {
        self;
    }
    method jinit_ScrollMapEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_ScrollMapEventHandler();
        self;
    }
    method getInstance_0() {
        $jci_ScrollMapEventHandler or org::allbinary::layer::event::ScrollMapEventHandler.jclinit;
        return $jsf_ScrollMapEventHandler__SINGLETON;
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $scrollMapEventListenerInterface = ($eventListenerInterface);
        $scrollMapEventListenerInterface.onMoveEvent_1($eventObject);
    }
}


JR.register('org::allbinary::layer::event::ScrollMapEventHandler', org::allbinary::layer::event::ScrollMapEventHandler);

