# Generated Code Do Not Modify
# package org.allbinary.logic.util.event
use v6.d;
need JR;
need java::lang::Object;
my $jci_EventStrings;
my $jsf_EventStrings__instance = Any;

class org::allbinary::logic::util::event::EventStrings is java::lang::Object {
    has $.jf_PERFORMANCE_MESSAGE is rw = Any;
    has $.jf_TOTAL_LISTENERS is rw = Any;
    has $.jf_LISTENER_LABEL is rw = Any;
    has $.jf_FIRE_EVENT is rw = Any;

    submethod TWEAK() { $jci_EventStrings or org::allbinary::logic::util::event::EventStrings.jclinit; }

    method jclinit() {
        return if $jci_EventStrings;
        $jci_EventStrings = True;
        $jsf_EventStrings__instance = JR.c('org::allbinary::logic::util::event::EventStrings').new.jinit_EventStrings_0();
    }
    method jsget_instance() is rw { $jci_EventStrings or org::allbinary::logic::util::event::EventStrings.jclinit; $jsf_EventStrings__instance }

    method initFields_EventStrings() {
        $!jf_PERFORMANCE_MESSAGE = 'Use Custom onEvent Methods for needed optimization';
        $!jf_TOTAL_LISTENERS = 'Total Listeners: ';
        $!jf_LISTENER_LABEL = ' Listener: ';
        $!jf_FIRE_EVENT = 'fireEvent';
        self;
    }

    method jinit_EventStrings_0() {
        self.jinit_Object_0();
        self.initFields_EventStrings();
        self;
    }
    method getInstance_0() {
        $jci_EventStrings or org::allbinary::logic::util::event::EventStrings.jclinit;
        return $jsf_EventStrings__instance;
    }
}


JR.register('org::allbinary::logic::util::event::EventStrings', org::allbinary::logic::util::event::EventStrings);

