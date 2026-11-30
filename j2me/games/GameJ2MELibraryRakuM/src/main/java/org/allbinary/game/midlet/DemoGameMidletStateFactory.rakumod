# Generated Code Do Not Modify
# package org.allbinary.game.midlet
use v6.d;
need JR;
need java::lang::Object;
my $jci_DemoGameMidletStateFactory;
my $jsf_DemoGameMidletStateFactory__STATE = Any;

class org::allbinary::game::midlet::DemoGameMidletStateFactory is java::lang::Object {
    has $.jf_NONE is rw = Any;
    has $.jf_START_DEMO is rw = Any;
    has $.jf_START_GAME is rw = Any;
    has $.jf_START_INPUT_MAPPING is rw = Any;

    submethod TWEAK() { $jci_DemoGameMidletStateFactory or org::allbinary::game::midlet::DemoGameMidletStateFactory.jclinit; }

    method jclinit() {
        return if $jci_DemoGameMidletStateFactory;
        $jci_DemoGameMidletStateFactory = True;
        $jsf_DemoGameMidletStateFactory__STATE = JR.c('org::allbinary::game::midlet::DemoGameMidletStateFactory').new.jinit_DemoGameMidletStateFactory_0();
    }
    method jsget_STATE() is rw { $jci_DemoGameMidletStateFactory or org::allbinary::game::midlet::DemoGameMidletStateFactory.jclinit; $jsf_DemoGameMidletStateFactory__STATE }

    method initFields_DemoGameMidletStateFactory() {
        $!jf_NONE = JR.c('org::allbinary::game::midlet::DemoGameMidletState').new.jinit_DemoGameMidletState_0();
        $!jf_START_DEMO = JR.c('org::allbinary::game::midlet::DemoGameMidletState').new.jinit_DemoGameMidletState_0();
        $!jf_START_GAME = JR.c('org::allbinary::game::midlet::DemoGameMidletState').new.jinit_DemoGameMidletState_0();
        $!jf_START_INPUT_MAPPING = JR.c('org::allbinary::game::midlet::DemoGameMidletState').new.jinit_DemoGameMidletState_0();
        self;
    }
    method jinit_DemoGameMidletStateFactory_0() {
        self.jinit_Object_0();
        self.initFields_DemoGameMidletStateFactory();
        self;
    }
    method getInstance_0() {
        $jci_DemoGameMidletStateFactory or org::allbinary::game::midlet::DemoGameMidletStateFactory.jclinit;
        return $jsf_DemoGameMidletStateFactory__STATE;
    }
}


JR.register('org::allbinary::game::midlet::DemoGameMidletStateFactory', org::allbinary::game::midlet::DemoGameMidletStateFactory);

