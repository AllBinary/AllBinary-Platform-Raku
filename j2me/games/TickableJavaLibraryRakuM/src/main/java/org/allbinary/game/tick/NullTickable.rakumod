# Generated Code Do Not Modify
# package org.allbinary.game.tick
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::tick::TickableInterface;
my $jci_NullTickable;
my $jsf_NullTickable__SINGLETON = Any;

class org::allbinary::game::tick::NullTickable is java::lang::Object does org::allbinary::game::tick::TickableInterface {
    has $.jf_NAME is rw = Any;

    submethod TWEAK() { $jci_NullTickable or org::allbinary::game::tick::NullTickable.jclinit; }

    method jclinit() {
        return if $jci_NullTickable;
        $jci_NullTickable = True;
        $jsf_NullTickable__SINGLETON = JR.c('org::allbinary::game::tick::NullTickable').new.jinit_NullTickable_0();
    }
    method jsget_SINGLETON() is rw { $jci_NullTickable or org::allbinary::game::tick::NullTickable.jclinit; $jsf_NullTickable__SINGLETON }

    method initFields_NullTickable() {
        $!jf_NAME = 'NulLTickable';
        self;
    }

    method jinit_NullTickable_0() {
        self.jinit_Object_0();
        self.initFields_NullTickable();
        self;
    }
    method getInstance_0() {
        $jci_NullTickable or org::allbinary::game::tick::NullTickable.jclinit;
        return $jsf_NullTickable__SINGLETON;
    }
    method processTick_1($allBinaryLayerManager is copy) {
    }
    method getName_0() {
        return $!jf_NAME;
    }
}


JR.register('org::allbinary::game::tick::NullTickable', org::allbinary::game::tick::NullTickable);

