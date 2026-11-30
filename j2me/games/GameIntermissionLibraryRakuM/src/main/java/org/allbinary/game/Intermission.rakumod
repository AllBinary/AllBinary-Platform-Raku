# Generated Code Do Not Modify
# package org.allbinary.game
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::IntermissionInterface;
my $jci_Intermission;

class org::allbinary::game::Intermission is java::lang::Object does org::allbinary::game::IntermissionInterface {
    has $.jf_enabled is rw = False;
    has $.jf_timeElapsedHelper is rw = Any;
    has $.jf_intermissionEnableListener is rw = Any;

    submethod TWEAK() { $jci_Intermission or org::allbinary::game::Intermission.jclinit; }

    method jclinit() {
        return if $jci_Intermission;
        $jci_Intermission = True;
    }

    method initFields_Intermission() {
        $!jf_timeElapsedHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(0);
        $!jf_intermissionEnableListener = JR.c('org::allbinary::game::NullIntermissionEnableListener').getInstance_0();
        self;
    }
    method jinit_Intermission_0() {
        self.jinit_Object_0();
        self.initFields_Intermission();
        self;
    }
    method setListener_1($enableListener is copy) {
        $!jf_intermissionEnableListener = $enableListener;
    }
    method getTimeDelayHelper_0() {
        return $!jf_timeElapsedHelper;
    }
    method setEnabled_1($enabled is copy) {
        $!jf_enabled = $enabled;
        if (self.isEnabled_0()) {
            self.getTimeDelayHelper_0().setStartTimeTNT_0();
        }
        $!jf_intermissionEnableListener.notifyIntermission_1($enabled);
    }
    method isEnabled_0() {
        return $!jf_enabled;
    }
}


JR.register('org::allbinary::game::Intermission', org::allbinary::game::Intermission);

