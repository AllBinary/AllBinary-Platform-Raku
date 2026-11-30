# Generated Code Do Not Modify
# package org.allbinary.logic.util.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_NullEventListener;
my $jsf_NullEventListener__NULL_EVENT_LISTENER = Any;

class org::allbinary::logic::util::event::NullEventListener is java::lang::Object does org::allbinary::logic::util::event::EventListenerInterface {

    submethod TWEAK() { $jci_NullEventListener or org::allbinary::logic::util::event::NullEventListener.jclinit; }

    method jclinit() {
        return if $jci_NullEventListener;
        $jci_NullEventListener = True;
        $jsf_NullEventListener__NULL_EVENT_LISTENER = JR.c('org::allbinary::logic::util::event::NullEventListener').new.jinit_NullEventListener_0();
    }
    method jsget_NULL_EVENT_LISTENER() is rw { $jci_NullEventListener or org::allbinary::logic::util::event::NullEventListener.jclinit; $jsf_NullEventListener__NULL_EVENT_LISTENER }

    method initFields_NullEventListener() {
        self;
    }

    method jinit_NullEventListener_0() {
        self.jinit_Object_0();
        self.initFields_NullEventListener();
        self;
    }
    method onEvent_1($eventObject is copy) {
    }
}


JR.register('org::allbinary::logic::util::event::NullEventListener', org::allbinary::logic::util::event::NullEventListener);

