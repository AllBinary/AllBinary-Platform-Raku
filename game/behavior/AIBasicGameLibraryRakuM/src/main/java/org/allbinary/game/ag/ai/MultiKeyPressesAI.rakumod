# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ag::ai::KeyPressesAI;
my $jci_MultiKeyPressesAI;

class org::allbinary::game::ag::ai::MultiKeyPressesAI is org::allbinary::game::ag::ai::KeyPressesAI {
    has $.jf_toggleTimeHelper is rw = Any;
    has $.jf_gameTickTimeDelayHelper is rw = Any;

    submethod TWEAK() { $jci_MultiKeyPressesAI or org::allbinary::game::ag::ai::MultiKeyPressesAI.jclinit; }

    method jclinit() {
        return if $jci_MultiKeyPressesAI;
        $jci_MultiKeyPressesAI = True;
        org::allbinary::game::ag::ai::KeyPressesAI.jclinit;
    }

    method initFields_MultiKeyPressesAI() {
        $!jf_toggleTimeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(600);
        $!jf_gameTickTimeDelayHelper = JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0();
        self;
    }
    method jinit_MultiKeyPressesAI_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_KeyPressesAI_3($hashtable, $ownerLayerInterface, $gameInput);
        self.initFields_MultiKeyPressesAI();
        self.update_0();
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
    }
    method update_0() {
        my $gameInput = self.getGameInput_0();
        my $keys = self.jf_keys;
        my $size = $keys.elems;
        if (self.isOn_0()) {
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $key = $keys[$index].intValue_0();
                if (($key != JR.i32(-1))) {
                    $gameInput.add_1(self.jf_gameKeyEventFactory.getInstanceForKey_2(self, $key));
                }
            }
            }
        } else {
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $key = $keys[$index].intValue_0();
                if (($key != JR.i32(-1))) {
                    $gameInput.addForRemoval_1(self.jf_gameKeyEventFactory.getInstanceForKey_2(self, $key));
                }
            }
            }
        }
    }
    method toggle_0() {
        if ($!jf_toggleTimeHelper.isTime_1($!jf_gameTickTimeDelayHelper.jf_startTime)) {
            self.org::allbinary::game::ag::ai::KeyPressesAI::toggle_0();
            self.update_0();
        }
    }
    method disable_0() {
        if ($!jf_toggleTimeHelper.isTime_1($!jf_gameTickTimeDelayHelper.jf_startTime)) {
            self.org::allbinary::game::ag::ai::KeyPressesAI::disable_0();
            self.update_0();
        }
    }
    method enable_0() {
        if ($!jf_toggleTimeHelper.isTime_1($!jf_gameTickTimeDelayHelper.jf_startTime)) {
            self.org::allbinary::game::ag::ai::KeyPressesAI::enable_0();
            self.update_0();
        }
    }
}


JR.register('org::allbinary::game::ag::ai::MultiKeyPressesAI', org::allbinary::game::ag::ai::MultiKeyPressesAI);

