# Generated Code Do Not Modify
# package org.allbinary.game.health
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::health::HealthListenerInterface;
my $jci_NullHealthListener;
my $jsf_NullHealthListener__NULL_HEALTH_LISTENER = Any;

class org::allbinary::game::health::NullHealthListener is java::lang::Object does org::allbinary::game::health::HealthListenerInterface {

    submethod TWEAK() { $jci_NullHealthListener or org::allbinary::game::health::NullHealthListener.jclinit; }

    method jclinit() {
        return if $jci_NullHealthListener;
        $jci_NullHealthListener = True;
        $jsf_NullHealthListener__NULL_HEALTH_LISTENER = JR.c('org::allbinary::game::health::NullHealthListener').new.jinit_NullHealthListener_0();
    }
    method jsget_NULL_HEALTH_LISTENER() is rw { $jci_NullHealthListener or org::allbinary::game::health::NullHealthListener.jclinit; $jsf_NullHealthListener__NULL_HEALTH_LISTENER }

    method initFields_NullHealthListener() {
        self;
    }

    method jinit_NullHealthListener_0() {
        self.jinit_Object_0();
        self.initFields_NullHealthListener();
        self;
    }
    method onHealthChange_0() {
    }
}


JR.register('org::allbinary::game::health::NullHealthListener', org::allbinary::game::health::NullHealthListener);

