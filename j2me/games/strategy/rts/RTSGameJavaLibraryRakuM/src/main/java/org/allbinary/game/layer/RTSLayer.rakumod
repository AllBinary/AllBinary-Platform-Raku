# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer;
need org::allbinary::game::tick::TickableInterface;
need org::allbinary::game::input::GameInputInterface;
need org::allbinary::game::input::GameKeyEventSourceInterface;
need org::allbinary::game::layer::RTSInterface;
need org::allbinary::game::layer::PathFindingLayerInterface;
my $jci_RTSLayer;
my $jsf_RTSLayer__id = 0;
my $jsf_RTSLayer__MAIN_INDEX = 0;
my $jsf_RTSLayer__SECONDARY_INDEX = 1;

class org::allbinary::game::layer::RTSLayer is org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer does org::allbinary::game::tick::TickableInterface does org::allbinary::game::input::GameInputInterface does org::allbinary::game::input::GameKeyEventSourceInterface does org::allbinary::game::layer::RTSInterface does org::allbinary::game::layer::PathFindingLayerInterface {
    has $.jf_debug is rw = False;
    has $.jf_showMoreCaptionStates is rw = False;
    has $.jf_inputProcessorArray is rw = Any;
    has $.jf_rtsLayer2LogHelper is rw = Any;
    has $.jf_waypointLogHelperP is rw = Any;
    has $.jf_waypoint2LogHelperP is rw = Any;
    has $.jf_waypointRunnableLogHelperP is rw = Any;
    has $.jf_rtsFormInput is rw = Any;
    has $.jf_verticleBuildAnimationInterface is rw = Any;
    has $.jf_rangeAnimation is rw = Any;
    has $.jf_initRangeAnimation is rw = Any;
    has $.jf_sensorRangeAnimation is rw = Any;
    has $.jf_initSensorRangeAnimation is rw = Any;
    has $.jf_baseAnimationInterface is rw = Any;
    has $.jf_buildFrameTimeHelper is rw = Any;
    has $.jf_buildAnimationInterface is rw = Any;
    has $.jf_animationInterface is rw = Any;
    has $.jf_initAnimationInterface is rw = Any;
    has $.jf_indexedButShouldBeRotationAnimationInterface is rw = Any;
    has $.jf_emptyAnimationInterface is rw = Any;
    has $.jf_destroyAnimationInterface is rw = Any;
    has $.jf_fireTimeHelper is rw = Any;
    has $.jf_rootName is rw = Any;
    has $.jf_hashtable is rw = Any;
    has $.jf_BUILD_VALUE is rw = 0;
    has $.jf_geographicMapCellPositionAreaBase is rw = Any;
    has $.jf_healthInterface is rw = Any;
    has $.jf_level is rw = 0;
    has $.jf_maxLevel is rw = 0;
    has $.jf_hackVerticleBuild is rw = 0;
    has $.jf_slightAngle is rw = 0;
    has $.jf_percentCompleteP is rw = 0;
    has $.jf_destroyed is rw = False;
    has $.jf_selected is rw = False;
    has $.jf_rtsLayerUtil is rw = Any;
    has $.jf_layerDistanceUtil is rw = Any;

    submethod TWEAK() { $jci_RTSLayer or org::allbinary::game::layer::RTSLayer.jclinit; }

    method jclinit() {
        return if $jci_RTSLayer;
        $jci_RTSLayer = True;
        org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer.jclinit;
    }
    method jsget_id() is rw { $jci_RTSLayer or org::allbinary::game::layer::RTSLayer.jclinit; $jsf_RTSLayer__id }
    method jsget_MAIN_INDEX() is rw { $jci_RTSLayer or org::allbinary::game::layer::RTSLayer.jclinit; $jsf_RTSLayer__MAIN_INDEX }
    method jsget_SECONDARY_INDEX() is rw { $jci_RTSLayer or org::allbinary::game::layer::RTSLayer.jclinit; $jsf_RTSLayer__SECONDARY_INDEX }

    method initFields_RTSLayer() {
        $!jf_debug = True;
        $!jf_showMoreCaptionStates = $!jf_debug;
        $!jf_inputProcessorArray = JR.newArray(JR.c('org::allbinary::game::input::InputFactory').getInstance_0().jf_MAX, Any);
        $!jf_rtsLayer2LogHelper = JR.c('org::allbinary::game::layer::RTSLayer2LogHelper').getInstance_0();
        $!jf_waypointLogHelperP = JR.c('org::allbinary::game::layer::waypoint::WaypointLogHelper').getInstance_0();
        $!jf_waypoint2LogHelperP = JR.c('org::allbinary::game::layer::waypoint::Waypoint2LogHelper').getInstance_0();
        $!jf_waypointRunnableLogHelperP = JR.c('org::allbinary::game::layer::waypoint::WaypointRunnableLogHelper').getInstance_0();
        $!jf_buildFrameTimeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(50);
        $!jf_fireTimeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(700);
        $!jf_hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        $!jf_BUILD_VALUE = 63;
        $!jf_healthInterface = JR.c('org::allbinary::game::health::Health').jsget_NULL_HEALTH;
        $!jf_level = 1;
        $!jf_maxLevel = 1;
        $!jf_hackVerticleBuild = $!jf_BUILD_VALUE;
        $!jf_slightAngle = 0;
        $!jf_destroyed = False;
        $!jf_selected = False;
        $!jf_rtsLayerUtil = JR.c('org::allbinary::game::layer::RTSLayerUtil').getInstance_0();
        $!jf_layerDistanceUtil = JR.c('org::allbinary::math::LayerDistanceUtil').getInstance_0();
        self;
    }
    method createSimulatedInstance_1($remoteInfo is copy) {
        $jci_RTSLayer or org::allbinary::game::layer::RTSLayer.jclinit;
        my $nullAnimationInterfaceFactoryInterface = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0();
        my $nullIndexedAnimationInterfaceFactoryInterface = JR.c('org::allbinary::animation::NullIndexedAnimationFactory').getFactoryInstance_0();
        return JR.c('org::allbinary::game::layer::RTSLayer').new.jinit_RTSLayer_16(JR.c('org::allbinary::game::multiplayer::layer::RemoteInfo').jsget_REMOTE_INFO, JR.c('org::allbinary::game::identification::GroupFactory').getInstance_0().jf_NULL_GROUP_ARRAY, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::game::health::Health').jsget_NULL_HEALTH, JR.c('org::allbinary::game::input::form::NullRTSFormInputFactory').getInstance_0(), $nullAnimationInterfaceFactoryInterface, $nullIndexedAnimationInterfaceFactoryInterface, $nullAnimationInterfaceFactoryInterface, $nullAnimationInterfaceFactoryInterface, $nullIndexedAnimationInterfaceFactoryInterface, JR.c('org::allbinary::animation::NullIndexedAnimationFactory').getFactoryInstance_0(), JR.c('org::allbinary::graphics::RectangleFactory').jsget_SINGLETON, 0, 0, JR.c('org::allbinary::game::view::TileLayerPositionIntoViewPosition').new.jinit_TileLayerPositionIntoViewPosition_0());
    }
    method jinit_RTSLayer_16($remoteInfo is copy, $groupInterface is copy, $rootName is copy, $name is copy, $healthInterface is copy, $rtsFormInput is copy, $animationInterfaceFactoryInterface is copy, $emptyAnimationInterfaceFactoryInterface is copy, $baseAnimationInterfaceFactoryInterface is copy, $buildAnimationInterfaceFactoryInterface is copy, $verticleBuildAnimationInterfaceFactoryInterface is copy, $proceduralAnimationInterfaceFactoryInterface is copy, $rectangle is copy, $x is copy, $y is copy, $viewPosition is copy) {
        self.jinit_MultiPlayerGameLayer_5($remoteInfo, $groupInterface, $name, $rectangle, $viewPosition);
        self.initFields_RTSLayer();
        self.initInputProcessors_0();
        $!jf_rootName = $rootName;
        $!jf_healthInterface = $healthInterface;
        $!jf_rtsFormInput = $rtsFormInput;
        self.setPosition_3($x, $y, self.jf_z);
        $!jf_verticleBuildAnimationInterface = $verticleBuildAnimationInterfaceFactoryInterface.getInstance_1(0);
        $!jf_buildAnimationInterface = $buildAnimationInterfaceFactoryInterface.getInstance_1(0);
        $!jf_baseAnimationInterface = $baseAnimationInterfaceFactoryInterface.getInstance_1(0);
        $!jf_emptyAnimationInterface = $emptyAnimationInterfaceFactoryInterface.getInstance_1(0);
        $!jf_indexedButShouldBeRotationAnimationInterface = $animationInterfaceFactoryInterface.getInstance_1(0);
        $!jf_initAnimationInterface = $!jf_indexedButShouldBeRotationAnimationInterface;
        $!jf_destroyAnimationInterface = $proceduralAnimationInterfaceFactoryInterface.getInstanceAnimation_1($!jf_indexedButShouldBeRotationAnimationInterface);
        my $animation = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
        $!jf_rangeAnimation = $animation;
        $!jf_initRangeAnimation = $animation;
        $!jf_sensorRangeAnimation = $animation;
        $!jf_initSensorRangeAnimation = $animation;
        $!jf_animationInterface = $!jf_initAnimationInterface;
        $!jf_geographicMapCellPositionAreaBase = JR.c('org::allbinary::game::layer::GeographicMapCellPositionArea').new.jinit_GeographicMapCellPositionArea_1(self);
        self;
    }
    method setAllBinaryGameLayerManager_1($allBinaryGameLayerManager is copy) {
        self.org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::setAllBinaryGameLayerManager_1($allBinaryGameLayerManager);
        my $geographicMapCompositeInterface = self.jf_allBinaryGameLayerManagerP;
        my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        my $tiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0();
        my $viewPosition2 = self.getViewPosition_0();
        $viewPosition2.setTiledLayer_1($tiledLayer);
        self.updateWaypointBehavior_1($geographicMapInterface);
    }
    method updateWaypointBehavior_1($geographicMapInterface is copy) {
        $!jf_geographicMapCellPositionAreaBase.update_1($geographicMapInterface);
    }
    method construct_1($rtsPlayerLayerInterface is copy) {
        JR.c('org::allbinary::view::event::ViewPositionEventHandler').getInstance_0().addListener_1(self);
        $!jf_animationInterface = $!jf_buildAnimationInterface;
        $!jf_hackVerticleBuild = 0;
    }
    method select_0() {
        $!jf_rangeAnimation = $!jf_initRangeAnimation;
        $!jf_sensorRangeAnimation = $!jf_initSensorRangeAnimation;
        self.setSelected_1(True);
    }
    method deselect_0() {
        my $animation = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
        $!jf_rangeAnimation = $animation;
        $!jf_sensorRangeAnimation = $animation;
        self.setSelected_1(False);
    }
    method setSelected_1($selected is copy) {
        $!jf_selected = $selected;
    }
    method isSelected_0() {
        return $!jf_selected;
    }
    method getPercentComplete_0() {
        return $!jf_percentCompleteP;
    }
    method getScrollSelectionForm_0() {
        return JR.c('org::allbinary::graphics::form::ScrollSelectionForm').getNullScrollSelectionForm_0();
    }
    method initInputProcessors_0() {
        JR.c('org::allbinary::game::input::GameInputProcessorUtil').init_1($!jf_inputProcessorArray);
    }
    method processBuiltTick_1($allBinaryLayerManager is copy) {
        $!jf_animationInterface = $!jf_indexedButShouldBeRotationAnimationInterface;
    }
    method processTick_1($allBinaryLayerManager is copy) {
        {
            if (self.isCompleted_0()) {
                self.processBuiltTick_1($allBinaryLayerManager);
            } else {
                self.build_0();
            }
            CATCH { default {
                my $jcaughtN89335 = JR.caught($_);
                if (JR.instanceOf($jcaughtN89335, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN89335;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'processTick', $e);
                } else {
                    JR.throw($jcaughtN89335);
                }
            } }
        }
    }
    method processInput_1($layerManager is copy) {
    }
    method reload_0() {
    }
    method onMovement_1($trackingEvent is copy) {
    }
    method onMovementFound_1($trackingEvent is copy) {
    }
    method paint_1($graphics is copy) {
        self.org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::paintFirst_1($graphics);
        my $viewPosition = self.getViewPosition_0();
        my $viewX = $viewPosition.getX_0();
        my $viewY = $viewPosition.getY_0();
        self.getAnimationInterface_0().paintXY_3($graphics, $viewX, $viewY);
    }
    method damage_2($damage is copy, $damageType is copy) {
    }
    method getSourceId_0() {
        return $jsf_RTSLayer__id;
    }
    method downgrade_0() {
        $!jf_rtsLayerUtil.downgrade_1(self);
    }
    method upgrade_0() {
        $!jf_rtsLayerUtil.upgrade_1(self);
    }
    method isCompleted_0() {
        if (($!jf_hackVerticleBuild < $!jf_BUILD_VALUE)) {
            return False;
        } else {
            return True;
        }
    }
    method build_0() {
        if ($!jf_buildFrameTimeHelper.isTimeTNT_0()) {
            $!jf_animationInterface = $!jf_buildAnimationInterface;
            $!jf_verticleBuildAnimationInterface.nextFrame_0();
            JR.inc('INT', $!jf_hackVerticleBuild, 1);
        }
        $!jf_percentCompleteP = JR.idiv(JR.i32(100 * $!jf_hackVerticleBuild), $!jf_BUILD_VALUE);
        self.getHudPaintable_0().updateInfo_0();
    }
    method isSelfUpgradeable_0() {
        return True;
    }
    method getCost_0() {
        return $!jf_rtsLayerUtil.getCost_1(self);
    }
    method getDowngradeCost_0() {
        return $!jf_rtsLayerUtil.getDowngradeCost_1(self);
    }
    method getUpgradeCost_0() {
        return $!jf_rtsLayerUtil.getUpgradeCost_1(self);
    }
    method isUpgradeable_0() {
        if ((self.getLevel_0() < self.getMaxLevel_0())) {
            return True;
        } else {
            return False;
        }
    }
    method isDowngradeable_0() {
        if ((self.getLevel_0() > 1)) {
            return True;
        } else {
            return False;
        }
    }
    method getLevel_0() {
        return $!jf_level;
    }
    method setLevel_1($level is copy) {
        $!jf_level = $level;
    }
    method getVerticleBuildAnimationInterface_0() {
        return $!jf_verticleBuildAnimationInterface;
    }
    method getAnimationInterface_0() {
        return $!jf_animationInterface;
    }
    method setAnimationInterface_1($animationInterface is copy) {
        $!jf_animationInterface = $animationInterface;
    }
    method setTarget_1($targetGameLayer is copy) {
        my $anotherTargetDistance = $!jf_layerDistanceUtil.getDistance_2(self, $targetGameLayer);
        my $waypointBehaviorBase = self.getWaypointBehavior_0();
        $waypointBehaviorBase.setTargetWithDistance_2($targetGameLayer, $anotherTargetDistance);
    }
    method createHudPaintable_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getHudPaintable_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getMaxLevel_0() {
        return $!jf_maxLevel;
    }
    method setMaxLevel_1($maxLevel is copy) {
        $!jf_maxLevel = $maxLevel;
    }
    method getHealthInterface_0() {
        return $!jf_healthInterface;
    }
    method setHealthInterface_1($healthInterface is copy) {
        $!jf_healthInterface = $healthInterface;
    }
    method getRTSFormInput_0() {
        return $!jf_rtsFormInput;
    }
    method isDestroyed_0() {
        return $!jf_destroyed;
    }
    method setDestroyed_1($destroyed is copy) {
        $!jf_destroyed = $destroyed;
        if (self.isDestroyed_0()) {
            JR.c('org::allbinary::game::combat::destroy::DestroyedLayerProcessor').getInstance_0().add_1(self);
            JR.c('org::allbinary::view::event::ViewPositionEventHandler').getInstance_0().removeListener_1(self);
        }
    }
    method getEndGeographicMapCellPositionList_0() {
        return $!jf_geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0();
    }
    method getGeographicMapCellPositionArea_0() {
        return $!jf_geographicMapCellPositionAreaBase;
    }
    method shouldHandleStartSameAsEnd_0() {
        return True;
    }
    method handleCost_1($ownerLayer is copy) {
    }
    method getWaypointBehavior_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getParentLayer_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getRTSLayer2LogHelper_0() {
        return $!jf_rtsLayer2LogHelper;
    }
    method getWaypointLogHelper_0() {
        return $!jf_waypointLogHelperP;
    }
    method getWaypoint2LogHelper_0() {
        return $!jf_waypoint2LogHelperP;
    }
    method getWaypointRunnableLogHelper_0() {
        return $!jf_waypointRunnableLogHelperP;
    }
    method shouldAddWaypointFromBuilding_0() {
        return False;
    }
    method getCaptionAnimationHelper_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method isShowMoreCaptionStates_0() {
        return $!jf_showMoreCaptionStates;
    }
    method init_2($geographicMapCellHistory is copy, $geographicMapCellPositionBasicArrayList is copy) {
    }
    method getCurrentGeographicMapCellPosition_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getTopLeftGeographicMapCellPosition_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getMoveOutOfBuildAreaPath_1($geographicMapCellPosition is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method setClosestGeographicMapCellHistory_1($pathsList is copy) {
    }
    method teleportTo_1($geographicMapCellPosition is copy) {
    }
    method setLoad_1($resource is copy) {
    }
    method getSurroundingGeographicMapCellPositionList_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method trackTo_1($reason is copy) {
    }
    method trackToDXY_2($dx is copy, $dy is copy) {
    }
    method isWaypointListEmptyOrOnlyTargets_0() {
        return False;
    }
    method getTrackingEvent_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method buildingChase_2($allbinaryLayer is copy, $cellPosition is copy) {
        return False;
    }
    method allStop_0() {
    }
    method getMinStaticType_0() {
        $jci_RTSLayer or org::allbinary::game::layer::RTSLayer.jclinit;
        return 1;
    }
    method getMaxStaticType_0() {
        $jci_RTSLayer or org::allbinary::game::layer::RTSLayer.jclinit;
        return 4;
    }
    method isRTSLayer_1($layerInterface is copy) {
        $jci_RTSLayer or org::allbinary::game::layer::RTSLayer.jclinit;
        if ((($layerInterface.getType_0() >= JR.c('org::allbinary::game::layer::RTSLayer').getMinStaticType_0()) && ($layerInterface.getType_0() <= JR.c('org::allbinary::game::layer::RTSLayer').getMaxStaticType_0()))) {
            return True;
        }
        return False;
    }
    method implmentsTickableInterface_0() {
        return True;
    }
    method implmentsGameInputInterface_0() {
        return True;
    }
    method getRootName_0() {
        return $!jf_rootName;
    }
    method getRotationAnimationInterface_0() {
        return $!jf_indexedButShouldBeRotationAnimationInterface;
    }
    method setFrame_1($index is copy) {
        self.getRotationAnimationInterface_0().setFrame_1($index);
    }
    method setRotationAnimationInterface_1($rotationAnimationInterface is copy) {
        $!jf_indexedButShouldBeRotationAnimationInterface = $rotationAnimationInterface;
    }
}


JR.register('org::allbinary::game::layer::RTSLayer', org::allbinary::game::layer::RTSLayer);

