# Generated Code Do Not Modify
# package org.allbinary.game
use v6.d;
need JR;
need java::lang::Object;
my $jci_PlayerType;

class org::allbinary::game::PlayerType is java::lang::Object {
    has $.jf_id is rw = 0;
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_PlayerType or org::allbinary::game::PlayerType.jclinit; }

    method jclinit() {
        return if $jci_PlayerType;
        $jci_PlayerType = True;
    }

    method initFields_PlayerType() {
        $!jf_name = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        self;
    }
    method jinit_PlayerType_2($name is copy, $value is copy) {
        self.jinit_Object_0();
        self.initFields_PlayerType();
        $!jf_name = $name;
        $!jf_id = $value;
        self;
    }
    method getId_0() {
        return $!jf_id;
    }
    method getName_0() {
        return $!jf_name;
    }
    method toString_0() {
        return self.getName_0();
    }
}


JR.register('org::allbinary::game::PlayerType', org::allbinary::game::PlayerType);

