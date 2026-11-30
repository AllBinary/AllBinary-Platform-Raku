# Generated Code Do Not Modify
# package org.allbinary.game.configuration.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_GameFeatureEvent;

class org::allbinary::game::configuration::event::GameFeatureEvent is org::allbinary::logic::util::event::AllBinaryEventObject {
    has $.jf_whatChanged is rw = Any;

    submethod TWEAK() { $jci_GameFeatureEvent or org::allbinary::game::configuration::event::GameFeatureEvent.jclinit; }

    method jclinit() {
        return if $jci_GameFeatureEvent;
        $jci_GameFeatureEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_GameFeatureEvent() {
        self;
    }
    method jinit_GameFeatureEvent_2($anyType is copy, $whatChanged is copy) {
        self.jinit_AllBinaryEventObject_1($anyType);
        self.initFields_GameFeatureEvent();
        $!jf_whatChanged = $whatChanged;
        self;
    }
    method getWhatChanged_0() {
        return $!jf_whatChanged;
    }
    method getGameOption_0() {
        return self.getSource_0();
    }
}


JR.register('org::allbinary::game::configuration::event::GameFeatureEvent', org::allbinary::game::configuration::event::GameFeatureEvent);

