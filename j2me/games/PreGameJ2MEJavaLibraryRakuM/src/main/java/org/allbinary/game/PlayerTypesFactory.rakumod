# Generated Code Do Not Modify
# package org.allbinary.game
use v6.d;
need JR;
need java::lang::Object;
my $jci_PlayerTypesFactory;
my $jsf_PlayerTypesFactory__SINGLETON = Any;

class org::allbinary::game::PlayerTypesFactory is java::lang::Object {
    has $.jf_PLAYER_TYPE_ONE is rw = Any;
    has $.jf_PLAYER_TYPE_TWO is rw = Any;
    has $.jf_PLAYER_TYPE_THREE is rw = Any;

    submethod TWEAK() { $jci_PlayerTypesFactory or org::allbinary::game::PlayerTypesFactory.jclinit; }

    method jclinit() {
        return if $jci_PlayerTypesFactory;
        $jci_PlayerTypesFactory = True;
        $jsf_PlayerTypesFactory__SINGLETON = JR.c('org::allbinary::game::PlayerTypesFactory').new.jinit_PlayerTypesFactory_0();
    }
    method jsget_SINGLETON() is rw { $jci_PlayerTypesFactory or org::allbinary::game::PlayerTypesFactory.jclinit; $jsf_PlayerTypesFactory__SINGLETON }

    method initFields_PlayerTypesFactory() {
        $!jf_PLAYER_TYPE_ONE = JR.c('org::allbinary::game::PlayerType').new.jinit_PlayerType_2('Player Type One', 0);
        $!jf_PLAYER_TYPE_TWO = JR.c('org::allbinary::game::PlayerType').new.jinit_PlayerType_2('Player Type Two', 1);
        $!jf_PLAYER_TYPE_THREE = JR.c('org::allbinary::game::PlayerType').new.jinit_PlayerType_2('Player Type Three', 2);
        self;
    }

    method jinit_PlayerTypesFactory_0() {
        self.jinit_Object_0();
        self.initFields_PlayerTypesFactory();
        self;
    }
    method getInstance_0() {
        $jci_PlayerTypesFactory or org::allbinary::game::PlayerTypesFactory.jclinit;
        return $jsf_PlayerTypesFactory__SINGLETON;
    }
}


JR.register('org::allbinary::game::PlayerTypesFactory', org::allbinary::game::PlayerTypesFactory);

