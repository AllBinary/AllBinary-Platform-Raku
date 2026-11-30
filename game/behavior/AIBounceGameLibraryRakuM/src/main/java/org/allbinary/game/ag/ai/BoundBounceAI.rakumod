# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::BasicAI;
my $jci_BoundBounceAI;

class org::allbinary::game::ag::ai::BoundBounceAI is org::allbinary::game::ai::BasicAI {
    has $.jf_currentRelativeAngle is rw = 0;
    has $.jf_layerBounds is rw = Any;
    has $.jf_boundsVisitorInterface is rw = Any;

    submethod TWEAK() { $jci_BoundBounceAI or org::allbinary::game::ag::ai::BoundBounceAI.jclinit; }

    method jclinit() {
        return if $jci_BoundBounceAI;
        $jci_BoundBounceAI = True;
        org::allbinary::game::ai::BasicAI.jclinit;
    }

    method initFields_BoundBounceAI() {
        $!jf_currentRelativeAngle = 0;
        self;
    }
    method jinit_BoundBounceAI_4($ownerLayerInterface is copy, $gameInput is copy, $layerBounds is copy, $boundsVisitorInterface is copy) {
        self.jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        self.initFields_BoundBounceAI();
        $!jf_layerBounds = $layerBounds;
        $!jf_boundsVisitorInterface = $boundsVisitorInterface;
        self;
    }
    method paint_1($graphics is copy) {
        my $rectange = $!jf_layerBounds.getRectangleP_0();
        $graphics.drawRect_4($rectange.getPoint_0().getX_0(), $rectange.getPoint_0().getY_0(), $rectange.getWidth_0(), $rectange.getHeight_0());
    }
    method processAI_1($allBinaryLayerManager is copy) {
        $!jf_layerBounds.visit_1($!jf_boundsVisitorInterface);
    }
}


JR.register('org::allbinary::game::ag::ai::BoundBounceAI', org::allbinary::game::ag::ai::BoundBounceAI);

