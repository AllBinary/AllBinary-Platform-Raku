# Generated Code Do Not Modify
# package org.allbinary.game.midlet
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_DemoGameMidletEvent;

class org::allbinary::game::midlet::DemoGameMidletEvent is org::allbinary::logic::util::event::AllBinaryEventObject {
    has $.jf_demoGameMidletState is rw = Any;

    submethod TWEAK() { $jci_DemoGameMidletEvent or org::allbinary::game::midlet::DemoGameMidletEvent.jclinit; }

    method jclinit() {
        return if $jci_DemoGameMidletEvent;
        $jci_DemoGameMidletEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_DemoGameMidletEvent() {
        self;
    }
    method jinit_DemoGameMidletEvent_2($anyType is copy, $demoGameMidletState is copy) {
        self.jinit_AllBinaryEventObject_1($anyType);
        self.initFields_DemoGameMidletEvent();
        $!jf_demoGameMidletState = $demoGameMidletState;
        self;
    }
    method init_1($anyType is copy) {
        self.setSource_1($anyType);
    }
    method setDemoGameMidletState_1($demoGameMidletState is copy) {
        $!jf_demoGameMidletState = $demoGameMidletState;
    }
    method getDemoGameMidletState_0() {
        return $!jf_demoGameMidletState;
    }
}


JR.register('org::allbinary::game::midlet::DemoGameMidletEvent', org::allbinary::game::midlet::DemoGameMidletEvent);

