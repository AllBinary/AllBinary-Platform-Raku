# Generated Code Do Not Modify
# package org.allbinary.game
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::IntermissionEnableListenerInterface;
my $jci_NullIntermissionEnableListener;
my $jsf_NullIntermissionEnableListener__SINGLETON = Any;

class org::allbinary::game::NullIntermissionEnableListener is java::lang::Object does org::allbinary::game::IntermissionEnableListenerInterface {

    submethod TWEAK() { $jci_NullIntermissionEnableListener or org::allbinary::game::NullIntermissionEnableListener.jclinit; }

    method jclinit() {
        return if $jci_NullIntermissionEnableListener;
        $jci_NullIntermissionEnableListener = True;
        $jsf_NullIntermissionEnableListener__SINGLETON = JR.c('org::allbinary::game::NullIntermissionEnableListener').new.jinit_NullIntermissionEnableListener_0();
    }
    method jsget_SINGLETON() is rw { $jci_NullIntermissionEnableListener or org::allbinary::game::NullIntermissionEnableListener.jclinit; $jsf_NullIntermissionEnableListener__SINGLETON }

    method initFields_NullIntermissionEnableListener() {
        self;
    }
    method getInstance_0() {
        $jci_NullIntermissionEnableListener or org::allbinary::game::NullIntermissionEnableListener.jclinit;
        return $jsf_NullIntermissionEnableListener__SINGLETON;
    }
    method jinit_NullIntermissionEnableListener_0() {
        self.jinit_Object_0();
        self.initFields_NullIntermissionEnableListener();
        self;
    }
    method notifyIntermission_1($enable is copy) {
    }
}


JR.register('org::allbinary::game::NullIntermissionEnableListener', org::allbinary::game::NullIntermissionEnableListener);

