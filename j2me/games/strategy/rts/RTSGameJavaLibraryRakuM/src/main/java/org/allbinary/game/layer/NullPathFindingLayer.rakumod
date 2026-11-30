# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::PathFindingLayerInterface;
my $jci_NullPathFindingLayer;
my $jsf_NullPathFindingLayer__NULL_PATH_FINDING_LAYER = Any;

class org::allbinary::game::layer::NullPathFindingLayer is java::lang::Object does org::allbinary::game::layer::PathFindingLayerInterface {

    submethod TWEAK() { $jci_NullPathFindingLayer or org::allbinary::game::layer::NullPathFindingLayer.jclinit; }

    method jclinit() {
        return if $jci_NullPathFindingLayer;
        $jci_NullPathFindingLayer = True;
        $jsf_NullPathFindingLayer__NULL_PATH_FINDING_LAYER = JR.c('org::allbinary::game::layer::NullPathFindingLayer').new.jinit_NullPathFindingLayer_0();
    }
    method jsget_NULL_PATH_FINDING_LAYER() is rw { $jci_NullPathFindingLayer or org::allbinary::game::layer::NullPathFindingLayer.jclinit; $jsf_NullPathFindingLayer__NULL_PATH_FINDING_LAYER }

    method initFields_NullPathFindingLayer() {
        self;
    }

    method jinit_NullPathFindingLayer_0() {
        self.jinit_Object_0();
        self.initFields_NullPathFindingLayer();
        self;
    }
    method getName_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getEndGeographicMapCellPositionList_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method shouldHandleStartSameAsEnd_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getGeographicMapCellPositionArea_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getHudPaintable_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method handleCost_1($ownerLayer is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getParentLayer_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getRTSLayer2LogHelper_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method setTarget_1($targetGameLayer is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method init_2($geographicMapCellHistory is copy, $geographicMapCellPositionBasicArrayList is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getMoveOutOfBuildAreaPath_1($geographicMapCellPosition is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method setClosestGeographicMapCellHistory_1($pathsList is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method teleportTo_1($geographicMapCellPosition is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method setLoad_1($resource is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getSurroundingGeographicMapCellPositionList_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method isSelected_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method shouldAddWaypointFromBuilding_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method isShowMoreCaptionStates_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method trackTo_1($reason is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method trackToDXY_2($dx is copy, $dy is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method buildingChase_2($allbinaryLayer is copy, $cellPosition is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getTrackingEvent_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method allStop_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method isWaypointListEmptyOrOnlyTargets_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getCurrentGeographicMapCellPosition_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getTopLeftGeographicMapCellPosition_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getCaptionAnimationHelper_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getWaypointBehavior_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getWaypointLogHelper_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getWaypoint2LogHelper_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getWaypointRunnableLogHelper_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getGroupInterface_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method isDestroyed_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getSourceId_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::game::layer::NullPathFindingLayer', org::allbinary::game::layer::NullPathFindingLayer);

