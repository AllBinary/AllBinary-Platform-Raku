# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputInterface;
my $jci_SpecialGameInput;

class org::allbinary::game::layer::special::SpecialGameInput is java::lang::Object does org::allbinary::game::layer::special::SpecialGameInputInterface {

    submethod TWEAK() { $jci_SpecialGameInput or org::allbinary::game::layer::special::SpecialGameInput.jclinit; }

    method jclinit() {
        return if $jci_SpecialGameInput;
        $jci_SpecialGameInput = True;
    }

    method initFields_SpecialGameInput() {
        self;
    }

    method jinit_SpecialGameInput_0() {
        self.jinit_Object_0();
        self.initFields_SpecialGameInput();
        self;
    }
    method up_0() {
    }
    method down_0() {
    }
    method right_0() {
    }
    method left_0() {
    }
    method strafeLeft_0() {
    }
    method strafeRight_0() {
    }
    method fire_2($layerManager is copy, $gameKeyEvent is copy) {
    }
    method special1_2($layerManager is copy, $gameKeyEvent is copy) {
    }
    method special2_2($layerManager is copy, $gameKeyEvent is copy) {
    }
    method special3_2($layerManager is copy, $gameKeyEvent is copy) {
    }
    method special4_2($layerManager is copy, $gameKeyEvent is copy) {
    }
    method special5_2($layerManager is copy, $gameKeyEvent is copy) {
    }
    method paint_1($graphics is copy) {
    }
    method paintThreed_1($graphics is copy) {
    }
}


JR.register('org::allbinary::game::layer::special::SpecialGameInput', org::allbinary::game::layer::special::SpecialGameInput);

