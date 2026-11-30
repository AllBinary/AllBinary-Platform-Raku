# Generated Code Do Not Modify
# package org.allbinary.game.tracking
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObjectFactoryInterface;
my $jci_TrackingEventFactory;

class org::allbinary::game::tracking::TrackingEventFactory is java::lang::Object does org::allbinary::logic::util::event::AllBinaryEventObjectFactoryInterface {

    submethod TWEAK() { $jci_TrackingEventFactory or org::allbinary::game::tracking::TrackingEventFactory.jclinit; }

    method jclinit() {
        return if $jci_TrackingEventFactory;
        $jci_TrackingEventFactory = True;
    }

    method initFields_TrackingEventFactory() {
        self;
    }
    method jinit_TrackingEventFactory_0() {
        self.jinit_Object_0();
        self.initFields_TrackingEventFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::game::tracking::TrackingEvent').new.jinit_TrackingEvent_1(JR.c('org::allbinary::game::tracking::TrackingEventHandler').getInstance_0());
    }
}


JR.register('org::allbinary::game::tracking::TrackingEventFactory', org::allbinary::game::tracking::TrackingEventFactory);

