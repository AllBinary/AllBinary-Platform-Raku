# Generated Code Do Not Modify
# package org.allbinary.game.displayable
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameLevelDisplayChangeEventListenersFactory;
my $jsf_GameLevelDisplayChangeEventListenersFactory__instance = Any;

class org::allbinary::game::displayable::GameLevelDisplayChangeEventListenersFactory is java::lang::Object {
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_GameLevelDisplayChangeEventListenersFactory or org::allbinary::game::displayable::GameLevelDisplayChangeEventListenersFactory.jclinit; }

    method jclinit() {
        return if $jci_GameLevelDisplayChangeEventListenersFactory;
        $jci_GameLevelDisplayChangeEventListenersFactory = True;
        $jsf_GameLevelDisplayChangeEventListenersFactory__instance = JR.c('org::allbinary::game::displayable::GameLevelDisplayChangeEventListenersFactory').new.jinit_GameLevelDisplayChangeEventListenersFactory_0();
    }
    method jsget_instance() is rw { $jci_GameLevelDisplayChangeEventListenersFactory or org::allbinary::game::displayable::GameLevelDisplayChangeEventListenersFactory.jclinit; $jsf_GameLevelDisplayChangeEventListenersFactory__instance }

    method initFields_GameLevelDisplayChangeEventListenersFactory() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }

    method jinit_GameLevelDisplayChangeEventListenersFactory_0() {
        self.jinit_Object_0();
        self.initFields_GameLevelDisplayChangeEventListenersFactory();
        self;
    }
    method getInstance_0() {
        $jci_GameLevelDisplayChangeEventListenersFactory or org::allbinary::game::displayable::GameLevelDisplayChangeEventListenersFactory.jclinit;
        return $jsf_GameLevelDisplayChangeEventListenersFactory__instance;
    }
    method add_1($displayChangeEventListener is copy) {
        $!jf_list.add_1($displayChangeEventListener);
        JR.c('org::allbinary::graphics::displayable::event::DisplayChangeEventHandler').getInstance_0().addListenerInterface_1($displayChangeEventListener);
    }
    method clear_0() {
        my $displayChangeEventHandler = JR.c('org::allbinary::graphics::displayable::event::DisplayChangeEventHandler').getInstance_0();
        my $displayChangeEventListener = Any;
        {
            my $index = $!jf_list.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $displayChangeEventListener = $!jf_list.jf_objectArray[$index];
            $displayChangeEventHandler.removeListener_1($displayChangeEventListener);
        }
        }
        $!jf_list.clear_0();
    }
}


JR.register('org::allbinary::game::displayable::GameLevelDisplayChangeEventListenersFactory', org::allbinary::game::displayable::GameLevelDisplayChangeEventListenersFactory);

