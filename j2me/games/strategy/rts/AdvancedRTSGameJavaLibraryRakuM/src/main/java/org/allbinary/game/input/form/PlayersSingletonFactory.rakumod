# Generated Code Do Not Modify
# package org.allbinary.game.input.form
use v6.d;
need JR;
need java::lang::Object;
my $jci_PlayersSingletonFactory;
my $jsf_PlayersSingletonFactory__total = 0;

class org::allbinary::game::input::form::PlayersSingletonFactory is java::lang::Object {

    submethod TWEAK() { $jci_PlayersSingletonFactory or org::allbinary::game::input::form::PlayersSingletonFactory.jclinit; }

    method jclinit() {
        return if $jci_PlayersSingletonFactory;
        $jci_PlayersSingletonFactory = True;
    }
    method jsget_total() is rw { $jci_PlayersSingletonFactory or org::allbinary::game::input::form::PlayersSingletonFactory.jclinit; $jsf_PlayersSingletonFactory__total }

    method initFields_PlayersSingletonFactory() {
        self;
    }

    method jinit_PlayersSingletonFactory_0() {
        self.jinit_Object_0();
        self.initFields_PlayersSingletonFactory();
        self;
    }
}


JR.register('org::allbinary::game::input::form::PlayersSingletonFactory', org::allbinary::game::input::form::PlayersSingletonFactory);

