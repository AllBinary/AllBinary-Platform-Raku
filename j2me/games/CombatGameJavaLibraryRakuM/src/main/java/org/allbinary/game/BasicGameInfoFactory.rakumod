# Generated Code Do Not Modify
# package org.allbinary.game
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicGameInfoFactory;
my $jsf_BasicGameInfoFactory__SINGLETON = Any;

class org::allbinary::game::BasicGameInfoFactory is java::lang::Object {
    has $.jf_currentReleaseIndex is rw = 0;
    has $.jf_currentDestroyIndex is rw = 0;
    has $.jf_total is rw = 0;

    submethod TWEAK() { $jci_BasicGameInfoFactory or org::allbinary::game::BasicGameInfoFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicGameInfoFactory;
        $jci_BasicGameInfoFactory = True;
        $jsf_BasicGameInfoFactory__SINGLETON = JR.c('org::allbinary::game::BasicGameInfoFactory').new.jinit_BasicGameInfoFactory_0();
    }
    method jsget_SINGLETON() is rw { $jci_BasicGameInfoFactory or org::allbinary::game::BasicGameInfoFactory.jclinit; $jsf_BasicGameInfoFactory__SINGLETON }

    method initFields_BasicGameInfoFactory() {
        self;
    }
    method getInstance_0() {
        $jci_BasicGameInfoFactory or org::allbinary::game::BasicGameInfoFactory.jclinit;
        return $jsf_BasicGameInfoFactory__SINGLETON;
    }
    method jinit_BasicGameInfoFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicGameInfoFactory();
        self;
    }
    method init_1($total is copy) {
        $!jf_currentReleaseIndex = 0;
        $!jf_currentDestroyIndex = 0;
        $!jf_total = $total;
    }
    method isPeaked_0() {
        if (($!jf_currentDestroyIndex >= $!jf_total)) {
            return True;
        } else {
            return False;
        }
    }
    method howManyLeft_0() {
        return JR.i32($!jf_total - $!jf_currentDestroyIndex);
    }
}


JR.register('org::allbinary::game::BasicGameInfoFactory', org::allbinary::game::BasicGameInfoFactory);

