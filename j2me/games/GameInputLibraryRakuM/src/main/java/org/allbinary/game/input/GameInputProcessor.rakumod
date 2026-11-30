# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameInputProcessor;
my $jsf_GameInputProcessor__instance = Any;

class org::allbinary::game::input::GameInputProcessor is java::lang::Object {

    submethod TWEAK() { $jci_GameInputProcessor or org::allbinary::game::input::GameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_GameInputProcessor;
        $jci_GameInputProcessor = True;
        $jsf_GameInputProcessor__instance = JR.c('org::allbinary::game::input::GameInputProcessor').new.jinit_GameInputProcessor_0();
    }
    method jsget_instance() is rw { $jci_GameInputProcessor or org::allbinary::game::input::GameInputProcessor.jclinit; $jsf_GameInputProcessor__instance }

    method initFields_GameInputProcessor() {
        self;
    }
    method getInstance_0() {
        $jci_GameInputProcessor or org::allbinary::game::input::GameInputProcessor.jclinit;
        return $jsf_GameInputProcessor__instance;
    }
    method jinit_GameInputProcessor_0() {
        self.jinit_Object_0();
        self.initFields_GameInputProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
    }
    method processReleasedEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
    }
    method processAnalog_3($allbinaryLayerManager is copy, $gameKeyEvent is copy, $analogValue is copy) {
    }
    method process_2($allbinaryLayerManager is copy, $keyAsInteger is copy) {
    }
    method processReleased_2($allbinaryLayerManager is copy, $keyAsInteger is copy) {
    }
}


JR.register('org::allbinary::game::input::GameInputProcessor', org::allbinary::game::input::GameInputProcessor);

