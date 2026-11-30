# Generated Code Do Not Modify
# package org.allbinary.game
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameType;

class org::allbinary::game::GameType is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_GameType or org::allbinary::game::GameType.jclinit; }

    method jclinit() {
        return if $jci_GameType;
        $jci_GameType = True;
    }

    method initFields_GameType() {
        self;
    }
    method jinit_GameType_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_GameType();
        $!jf_name = $name;
        self;
    }
    method toString_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::game::GameType', org::allbinary::game::GameType);

