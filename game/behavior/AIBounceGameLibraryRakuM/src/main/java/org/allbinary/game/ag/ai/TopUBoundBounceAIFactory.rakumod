# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface;
my $jci_TopUBoundBounceAIFactory;

class org::allbinary::game::ag::ai::TopUBoundBounceAIFactory is java::lang::Object does org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface {

    submethod TWEAK() { $jci_TopUBoundBounceAIFactory or org::allbinary::game::ag::ai::TopUBoundBounceAIFactory.jclinit; }

    method jclinit() {
        return if $jci_TopUBoundBounceAIFactory;
        $jci_TopUBoundBounceAIFactory = True;
    }

    method initFields_TopUBoundBounceAIFactory() {
        self;
    }

    method jinit_TopUBoundBounceAIFactory_0() {
        self.jinit_Object_0();
        self.initFields_TopUBoundBounceAIFactory();
        self;
    }
    method getInstance_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        my $velocityInterfaceCompositeInterface = $ownerLayerInterface;
        my $velocityInterface = $velocityInterfaceCompositeInterface.getVelocityProperties_0();
        my $maxDistancePerTick = (JR.shr($velocityInterface.getMaxForwardVelocity_0(), $velocityInterface.getVelocityXBasicDecimalP_0().getScaledFactor_0()));
        my $halfWidth = JR.i32(JR.i32(JR.i32($ownerLayerInterface.getWidth_0() * 2) + $maxDistancePerTick) + 1);
        my $halfHeight = JR.i32(JR.i32(JR.i32($ownerLayerInterface.getHeight_0() * 2) + $maxDistancePerTick) + 1);
        my $point = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2($halfWidth, JR.i32($halfHeight + 60));
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        my $rectangle = JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3($point, (JR.i32(JR.i32($displayInfo.getLastWidth_0() - $halfWidth) - $point.getX_0())), (JR.i32(JR.i32($displayInfo.getLastHeight_0() - $halfHeight) - $point.getY_0())));
        return JR.c('org::allbinary::game::ag::ai::BoundBounceAI').new.jinit_BoundBounceAI_4($ownerLayerInterface, $gameInput, JR.c('org::allbinary::bounds::TopULayerBounds').new.jinit_TopULayerBounds_1($rectangle), JR.c('org::allbinary::game::ag::ai::ReverseVelocityBoundsVisitor').new.jinit_ReverseVelocityBoundsVisitor_1($ownerLayerInterface));
    }
}


JR.register('org::allbinary::game::ag::ai::TopUBoundBounceAIFactory', org::allbinary::game::ag::ai::TopUBoundBounceAIFactory);

