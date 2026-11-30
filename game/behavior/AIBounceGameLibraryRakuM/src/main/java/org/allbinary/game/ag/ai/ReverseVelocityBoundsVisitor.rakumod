# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::bounds::BoundsVisitorInterface;
my $jci_ReverseVelocityBoundsVisitor;

class org::allbinary::game::ag::ai::ReverseVelocityBoundsVisitor is java::lang::Object does org::allbinary::bounds::BoundsVisitorInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_velocityInterface is rw = Any;
    has $.jf_layerInterface is rw = Any;

    submethod TWEAK() { $jci_ReverseVelocityBoundsVisitor or org::allbinary::game::ag::ai::ReverseVelocityBoundsVisitor.jclinit; }

    method jclinit() {
        return if $jci_ReverseVelocityBoundsVisitor;
        $jci_ReverseVelocityBoundsVisitor = True;
    }

    method initFields_ReverseVelocityBoundsVisitor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ReverseVelocityBoundsVisitor_1($layerInterface is copy) {
        self.jinit_Object_0();
        self.initFields_ReverseVelocityBoundsVisitor();
        $!jf_layerInterface = $layerInterface;
        my $velocityInterfaceCompositeInterface = $layerInterface;
        $!jf_velocityInterface = $velocityInterfaceCompositeInterface.getVelocityProperties_0();
        self;
    }
    method getX_0() {
        return $!jf_layerInterface.getXP_0();
    }
    method getY_0() {
        return $!jf_layerInterface.getYP_0();
    }
    method minX_0() {
        if (($!jf_velocityInterface.getVelocityXBasicDecimalP_0().getUnscaled_0() < 0)) {
            $!jf_velocityInterface.getVelocityXBasicDecimalP_0().multiplyint_1(JR.i32(-1));
        }
    }
    method maxX_0() {
        if (($!jf_velocityInterface.getVelocityXBasicDecimalP_0().getUnscaled_0() > 0)) {
            $!jf_velocityInterface.getVelocityXBasicDecimalP_0().multiplyint_1(JR.i32(-1));
        }
    }
    method minY_0() {
        if (($!jf_velocityInterface.getVelocityYBasicDecimalP_0().getUnscaled_0() < 0)) {
            $!jf_velocityInterface.getVelocityYBasicDecimalP_0().multiplyint_1(JR.i32(-1));
        }
    }
    method maxY_0() {
        if (($!jf_velocityInterface.getVelocityYBasicDecimalP_0().getUnscaled_0() > 0)) {
            $!jf_velocityInterface.getVelocityYBasicDecimalP_0().multiplyint_1(JR.i32(-1));
        }
    }
}


JR.register('org::allbinary::game::ag::ai::ReverseVelocityBoundsVisitor', org::allbinary::game::ag::ai::ReverseVelocityBoundsVisitor);

