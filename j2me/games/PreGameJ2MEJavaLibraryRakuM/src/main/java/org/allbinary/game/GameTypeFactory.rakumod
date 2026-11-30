# Generated Code Do Not Modify
# package org.allbinary.game
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameTypeFactory;
my $jsf_GameTypeFactory__instance = Any;

class org::allbinary::game::GameTypeFactory is java::lang::Object {
    has $.jf_NULL_GAME_TYPE_ARRAY is rw = Any;
    has $.jf_NONE is rw = Any;
    has $.jf_SINGLE_PLAYER is rw = Any;
    has $.jf_MULTI_PLAYER is rw = Any;
    has $.jf_BOT is rw = Any;

    submethod TWEAK() { $jci_GameTypeFactory or org::allbinary::game::GameTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_GameTypeFactory;
        $jci_GameTypeFactory = True;
        $jsf_GameTypeFactory__instance = JR.c('org::allbinary::game::GameTypeFactory').new.jinit_GameTypeFactory_0();
    }
    method jsget_instance() is rw { $jci_GameTypeFactory or org::allbinary::game::GameTypeFactory.jclinit; $jsf_GameTypeFactory__instance }

    method initFields_GameTypeFactory() {
        $!jf_NULL_GAME_TYPE_ARRAY = JR.newArray(0, Any);
        $!jf_NONE = JR.c('org::allbinary::game::GameType').new.jinit_GameType_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_NULL_STRING);
        $!jf_SINGLE_PLAYER = JR.c('org::allbinary::game::GameType').new.jinit_GameType_1('Single Player');
        $!jf_MULTI_PLAYER = JR.c('org::allbinary::game::GameType').new.jinit_GameType_1('Multi Player');
        $!jf_BOT = JR.c('org::allbinary::game::GameType').new.jinit_GameType_1('Artificial Player');
        self;
    }

    method jinit_GameTypeFactory_0() {
        self.jinit_Object_0();
        self.initFields_GameTypeFactory();
        self;
    }
    method getInstance_0() {
        $jci_GameTypeFactory or org::allbinary::game::GameTypeFactory.jclinit;
        return $jsf_GameTypeFactory__instance;
    }
}


JR.register('org::allbinary::game::GameTypeFactory', org::allbinary::game::GameTypeFactory);

