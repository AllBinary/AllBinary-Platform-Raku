# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::BasicAI;
my $jci_UpDownVectorAI;

class org::allbinary::game::ag::ai::UpDownVectorAI is org::allbinary::game::ai::BasicAI {
    has $.jf_velocityInterface is rw = Any;
    has $.jf_index is rw = 0;

    submethod TWEAK() { $jci_UpDownVectorAI or org::allbinary::game::ag::ai::UpDownVectorAI.jclinit; }

    method jclinit() {
        return if $jci_UpDownVectorAI;
        $jci_UpDownVectorAI = True;
        org::allbinary::game::ai::BasicAI.jclinit;
    }

    method initFields_UpDownVectorAI() {
        $!jf_index = 0;
        self;
    }
    method jinit_UpDownVectorAI_2($ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        self.initFields_UpDownVectorAI();
        my $velocityInterfaceCompositeInterface = self.getOwnerLayerInterface_0();
        $!jf_velocityInterface = $velocityInterfaceCompositeInterface.getVelocityProperties_0();
        $!jf_velocityInterface.getVelocityYBasicDecimalP_0().setint_1(0);
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
        my $y = JR.i32(self.getOwnerLayerInterface_0().getHeight_0() * 270);
        if (($!jf_index < 5)) {
            my $basicDecimal = $!jf_velocityInterface.getVelocityYBasicDecimalP_0();
            $basicDecimal.setint_1(0);
            $basicDecimal.addint_1($y);
            JR.inc('INT', $!jf_index, 1);
        } elsif (($!jf_index < 10)) {
            my $basicDecimal = $!jf_velocityInterface.getVelocityYBasicDecimalP_0();
            $basicDecimal.setint_1(0);
            $basicDecimal.subtractint_1($y);
            JR.inc('INT', $!jf_index, 1);
        } else {
            $!jf_index = 0;
            self.processAI_1($allBinaryLayerManager);
        }
    }
}


JR.register('org::allbinary::game::ag::ai::UpDownVectorAI', org::allbinary::game::ag::ai::UpDownVectorAI);

