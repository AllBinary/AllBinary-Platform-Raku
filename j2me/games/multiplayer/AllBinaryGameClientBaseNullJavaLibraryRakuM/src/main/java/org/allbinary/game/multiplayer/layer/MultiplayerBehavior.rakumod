# Generated Code Do Not Modify
# package org.allbinary.game.multiplayer.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_MultiplayerBehavior;
my $jsf_MultiplayerBehavior__NULL_MULTIPLAYER_BEHAVIOR = Any;

class org::allbinary::game::multiplayer::layer::MultiplayerBehavior is java::lang::Object {

    submethod TWEAK() { $jci_MultiplayerBehavior or org::allbinary::game::multiplayer::layer::MultiplayerBehavior.jclinit; }

    method jclinit() {
        return if $jci_MultiplayerBehavior;
        $jci_MultiplayerBehavior = True;
        $jsf_MultiplayerBehavior__NULL_MULTIPLAYER_BEHAVIOR = JR.c('org::allbinary::game::multiplayer::layer::MultiplayerBehavior').new.jinit_MultiplayerBehavior_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
    }
    method jsget_NULL_MULTIPLAYER_BEHAVIOR() is rw { $jci_MultiplayerBehavior or org::allbinary::game::multiplayer::layer::MultiplayerBehavior.jclinit; $jsf_MultiplayerBehavior__NULL_MULTIPLAYER_BEHAVIOR }

    method initFields_MultiplayerBehavior() {
        self;
    }
    method jinit_MultiplayerBehavior_1($username is copy) {
        self.jinit_Object_0();
        self.initFields_MultiplayerBehavior();
        self;
    }
    method startTick_0() {
    }
    method endTick_0() {
    }
    method getApproximateElapsed_0() {
        return 0;
    }
}


JR.register('org::allbinary::game::multiplayer::layer::MultiplayerBehavior', org::allbinary::game::multiplayer::layer::MultiplayerBehavior);

