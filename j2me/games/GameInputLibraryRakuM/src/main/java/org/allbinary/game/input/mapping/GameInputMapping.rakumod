# Generated Code Do Not Modify
# package org.allbinary.game.input.mapping
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameInputMapping;

class org::allbinary::game::input::mapping::GameInputMapping is java::lang::Object {
    has $.jf_name is rw = Any;
    has $.jf_gameKey is rw = Any;

    submethod TWEAK() { $jci_GameInputMapping or org::allbinary::game::input::mapping::GameInputMapping.jclinit; }

    method jclinit() {
        return if $jci_GameInputMapping;
        $jci_GameInputMapping = True;
    }

    method initFields_GameInputMapping() {
        $!jf_name = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_gameKey = JR.c('org::allbinary::game::input::GameKey').jsget_NULL_GAME_KEY;
        self;
    }
    method jinit_GameInputMapping_2($name is copy, $gameKey is copy) {
        self.jinit_Object_0();
        self.initFields_GameInputMapping();
        self.setName_1($name);
        self.setGameKey_1($gameKey);
        self;
    }
    method setGameKey_1($gameKey is copy) {
        $!jf_gameKey = $gameKey;
    }
    method getGameKey_0() {
        return $!jf_gameKey;
    }
    method setName_1($name is copy) {
        $!jf_name = $name;
    }
    method getName_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::game::input::mapping::GameInputMapping', org::allbinary::game::input::mapping::GameInputMapping);

