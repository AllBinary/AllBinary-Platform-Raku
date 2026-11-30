# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_RTSLayerLogHelper;
my $jsf_RTSLayerLogHelper__instance = Any;

class org::allbinary::game::layer::RTSLayerLogHelper is java::lang::Object {

    submethod TWEAK() { $jci_RTSLayerLogHelper or org::allbinary::game::layer::RTSLayerLogHelper.jclinit; }

    method jclinit() {
        return if $jci_RTSLayerLogHelper;
        $jci_RTSLayerLogHelper = True;
        $jsf_RTSLayerLogHelper__instance = JR.c('org::allbinary::game::layer::RTSLayerLogHelper').new.jinit_RTSLayerLogHelper_0();
    }
    method jsget_instance() is rw { $jci_RTSLayerLogHelper or org::allbinary::game::layer::RTSLayerLogHelper.jclinit; $jsf_RTSLayerLogHelper__instance }

    method initFields_RTSLayerLogHelper() {
        self;
    }

    method jinit_RTSLayerLogHelper_0() {
        self.jinit_Object_0();
        self.initFields_RTSLayerLogHelper();
        self;
    }
    method getInstance_0() {
        $jci_RTSLayerLogHelper or org::allbinary::game::layer::RTSLayerLogHelper.jclinit;
        return $jsf_RTSLayerLogHelper__instance;
    }
    method setClosestGeographicMapCellHistory_2($associatedAdvancedRTSGameLayer is copy, $pathsList is copy) {
    }
    method trackTo_5($associatedAdvancedRTSGameLayer is copy, $nextUnvisitedPathGeographicMapCellPosition is copy, $dx is copy, $dy is copy, $reason is copy) {
    }
    method turnTo_8($associatedAdvancedRTSGameLayer is copy, $dx is copy, $dy is copy, $angleInfo is copy, $angle is copy, $movementAngle is copy, $evading is copy, $targetAngle is copy) {
    }
    method doneMoving_1($associatedAdvancedRTSGameLayer is copy) {
    }
    method closeEnough_1($associatedAdvancedRTSGameLayer is copy) {
    }
    method movingLeft_1($associatedAdvancedRTSGameLayer is copy) {
    }
    method movingRight_1($associatedAdvancedRTSGameLayer is copy) {
    }
    method movingUp_1($associatedAdvancedRTSGameLayer is copy) {
    }
    method movingDown_1($associatedAdvancedRTSGameLayer is copy) {
    }
    method currentMoveEnded_1($associatedAdvancedRTSGameLayer is copy) {
    }
    method evade_1($associatedAdvancedRTSGameLayer is copy) {
    }
    method rotateLeft_1($associatedAdvancedRTSGameLayer is copy) {
    }
    method rotateRight_1($associatedAdvancedRTSGameLayer is copy) {
    }
    method handle_2($associatedAdvancedRTSGameLayer is copy, $movementAngle is copy) {
    }
    method noRotation_1($associatedAdvancedRTSGameLayer is copy) {
    }
    method notOnPath_4($associatedAdvancedRTSGameLayer is copy, $geographicMapCellHistory is copy, $currentGeographicMapCellPosition is copy, $pathList is copy) {
    }
}


JR.register('org::allbinary::game::layer::RTSLayerLogHelper', org::allbinary::game::layer::RTSLayerLogHelper);

