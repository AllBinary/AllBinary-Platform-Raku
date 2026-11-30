# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::BasicAI;
my $jci_KeyPressesAI;

class org::allbinary::game::ag::ai::KeyPressesAI is org::allbinary::game::ai::BasicAI {
    has $.jf_on is rw = False;
    has $.jf_keys is rw = Any;

    submethod TWEAK() { $jci_KeyPressesAI or org::allbinary::game::ag::ai::KeyPressesAI.jclinit; }

    method jclinit() {
        return if $jci_KeyPressesAI;
        $jci_KeyPressesAI = True;
        org::allbinary::game::ai::BasicAI.jclinit;
    }

    method initFields_KeyPressesAI() {
        $!jf_on = True;
        self;
    }
    method jinit_KeyPressesAI_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        self.initFields_KeyPressesAI();
        $!jf_keys = JR.newArray($hashtable.size_0(), Any);
        my $objectArray = JR.c('org::allbinary::util::HashtableUtil').getInstance_0().getKeysAsArray_1($hashtable);
        my $size = $objectArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $!jf_keys[$index] = $hashtable.get_1($objectArray[$index]);
        }
        }
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
        if ($!jf_on) {
            {
                my $index = 0;
                loop (; ($index < $!jf_keys.elems); JR.inc('INT', $index, 1)) {
                self.org::allbinary::game::ai::BasicAI::processKeyAI_1($!jf_keys[$index].intValue_0());
            }
            }
        }
    }
    method toggle_0() {
        if (self.isOn_0()) {
            self.setOn_1(False);
        } else {
            self.setOn_1(True);
        }
    }
    method disable_0() {
        self.setOn_1(False);
    }
    method enable_0() {
        self.setOn_1(True);
    }
    method setOn_1($on is copy) {
        $!jf_on = $on;
    }
    method isOn_0() {
        return $!jf_on;
    }
}


JR.register('org::allbinary::game::ag::ai::KeyPressesAI', org::allbinary::game::ag::ai::KeyPressesAI);

