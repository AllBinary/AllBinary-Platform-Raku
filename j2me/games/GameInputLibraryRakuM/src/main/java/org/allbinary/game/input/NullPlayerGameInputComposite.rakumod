# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::PlayerGameInputCompositeInterface;
my $jci_NullPlayerGameInputComposite;
my $jsf_NullPlayerGameInputComposite__NULL_PLAYER_GAME_INPUT_COMPOSITE = Any;

class org::allbinary::game::input::NullPlayerGameInputComposite is java::lang::Object does org::allbinary::game::input::PlayerGameInputCompositeInterface {

    submethod TWEAK() { $jci_NullPlayerGameInputComposite or org::allbinary::game::input::NullPlayerGameInputComposite.jclinit; }

    method jclinit() {
        return if $jci_NullPlayerGameInputComposite;
        $jci_NullPlayerGameInputComposite = True;
        $jsf_NullPlayerGameInputComposite__NULL_PLAYER_GAME_INPUT_COMPOSITE = JR.c('org::allbinary::game::input::NullPlayerGameInputComposite').new.jinit_NullPlayerGameInputComposite_0();
    }
    method jsget_NULL_PLAYER_GAME_INPUT_COMPOSITE() is rw { $jci_NullPlayerGameInputComposite or org::allbinary::game::input::NullPlayerGameInputComposite.jclinit; $jsf_NullPlayerGameInputComposite__NULL_PLAYER_GAME_INPUT_COMPOSITE }

    method initFields_NullPlayerGameInputComposite() {
        self;
    }

    method jinit_NullPlayerGameInputComposite_0() {
        self.jinit_Object_0();
        self.initFields_NullPlayerGameInputComposite();
        self;
    }
    method getName_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method processInput_1($layerManager is copy) {
    }
    method initInputProcessors_0() {
    }
    method getPlayerGameInput_0() {
        return JR.c('org::allbinary::game::input::NoPlayerGameInput').getInstance_0();
    }
}


JR.register('org::allbinary::game::input::NullPlayerGameInputComposite', org::allbinary::game::input::NullPlayerGameInputComposite);

