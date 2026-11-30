# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::VehicleLayerInterface;
my $jci_NullVehicleLayer;
my $jsf_NullVehicleLayer__NULL_VEHICLE_LAYER = Any;

class org::allbinary::game::layer::NullVehicleLayer is java::lang::Object does org::allbinary::game::layer::VehicleLayerInterface {

    submethod TWEAK() { $jci_NullVehicleLayer or org::allbinary::game::layer::NullVehicleLayer.jclinit; }

    method jclinit() {
        return if $jci_NullVehicleLayer;
        $jci_NullVehicleLayer = True;
        $jsf_NullVehicleLayer__NULL_VEHICLE_LAYER = JR.c('org::allbinary::game::layer::NullVehicleLayer').new.jinit_NullVehicleLayer_0();
    }
    method jsget_NULL_VEHICLE_LAYER() is rw { $jci_NullVehicleLayer or org::allbinary::game::layer::NullVehicleLayer.jclinit; $jsf_NullVehicleLayer__NULL_VEHICLE_LAYER }

    method initFields_NullVehicleLayer() {
        self;
    }

    method jinit_NullVehicleLayer_0() {
        self.jinit_Object_0();
        self.initFields_NullVehicleLayer();
        self;
    }
    method getName_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getGroupInterface_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method setPosition_3($x is copy, $y is copy, $z is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getHeight_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getWidth_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getHalfHeight_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getHalfWidth_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getXP_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getYP_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getZP_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getX2_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getY2_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getZ2_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method isVisible_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method moveDXYZ_3($dx is copy, $dy is copy, $dz is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method setVisible_1($visible is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method implmentsTickableInterface_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method implmentsCollidableInterface_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method implmentsGameInputInterface_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method implmentsArtificialIntelligenceCompositeInterface_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getType_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getVehicleProperties_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getGameKeyEventList_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getSpeedBasicDecimal_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method isReadyForExplosion_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getRotationAnimationInterface_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method setRotationAnimationInterface_1($animationInterface is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method isDestroyed_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method isFinish_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getFinalPosition_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method handleFinish_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getGeographicMapCellPositionTracking_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getGeographicMapCellHistoryArray_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method setGeographicMapCellHistoryArray_1($geographicMapCellHistory is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method paint_1($graphics is copy) {
    }
    method paintThreed_1($graphics is copy) {
    }
}


JR.register('org::allbinary::game::layer::NullVehicleLayer', org::allbinary::game::layer::NullVehicleLayer);

