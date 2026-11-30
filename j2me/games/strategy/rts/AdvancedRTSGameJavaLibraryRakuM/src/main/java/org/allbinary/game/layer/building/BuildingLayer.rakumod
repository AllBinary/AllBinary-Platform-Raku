# Generated Code Do Not Modify
# package org.allbinary.game.layer.building
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::AdvancedRTSGameLayer;
need org::allbinary::animation::RotationAnimationInterfaceCompositeInterface;
need org::allbinary::game::tracking::TrackingEventListenerInterface;
my $jci_BuildingLayer;

class org::allbinary::game::layer::building::BuildingLayer is org::allbinary::game::layer::AdvancedRTSGameLayer does org::allbinary::animation::RotationAnimationInterfaceCompositeInterface does org::allbinary::game::tracking::TrackingEventListenerInterface {
    has $.jf_buildingLevelCost is rw = 0;
    has $.jf_productivity is rw = 0;
    has $.jf_efficiency is rw = 0;
    has $.jf_efficiencyPerLevel is rw = 0;
    has $.jf_trackingEvent is rw = Any;
    has $.jf_damageFloaters is rw = Any;
    has $.jf_damageFloatersPaintableInterface is rw = Any;
    has $.jf_healthBar is rw = Any;
    has $.jf_pathsHashtable is rw = Any;
    has $.jf_local is rw = False;
    has $.jf_timeDelayHelper is rw = Any;

    submethod TWEAK() { $jci_BuildingLayer or org::allbinary::game::layer::building::BuildingLayer.jclinit; }

    method jclinit() {
        return if $jci_BuildingLayer;
        $jci_BuildingLayer = True;
        org::allbinary::game::layer::AdvancedRTSGameLayer.jclinit;
    }

    method initFields_BuildingLayer() {
        $!jf_timeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(3000);
        self;
    }
    method createSimulated_0() {
        $jci_BuildingLayer or org::allbinary::game::layer::building::BuildingLayer.jclinit;
        my $nullAnimationInterfaceFactoryInterface = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0();
        my $nullIndexedAnimationInterfaceFactoryInterface = JR.c('org::allbinary::animation::NullIndexedAnimationFactory').getFactoryInstance_0();
        return JR.c('org::allbinary::game::layer::building::BuildingLayer').new.jinit_BuildingLayer_17(JR.c('org::allbinary::game::multiplayer::layer::RemoteInfo').jsget_REMOTE_INFO, JR.c('org::allbinary::game::layer::building::SimulatedBuildingPropertiesFactory').getInstance_0(), JR.c('org::allbinary::game::layer::AdvancedRTSProperties').createPropertiesSimulated_0(), JR.c('org::allbinary::game::identification::GroupFactory').getInstance_0().jf_NULL_GROUP_ARRAY, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::game::health::Health').jsget_NULL_HEALTH, JR.c('org::allbinary::game::input::form::NullRTSFormInputFactory').getInstance_0(), $nullAnimationInterfaceFactoryInterface, $nullIndexedAnimationInterfaceFactoryInterface, $nullAnimationInterfaceFactoryInterface, $nullAnimationInterfaceFactoryInterface, $nullIndexedAnimationInterfaceFactoryInterface, JR.c('org::allbinary::animation::NullIndexedAnimationFactory').getFactoryInstance_0(), JR.c('org::allbinary::graphics::RectangleFactory').jsget_SINGLETON, 0, 0);
    }
    method jinit_BuildingLayer_17($remoteInfo is copy, $buildingPropertiesFactory is copy, $advancedRTSProperties is copy, $groupInterface is copy, $rootName is copy, $name is copy, $healthInterface is copy, $rtsFormInput is copy, $animationInterfaceFactoryInterface is copy, $emptyAnimationInterfaceFactoryInterface is copy, $baseAnimationInterfaceFactoryInterface is copy, $buildAnimationInterfaceFactoryInterface is copy, $verticleBuildAnimationInterfaceFactoryInterface is copy, $proceduralAnimationInterfaceFactoryInterface is copy, $rectangle is copy, $x is copy, $y is copy) {
        self.jinit_AdvancedRTSGameLayer_18($remoteInfo, JR.c('org::allbinary::game::layer::NullPathFindingLayer').jsget_NULL_PATH_FINDING_LAYER, $advancedRTSProperties, $groupInterface, $rootName, $name, $healthInterface, $rtsFormInput, $animationInterfaceFactoryInterface, $emptyAnimationInterfaceFactoryInterface, $baseAnimationInterfaceFactoryInterface, $buildAnimationInterfaceFactoryInterface, $verticleBuildAnimationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y, JR.c('org::allbinary::game::view::TileLayerPositionIntoViewPosition').new.jinit_TileLayerPositionIntoViewPosition_0());
        self.initFields_BuildingLayer();
        self.setCollidableInferface_1(JR.c('org::allbinary::game::layer::CollidableRTSBehavior').new.jinit_CollidableRTSBehavior_1(True));
        self.getWaypointBehavior_0().setWaypoint_1(JR.c('org::allbinary::game::layer::waypoint::Waypoint').new.jinit_Waypoint_2(self, JR.c('org::allbinary::media::audio::SelectSound').getInstance_0()));
        $!jf_damageFloaters = $buildingPropertiesFactory.getDamageFloaters_1(self);
        $!jf_damageFloatersPaintableInterface = $buildingPropertiesFactory.jf_damageFloatersPaintableInterface;
        $!jf_healthBar = $buildingPropertiesFactory.getHealthBar_1(self);
        $!jf_pathsHashtable = $buildingPropertiesFactory.getHashtable_0();
        self.setMaxLevel_1(30);
        self.setProductivity_1(1);
        self.setEfficiency_1(self.calculateEfficiency_0());
        $!jf_efficiencyPerLevel = $buildingPropertiesFactory.getEfficiencyPerLevel_1(self);
        $!jf_efficiency = $!jf_efficiencyPerLevel;
        self.generateMoveOutOfBuildAreaPaths_0();
        $!jf_trackingEvent = $buildingPropertiesFactory.getTrackingEvent_1(self);
        self;
    }
    method initVisibility_1($rtsPlayerLayerInterface is copy) {
        my $advancedRTSPlayerLayerInterface = $rtsPlayerLayerInterface;
        if ($advancedRTSPlayerLayerInterface.isLocalPlayer_0()) {
            $!jf_local = True;
            self.addVisibility_0();
        } else {
            $!jf_local = False;
        }
        self.org::allbinary::game::layer::AdvancedRTSGameLayer::initVisibility_1($rtsPlayerLayerInterface);
    }
    method construct_1($rtsPlayerLayerInterface is copy) {
        self.org::allbinary::game::layer::AdvancedRTSGameLayer::construct_1($rtsPlayerLayerInterface);
        JR.c('org::allbinary::game::tracking::TrackingEventHandler').getInstance_0().addListenerInterface_1(self);
    }
    method onMovement_1($trackingEvent is copy) {
        {
            my $layerInterface = $trackingEvent.getLayerInterface_0();
            if ((!JR.same($layerInterface.getGroupInterface_0()[0], self.getGroupInterface_0()[0]))) {
                $layerInterface.onMovementFound_1($!jf_trackingEvent);
            }
            CATCH { default {
                my $jcaughtN87509 = JR.caught($_);
                if (JR.instanceOf($jcaughtN87509, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN87509;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'onMovement', $e);
                } else {
                    JR.throw($jcaughtN87509);
                }
            } }
        }
    }
    method processBuiltTick_1($allBinaryLayerManager is copy) {
        if (self.getHealthInterface_0().isDamaged_0()) {
            self.setAnimationInterface_1(self.jf_destroyAnimationInterface);
        }
        if ((!self.getHealthInterface_0().isAlive_0())) {
            if (self.isReadyForExplosion_0()) {
                my $currentFrame = self.jf_destroyAnimationInterface.getFrame_0();
                my $size = JR.i32(self.jf_destroyAnimationInterface.getSize_0() - 1);
                if ((($currentFrame == $size) && (!$!jf_timeDelayHelper.isTimeTNT_0()))) {
                    if ((!self.getHealthInterface_0().isAlive_0())) {
                        self.setDestroyed_1(True);
                    }
                } else {
                    self.jf_destroyAnimationInterface.nextFrame_0();
                }
            } else {
                self.setAnimationInterface_1(self.jf_destroyAnimationInterface);
                JR.c('org::allbinary::media::audio::SecondaryPlayerQueueFactory').getInstance_0().add_1(JR.c('org::allbinary::ag::weapon::media::audio::ExplosionBasicSound').getInstance_0());
                self.jf_shakeListener.onSmallShakeEvent_0();
                self.jf_vibration.vibrate_3(self.jf_duration, 0, 0);
                $!jf_timeDelayHelper.setStartTimeTNT_0();
                self.setReadyForExplosion_1(True);
            }
        } else {
            self.org::allbinary::game::layer::AdvancedRTSGameLayer::processBuiltTick_1($allBinaryLayerManager);
        }
        self.jf_indexedButShouldBeRotationAnimationInterface.nextFrame_0();
    }
    method calculateEfficiency_0() {
        return $!jf_efficiencyPerLevel;
    }
    method getCost_0() {
        my $total = JR.c('org::allbinary::game::layer::RTSLayerUtil').getInstance_0().getCostExponential_1((JR.i32(self.getLevel_0() * self.getBuildingLevelCost_0())));
        return JR.i32($total);
    }
    method getDowngradeCost_0() {
        my $downgradeCost = JR.c('org::allbinary::game::layer::RTSLayerUtil').getInstance_0().getCostExponential_1((JR.i32((JR.i32(self.getLevel_0() - 1)) * self.getBuildingLevelCost_0())));
        self.jf_logUtil.putF_3((JR.s('Cost: ') ~ JR.str($downgradeCost)), self, 'getDowngradeCost');
        return JR.idiv(JR.i32(JR.i32($downgradeCost) * 9), 10);
    }
    method getUpgradeCost_0() {
        my $upgradeCost = JR.c('org::allbinary::game::layer::RTSLayerUtil').getInstance_0().getCostExponential_1((JR.i32((JR.i32(self.getLevel_0() + 1)) * self.getBuildingLevelCost_0())));
        return JR.i32($upgradeCost);
    }
    method downgrade_0() {
        self.org::allbinary::game::layer::AdvancedRTSGameLayer::downgrade_0();
        self.setProductivity_1(JR.i32(self.getProductivity_0() - 1));
        self.setEfficiency_1(JR.i32(self.getEfficiency_0() - self.calculateEfficiency_0()));
        self.getHealthInterface_0().setMaxHealth_1(JR.i32(self.getHealthInterface_0().getMaxHealth_0() - (JR.i32((JR.i32(self.getLevel_0() + 1)) * 100))));
    }
    method upgrade_0() {
        self.org::allbinary::game::layer::AdvancedRTSGameLayer::upgrade_0();
        self.setProductivity_1(JR.i32(self.getProductivity_0() + 1));
        self.setEfficiency_1(JR.i32(self.getEfficiency_0() + self.calculateEfficiency_0()));
        self.getHealthInterface_0().setMaxHealth_1(JR.i32(self.getHealthInterface_0().getMaxHealth_0() + (JR.i32(self.getLevel_0() * 100))));
    }
    method getBuildingLevelCost_0() {
        return $!jf_buildingLevelCost;
    }
    method setBuildingLevelCost_1($buildingLevelCost is copy) {
        $!jf_buildingLevelCost = $buildingLevelCost;
    }
    method getProductivity_0() {
        return $!jf_productivity;
    }
    method setProductivity_1($productivity is copy) {
        $!jf_productivity = $productivity;
    }
    method getEfficiency_0() {
        return $!jf_efficiency;
    }
    method setEfficiency_1($efficiency is copy) {
        $!jf_efficiency = $efficiency;
    }
    method generateMoveOutOfBuildAreaPaths_0() {
        my $occupyList = self.jf_geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0();
        my $surroundList = self.jf_geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList_0();
        my $NO_DIRECTION = JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_NO_DIRECTION;
        my $geographicMapDirectionUtil = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil').getInstance_0();
        my $pathsList = Any;
        my $occupyGeographicMapCellPosition = Any;
        my $surroundGeographicMapCellPosition = Any;
        my $list = Any;
        {
            my $index2 = JR.i32($occupyList.size_0() - 1);
            loop (; ($index2 >= 0); JR.inc('INT', $index2, -1)) {
            $pathsList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $occupyGeographicMapCellPosition = $occupyList.get_1($index2);
            {
                my $index = JR.i32($surroundList.size_0() - 1);
                loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
                $surroundGeographicMapCellPosition = $surroundList.get_1($index);
                if ((!JR.same($geographicMapDirectionUtil.getEightDirectionFromCellPositionToAdjacentCellPosition_2($surroundGeographicMapCellPosition, $occupyGeographicMapCellPosition), $NO_DIRECTION))) {
                    $list = JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1(1);
                    $list.add_1($surroundGeographicMapCellPosition);
                    $pathsList.add_1($list);
                }
            }
            }
            $!jf_pathsHashtable.put_2($occupyGeographicMapCellPosition, $pathsList);
        }
        }
    }
    method getMoveOutOfBuildAreaPath_1($geographicMapCellPosition is copy) {
        my $pathsList = $!jf_pathsHashtable.get_1($geographicMapCellPosition);
        return $pathsList;
    }
    method getEndGeographicMapCellPositionList_0() {
        return self.jf_geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList_0();
    }
    method shouldHandleStartSameAsEnd_0() {
        return False;
    }
    method paint_1($graphics is copy) {
        if (self.isVisible_0()) {
            self.org::allbinary::game::layer::AdvancedRTSGameLayer::paint_1($graphics);
            $!jf_damageFloatersPaintableInterface.paint_1($graphics);
            $!jf_healthBar.paint_1($graphics);
        }
    }
    method damage_2($damage is copy, $damageType is copy) {
        self.org::allbinary::game::layer::AdvancedRTSGameLayer::damage_2($damage, $damageType);
        $!jf_damageFloaters.add_1($damage);
        if (($damage > 0)) {
            self.getHealthInterface_0().damage_1($damage);
        }
    }
    method getDamage_1($damageType is copy) {
        return 0;
    }
    method addVisibility_0() {
        my $geographicMapCellPositionArea = self.jf_geographicMapCellPositionAreaBase;
        my $occupyList = $geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0();
        JR.c('org::allbinary::game::input::form::VisibleCellPositionsSingleton').getInstance_0().addStationaryCellPositions_1($occupyList);
        my $surroundList = $geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList_0();
        JR.c('org::allbinary::game::input::form::VisibleCellPositionsSingleton').getInstance_0().addStationaryCellPositions_1($surroundList);
    }
    method removeVisibility_0() {
        my $occupyList = self.jf_geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0();
        JR.c('org::allbinary::game::input::form::VisibleCellPositionsSingleton').getInstance_0().removeStationaryCellPositions_1($occupyList);
        my $surroundList = self.jf_geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList_0();
        JR.c('org::allbinary::game::input::form::VisibleCellPositionsSingleton').getInstance_0().removeStationaryCellPositions_1($surroundList);
    }
    method setDestroyed_1($destroyed is copy) {
        self.org::allbinary::game::layer::AdvancedRTSGameLayer::setDestroyed_1($destroyed);
        if (self.isDestroyed_0()) {
            JR.c('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory').getInstance_0().removeAll_1(self);
            JR.c('org::allbinary::game::tracking::TrackingEventHandler').getInstance_0().removeListener_1(self);
            if ($!jf_local) {
                self.removeVisibility_0();
            }
            if ((!self.getHealthInterface_0().isAlive_0())) {
                my $damage = self.getHealthInterface_0().getMaxHealth_0();
                if (($damage > 10)) {
                    JR.c('org::allbinary::media::audio::SecondaryPlayerQueueFactory').getInstance_0().add_1(JR.c('org::allbinary::ag::weapon::media::audio::ExplosionBasicSound').getInstance_0());
                    if (($damage < 100)) {
                        self.jf_shakeListener.onSmallShakeEvent_0();
                        self.jf_vibration.vibrate_3(self.jf_duration, 0, 0);
                    } elsif (($damage < 1000)) {
                        self.jf_shakeListener.onMediumShakeEvent_0();
                        self.jf_vibration.vibrate_3(JR.arith('MULTIPLY', self.jf_duration, 2), 0, 0);
                    } elsif (($damage < 3000)) {
                        self.jf_shakeListener.onLargeShakeEvent_0();
                        self.jf_vibration.vibrate_3(JR.arith('MULTIPLY', self.jf_duration, 4), 0, 0);
                    }
                }
            }
        }
    }
    method createHudPaintable_0() {
        my $buildingInfoHudPaintable = JR.c('org::allbinary::game::layer::building::BuildingInfoHudPaintable').getInstance_0();
        $buildingInfoHudPaintable.setBasicColorP_1(self.jf_allBinaryGameLayerManagerP.getForegroundBasicColor_0());
        $buildingInfoHudPaintable.setRtsLayer_1(self);
        return $buildingInfoHudPaintable;
    }
    method getHudPaintable_0() {
        my $buildingInfoHudPaintable = JR.c('org::allbinary::game::layer::building::BuildingInfoHudPaintable').getInstance_0();
        return $buildingInfoHudPaintable;
    }
    method getType_0() {
        return JR.c('org::allbinary::game::layer::building::BuildingLayer').getStaticType_0();
    }
    method getStaticType_0() {
        $jci_BuildingLayer or org::allbinary::game::layer::building::BuildingLayer.jclinit;
        return 2;
    }
    method getRotationAnimationInterface_0() {
        return self.org::allbinary::game::layer::AdvancedRTSGameLayer::getRotationAnimationInterface_0();
    }
    method setFrame_1($index is copy) {
        self.org::allbinary::game::layer::AdvancedRTSGameLayer::setFrame_1($index);
    }
}


JR.register('org::allbinary::game::layer::building::BuildingLayer', org::allbinary::game::layer::building::BuildingLayer);

