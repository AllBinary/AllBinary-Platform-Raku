# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::AdvancedRTSGameLayer;
need org::allbinary::game::layer::building::event::BuildingEventListenerInterface;
need org::allbinary::game::tracking::TrackingEventListenerInterface;
my $jci_UnitLayer;
my $jsf_UnitLayer__partialPositionList = Any;
my $jsf_UnitLayer__SENSOR_RANGE_MULTIPLIER = 6;
my $jsf_UnitLayer__MOVE = 'Moving';

class org::allbinary::game::layer::unit::UnitLayer is org::allbinary::game::layer::AdvancedRTSGameLayer does org::allbinary::game::layer::building::event::BuildingEventListenerInterface does org::allbinary::game::tracking::TrackingEventListenerInterface {
    has $.jf_basicColorFactory is rw = Any;
    has $.jf_groupCommonFactory is rw = Any;
    has $.jf_layerPartialCellPositionsUtil is rw = Any;
    has $.jf_layerDistanceUtil is rw = Any;
    has $.jf_angleFactory is rw = Any;
    has $.jf_cellPositionFactory is rw = Any;
    has $.jf_maxResourceLoad is rw = 0;
    has $.jf_vehicleProperties is rw = Any;
    has $.jf_accelerationBasicDecimal is rw = Any;
    has $.jf_decelerationBasicDecimal is rw = Any;
    has $.jf_trackingEvent is rw = Any;
    has $.jf_damageFloaters is rw = Any;
    has $.jf_damageFloatersPaintableInterface is rw = Any;
    has $.jf_healthBar is rw = Any;
    has $.jf_moveSoundInterface is rw = Any;
    has $.jf_initResourceAnimation is rw = Any;
    has $.jf_resourceAnimation is rw = Any;
    has $.jf_initPathAnimation is rw = Any;
    has $.jf_pathAnimation is rw = Any;
    has $.jf_captionAnimationHelper is rw = Any;
    has $.jf_decalAnimation is rw = Any;
    has $.jf_waypointLayerInterfaceFactoryInterface is rw = Any;
    has $.jf_resourceLoad is rw = 0;
    has $.jf_weaponRange is rw = 0;
    has $.jf_rtsLogHelper is rw = Any;
    has $.jf_rotationAnimationInterfaceP is rw = Any;
    has $.jf_movementAngle is rw = Any;
    has $.jf_steeringInsideGeographicMapCellPosition is rw = Any;
    has $.jf_sensorGeographicMapCellPositionList is rw = Any;
    has $.jf_CAPITAL_EVENT is rw = Any;

    submethod TWEAK() { $jci_UnitLayer or org::allbinary::game::layer::unit::UnitLayer.jclinit; }

    method jclinit() {
        return if $jci_UnitLayer;
        $jci_UnitLayer = True;
        org::allbinary::game::layer::AdvancedRTSGameLayer.jclinit;
        $jsf_UnitLayer__partialPositionList = JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1(4);
    }
    method jsget_partialPositionList() is rw { $jci_UnitLayer or org::allbinary::game::layer::unit::UnitLayer.jclinit; $jsf_UnitLayer__partialPositionList }
    method jsget_SENSOR_RANGE_MULTIPLIER() is rw { $jci_UnitLayer or org::allbinary::game::layer::unit::UnitLayer.jclinit; $jsf_UnitLayer__SENSOR_RANGE_MULTIPLIER }
    method jsget_MOVE() is rw { $jci_UnitLayer or org::allbinary::game::layer::unit::UnitLayer.jclinit; $jsf_UnitLayer__MOVE }

    method initFields_UnitLayer() {
        $!jf_basicColorFactory = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0();
        $!jf_groupCommonFactory = JR.c('org::allbinary::game::identification::GroupCommonFactory').getInstance_0();
        $!jf_layerPartialCellPositionsUtil = JR.c('org::allbinary::game::layer::geographic::map::LayerPartialCellPositionsUtil').getInstance_0();
        $!jf_layerDistanceUtil = JR.c('org::allbinary::math::LayerDistanceUtil').getInstance_0();
        $!jf_angleFactory = JR.c('org::allbinary::math::AngleFactory').getInstance_0();
        $!jf_cellPositionFactory = JR.c('org::allbinary::graphics::CellPositionFactory').getInstance_0();
        $!jf_accelerationBasicDecimal = JR.c('org::allbinary::logic::math::BasicDecimal').new.jinit_BasicDecimal_1(1600);
        $!jf_decelerationBasicDecimal = JR.c('org::allbinary::logic::math::BasicDecimal').new.jinit_BasicDecimal_1(JR.i32(-1000));
        $!jf_resourceAnimation = JR.c('org::allbinary::animation::NullIndexedAnimationFactory').getFactoryInstance_0().getInstance_1(0);
        $!jf_pathAnimation = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
        $!jf_captionAnimationHelper = JR.c('org::allbinary::animation::caption::CaptionAnimationHelper').new.jinit_CaptionAnimationHelper_5(JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0().get_1(JR.c('org::allbinary::game::layer::LayerCaptionResources').getInstance_0().jf_RESOURCE).getInstance_1(0), JR.i32(-23), JR.i32(-25), 6, 0);
        $!jf_resourceLoad = 0;
        $!jf_rtsLogHelper = JR.c('org::allbinary::game::layer::RTSLayerLogHelper').getInstance_0();
        $!jf_movementAngle = $!jf_angleFactory.jf_NOT_ANGLE;
        $!jf_steeringInsideGeographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $!jf_sensorGeographicMapCellPositionList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_CAPITAL_EVENT = JR.c('org::allbinary::game::layer::capital::event::CapitalEvent').new.jinit_CapitalEvent_1(self);
        self;
    }
    method jinit_UnitLayer_25($remoteInfo is copy, $parentLayer is copy, $advancedRTSProperties is copy, $groupInterface is copy, $rootName is copy, $name is copy, $vehicleProperties is copy, $healthInterface is copy, $maxResourceLoad is copy, $moveSoundInterface is copy, $waypointLayerInterfaceFactoryInterface is copy, $animationInterfaceFactoryInterface is copy, $emptyAnimationInterfaceFactoryInterface is copy, $baseAnimationInterfaceFactoryInterface is copy, $buildAnimationInterfaceFactoryInterface is copy, $verticleBuildAnimationInterfaceFactoryInterface is copy, $decalAnimationInterfaceFactoryInterface is copy, $resourceAnimationInterfaceFactoryInterface is copy, $proceduralAnimationInterfaceFactoryInterface is copy, $rectangle is copy, $direction is copy, $x is copy, $y is copy, $z is copy, $viewPosition is copy) {
        self.jinit_AdvancedRTSGameLayer_18($remoteInfo, $parentLayer, $advancedRTSProperties, $groupInterface, $rootName, $name, $healthInterface, JR.c('org::allbinary::game::input::form::WaypointRTSFormInput').new.jinit_WaypointRTSFormInput_2($groupInterface, True), $animationInterfaceFactoryInterface, $emptyAnimationInterfaceFactoryInterface, $baseAnimationInterfaceFactoryInterface, $buildAnimationInterfaceFactoryInterface, $verticleBuildAnimationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y, $viewPosition);
        self.initFields_UnitLayer();
        self.setCollidableInferface_1(JR.c('org::allbinary::game::layer::unit::CollidableUnitBehavior').new.jinit_CollidableUnitBehavior_1(True));
        $!jf_waypointLayerInterfaceFactoryInterface = $waypointLayerInterfaceFactoryInterface;
        $!jf_maxResourceLoad = $maxResourceLoad.shortValue_0();
        $!jf_moveSoundInterface = $moveSoundInterface;
        if (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').getInstance_0().jf_DAMAGE_FLOATERS)) {
            $!jf_damageFloaters = JR.c('org::allbinary::game::combat::damage::PtsDamageFloaters').new.jinit_PtsDamageFloaters_1(self);
            $!jf_damageFloatersPaintableInterface = $!jf_damageFloaters;
        } else {
            $!jf_damageFloatersPaintableInterface = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
            $!jf_damageFloaters = JR.c('org::allbinary::game::combat::damage::DamageFloaters').new.jinit_DamageFloaters_0();
        }
        if (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').getInstance_0().jf_HEALTH_BARS)) {
            $!jf_healthBar = JR.c('org::allbinary::game::health::HealthBar').new.jinit_HealthBar_4(self, self.getHealthInterface_0(), JR.c('org::allbinary::game::health::HealthBarTwodAnimation').new.jinit_HealthBarTwodAnimation_2(self, JR.c('org::allbinary::game::graphics::hud::BasicHudFactory').getInstance_0().jf_BOTTOMLEFT), JR.i32(-1));
        } else {
            $!jf_healthBar = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        }
        $!jf_decalAnimation = $decalAnimationInterfaceFactoryInterface.getInstance_1(0);
        $!jf_initResourceAnimation = $resourceAnimationInterfaceFactoryInterface.getInstance_1(0);
        $!jf_initResourceAnimation.setFrameByDirection_1($direction);
        $!jf_decalAnimation.setFrameByDirection_1($direction);
        $!jf_rotationAnimationInterfaceP = self.jf_indexedButShouldBeRotationAnimationInterface;
        $!jf_rotationAnimationInterfaceP.setFrameByDirection_1($direction);
        self.setMaxLevel_1(12);
        $!jf_vehicleProperties = $vehicleProperties;
        $!jf_trackingEvent = JR.c('org::allbinary::game::tracking::TrackingEvent').new.jinit_TrackingEvent_1(self);
        $!jf_initPathAnimation = JR.c('org::allbinary::game::layer::PathAnimation').new.jinit_PathAnimation_2(self, JR.c('org::allbinary::game::layer::LinePathRelativeAnimation').getInstance_0());
        self;
    }
    method setAllBinaryGameLayerManager_1($allBinaryGameLayerManager is copy) {
        self.org::allbinary::game::layer::AdvancedRTSGameLayer::setAllBinaryGameLayerManager_1($allBinaryGameLayerManager);
        $!jf_initPathAnimation.setAllBinaryGameLayerManager_1($allBinaryGameLayerManager);
    }
    method updateWaypointBehavior_1($geographicMapInterface is copy) {
        my $hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        $hashtable.put_2($!jf_groupCommonFactory.jf_ID, self.getGroupInterface_0());
        $hashtable.put_2(JR.c('org::allbinary::layer::Layer').jsget_ID, self);
        $hashtable.put_2(JR.c('org::allbinary::game::layer::AllBinaryGameLayerManager').jsget_ID, self.jf_allBinaryGameLayerManagerP);
        self.setWaypointBehavior_1(JR.c('org::allbinary::game::layer::unit::UnitWaypointBehavior2').new.jinit_UnitWaypointBehavior2_2(self, $!jf_waypointLayerInterfaceFactoryInterface.getNextInstance_4($hashtable, self.jf_x, self.jf_y, self.jf_z)));
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        my $waypoint = (JR.c('org::allbinary::J2MEUtil').isHTML_0() ?? JR.c('org::allbinary::game::layer::waypoint::MultipassNoCacheWaypoint').new.jinit_MultipassNoCacheWaypoint_2(self, JR.c('org::allbinary::media::audio::AttackSound').getInstance_0()) !! JR.c('org::allbinary::game::layer::waypoint::NoCacheWaypoint').new.jinit_NoCacheWaypoint_2(self, JR.c('org::allbinary::media::audio::AttackSound').getInstance_0()));
        self.getWaypointBehavior_0().setWaypoint_1($waypoint);
        self.org::allbinary::game::layer::AdvancedRTSGameLayer::updateWaypointBehavior_1($geographicMapInterface);
        self.initRangeHack_0();
    }
    method construct_1($rtsPlayerLayerInterface is copy) {
        self.org::allbinary::game::layer::AdvancedRTSGameLayer::construct_1($rtsPlayerLayerInterface);
        JR.c('org::allbinary::game::tracking::TrackingEventHandler').getInstance_0().addListenerInterface_1(self);
        JR.c('org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory').getInstance_1(self.getGroupInterface_0()[0]).addListenerInterface_1(self.getUnitWaypointBehavior_0());
        JR.c('org::allbinary::game::layer::building::event::BuildingEventHandler').getInstance_0().addListenerInterface_1(self);
        self.getUnitWaypointBehavior_0().setCurrentPathGeographicMapCellPosition_1(self.getCurrentGeographicMapCellPosition_0());
        self.updateSensorGeographicMapCellPositionList_0();
        self.getUnitWaypointBehavior_0().setLastPathGeographicMapCellPosition_1(self.getUnitWaypointBehavior_0().getCurrentPathGeographicMapCellPosition_0());
    }
    method updateSensorGeographicMapCellPositionList_0() {
        if (JR.c('org::allbinary::game::input::form::VisibleCellPositionsSingleton').getInstance_0().shouldProcess_0()) {
            my $currentGeographicMapCellPosition = self.getCurrentGeographicMapCellPosition_0();
            $!jf_sensorGeographicMapCellPositionList.clear_0();
            $!jf_sensorGeographicMapCellPositionList.add_1($currentGeographicMapCellPosition);
            my $sensorRange = JR.i32($!jf_weaponRange * $jsf_UnitLayer__SENSOR_RANGE_MULTIPLIER);
            my $geographicMapCompositeInterface = self.jf_allBinaryGameLayerManagerP;
            my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
            my $tiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0();
            my $totalCells = JR.idiv((JR.idiv($sensorRange, $tiledLayer.getCellHeight_0())), 2);
            my $geographicMapCellPositionFactory = $geographicMapInterface.getGeographicMapCellPositionFactory_0();
            my $column = $currentGeographicMapCellPosition.getColumn_0();
            my $row = $currentGeographicMapCellPosition.getRow_0();
            my $lastColumn = JR.i32($column + $totalCells);
            my $lastRow = JR.i32($row + $totalCells);
            if (($lastColumn > $tiledLayer.getColumns_0())) {
                $lastColumn = $tiledLayer.getColumns_0();
            }
            if (($lastRow > $tiledLayer.getRows_0())) {
                $lastRow = $tiledLayer.getRows_0();
            }
            my $firstColumn = JR.i32($column - $totalCells);
            my $firstRow = JR.i32($row - $totalCells);
            if (($firstColumn < 0)) {
                $firstColumn = 0;
            }
            if (($firstRow < 0)) {
                $firstRow = 0;
            }
            {
                my $index = JR.i32($lastColumn - 1);
                loop (; ($index >= $firstColumn); JR.inc('INT', $index, -1)) {
                {
                    my $index2 = JR.i32($lastRow - 1);
                    loop (; ($index2 >= $firstRow); JR.inc('INT', $index2, -1)) {
                    my $geographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2($index, $index2);
                    if ((!$!jf_sensorGeographicMapCellPositionList.contains_1($geographicMapCellPosition))) {
                        $!jf_sensorGeographicMapCellPositionList.add_1($geographicMapCellPosition);
                    }
                }
                }
            }
            }
        }
    }
    method getSensorGeographicMapCellPositionList_0() {
        return $!jf_sensorGeographicMapCellPositionList;
    }
    method select_0() {
        $!jf_pathAnimation = $!jf_initPathAnimation;
        self.org::allbinary::game::layer::AdvancedRTSGameLayer::select_0();
    }
    method deselect_0() {
        $!jf_pathAnimation = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
        self.org::allbinary::game::layer::AdvancedRTSGameLayer::deselect_0();
    }
    method setSelected_1($selected is copy) {
        self.org::allbinary::game::layer::AdvancedRTSGameLayer::setSelected_1($selected);
        if ($selected) {
            if (self.jf_debug) {
                $!jf_rtsLogHelper = JR.c('org::allbinary::game::layer::RTSLayerSelectedLogHelper').getInstance_0();
            }
            self.jf_rtsLayer2LogHelper = JR.c('org::allbinary::game::layer::RTSLayer2SelectedLogHelper').getInstance_0();
        } else {
            if (self.jf_debug) {
                $!jf_rtsLogHelper = JR.c('org::allbinary::game::layer::RTSLayerLogHelper').getInstance_0();
            }
            self.jf_rtsLayer2LogHelper = JR.c('org::allbinary::game::layer::RTSLayer2LogHelper').getInstance_0();
        }
    }
    method setClosestGeographicMapCellHistory_1($pathsList is copy) {
        $!jf_rtsLogHelper.setClosestGeographicMapCellHistory_2(self, $pathsList);
        my $closestIndex = JR.i32(-1);
        my $shortestDistance = JR.c('java::lang::Integer').jsget_MAX_VALUE;
        my $currentDistance = JR.c('java::lang::Integer').jsget_MAX_VALUE;
        {
            my $index = JR.i32($pathsList.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $geographicMapCellPositionBasicArrayList = $pathsList.get_1($index);
            my $geographicMapCellPosition = $geographicMapCellPositionBasicArrayList.get_1(JR.i32($geographicMapCellPositionBasicArrayList.size_0() - 1));
            $currentDistance = $!jf_layerDistanceUtil.getDistanceAt_2(self, $geographicMapCellPosition.getMidPoint_0());
            if (($currentDistance < $shortestDistance)) {
                $shortestDistance = $currentDistance;
                $closestIndex = $index;
            }
        }
        }
        if (($closestIndex >= 0)) {
            my $geographicMapCellPositionBasicArrayList = $pathsList.get_1($closestIndex);
            my $geographicMapCellPosition = $geographicMapCellPositionBasicArrayList.get_1(0);
            self.teleportTo_1($geographicMapCellPosition);
        }
    }
    method init_2($geographicMapCellHistory is copy, $geographicMapCellPositionBasicArrayList is copy) {
        $geographicMapCellHistory.trackAll_1($geographicMapCellPositionBasicArrayList);
    }
    method onMovement_1($trackingEvent is copy) {
        {
            my $layerInterface = $trackingEvent.getLayerInterface_0();
            if ((!JR.same($layerInterface.getGroupInterface_0()[0], self.getGroupInterface_0()[0]))) {
                self.getUnitWaypointBehavior_0().getPossibleTargetList_0().add_1($layerInterface);
                $layerInterface.onMovementFound_1(self.getTrackingEvent_0());
            }
            CATCH { default {
                my $jcaughtN107116 = JR.caught($_);
                if (JR.instanceOf($jcaughtN107116, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN107116;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'onMovement', $e);
                } else {
                    JR.throw($jcaughtN107116);
                }
            } }
        }
    }
    method onMovementFound_1($trackingEvent is copy) {
        my $layerInterface = $trackingEvent.getLayerInterface_0();
        if ((!JR.same($layerInterface.getGroupInterface_0()[0], self.getGroupInterface_0()[0]))) {
            self.getUnitWaypointBehavior_0().getPossibleTargetList_0().add_1($layerInterface);
        }
    }
    method initRangeHack_0() {
        my $basicWeaponPart = self.getPartInterfaceArray_0()[0];
        my $weaponProperties = $basicWeaponPart.getWeaponProperties_0();
        $!jf_weaponRange = $weaponProperties.getRange_0();
        self.jf_initRangeAnimation = JR.c('org::allbinary::animation::vector::AdjustedCircleAnimation').createW_4($!jf_weaponRange, $!jf_weaponRange, self.getWidth_0(), $!jf_basicColorFactory.jf_GREEN);
        my $sensorRange = JR.i32($!jf_weaponRange * $jsf_UnitLayer__SENSOR_RANGE_MULTIPLIER);
        self.jf_initSensorRangeAnimation = JR.c('org::allbinary::animation::vector::AdjustedCircleAnimation').createW_4($sensorRange, $sensorRange, self.getWidth_0(), $!jf_basicColorFactory.jf_RED);
        self.getUnitWaypointBehavior_0().initRange_1($!jf_weaponRange);
        self.jf_fireTimeHelper.jf_delay = (JR.i32($weaponProperties.getReloadTime_0()));
    }
    method processBuiltTick_1($allBinaryLayerManager is copy) {
        if ((!self.getHealthInterface_0().isAlive_0())) {
            if (self.isReadyForExplosion_0()) {
                my $currentFrame = self.jf_destroyAnimationInterface.getFrame_0();
                my $size = JR.arith('MINUS', self.jf_destroyAnimationInterface.getSize_0(), 1);
                if (($currentFrame == $size)) {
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
                self.setReadyForExplosion_1(True);
            }
        } else {
            self.org::allbinary::game::layer::AdvancedRTSGameLayer::processBuiltTick_1($allBinaryLayerManager);
        }
        $!jf_captionAnimationHelper.tick_0();
        self.getUnitWaypointBehavior_0().processTick_1($allBinaryLayerManager);
    }
    method teleportTo_1($geographicMapCellPosition is copy) {
        my $point = $geographicMapCellPosition.getMidPoint_0();
        self.setPosition_3(JR.i32($point.getX_0() - self.getHalfWidth_0()), JR.i32($point.getY_0() - self.getHalfHeight_0()), self.jf_z);
    }
    method getCurrentGeographicMapCellPosition_0() {
        my $geographicMapCompositeInterface = self.jf_allBinaryGameLayerManagerP;
        my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        my $geographicMapCellPosition = $geographicMapInterface.getCellPositionAtXY_2(JR.arith('PLUS', self.jf_x, self.getHalfWidth_0()), JR.arith('PLUS', self.jf_y, self.getHalfHeight_0()));
        my $raceTrackGeographicMap = $geographicMapInterface;
        if ((!$raceTrackGeographicMap.isValid_1($geographicMapCellPosition))) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Position is not really on the map: ') ~ JR.str($geographicMapCellPosition))));
        }
        return $geographicMapCellPosition;
    }
    method fire_2($layerManager is copy, $gameKeyEvent is copy) {
        if (self.jf_fireTimeHelper.isTimeTNT_0()) {
            self.fireAll_1($layerManager);
        } else {
            self.reload_0();
        }
    }
    method left_0() {
        $!jf_initResourceAnimation.previousRotation_0();
        $!jf_decalAnimation.previousRotation_0();
        $!jf_rotationAnimationInterfaceP.previousRotation_0();
    }
    method right_0() {
        $!jf_initResourceAnimation.nextRotation_0();
        $!jf_decalAnimation.nextRotation_0();
        $!jf_rotationAnimationInterfaceP.nextRotation_0();
    }
    method down_0() {
        my $velocityProperties = self.getVehicleProperties_0().getVelocityProperties_0();
        if ((!$velocityProperties.isOverXYMaxForwardVelocity_0())) {
            self.accelerate_1($!jf_decelerationBasicDecimal);
        }
    }
    method up_0() {
        my $velocityProperties = self.getVehicleProperties_0().getVelocityProperties_0();
        if ((!$velocityProperties.isOverXYMaxForwardVelocity_0())) {
            self.accelerate_1($!jf_accelerationBasicDecimal);
        }
    }
    method initInputProcessors_0() {
        self.jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT] = JR.c('org::allbinary::game::layer::special::SpecialRightGameInputProcessor').new.jinit_SpecialRightGameInputProcessor_1(self);
        self.jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT] = JR.c('org::allbinary::game::layer::special::SpecialLeftGameInputProcessor').new.jinit_SpecialLeftGameInputProcessor_1(self);
        self.jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM0] = JR.c('org::allbinary::game::layer::special::SpecialFireGameInputProcessor').new.jinit_SpecialFireGameInputProcessor_1(self);
        self.jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_POUND] = self.jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM0];
        self.jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_DOWN] = JR.c('org::allbinary::game::layer::special::SpecialDownGameInputProcessor').new.jinit_SpecialDownGameInputProcessor_1(self);
        self.jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_UP] = JR.c('org::allbinary::game::layer::special::SpecialUpGameInputProcessor').new.jinit_SpecialUpGameInputProcessor_1(self);
        self.org::allbinary::game::layer::AdvancedRTSGameLayer::initInputProcessors_0();
    }
    method processInput_1($layerManager is copy) {
        my $list = self.getGameKeyEventList_0();
        my $size = $list.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $anyType = $list.get_1($index);
            my $key = JR.c('org::allbinary::game::input::event::GameKeyEventUtil').getKey_1($anyType);
            self.jf_inputProcessorArray[$key].processEvent_2($layerManager, JR.c('org::allbinary::game::input::event::GameKeyEvent').jsget_NONE);
        }
        }
        $list.clear_0();
        self.groundFriction_0();
        self.move_0();
    }
    method accelerate_1($accelerate is copy) {
        self.getVehicleProperties_0().getVelocityProperties_0().addVelocityi_3($accelerate.getUnscaled_0(), $!jf_rotationAnimationInterfaceP.getAngleInfoP_0().getAngle_0(), 90);
    }
    method fireAll_1($layerManager is copy) {
        my $angleInfo = $!jf_rotationAnimationInterfaceP.getAngleInfoP_0();
        my $angle = JR.d2i((JR.arith('PLUS', $angleInfo.getAngle_0(), self.jf_slightAngle)));
        self.jf_hashtable.put_2(JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(1), JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(JR.d2i(JR.c('org::allbinary::math::AngleFactory').getInstance_0().getAt_1($angle).getValue_0())));
        my $salvoInterface = self.getPartInterfaceArray_0()[0];
        $salvoInterface.process_3($layerManager, JR.i16($angle), JR.i16(90));
    }
    method downgrade_0() {
        if ((self.getLevel_0() > 1)) {
            self.org::allbinary::game::layer::AdvancedRTSGameLayer::downgrade_0();
        }
    }
    method upgrade_0() {
        self.org::allbinary::game::layer::AdvancedRTSGameLayer::upgrade_0();
        self.initRangeHack_0();
    }
    method groundFriction_0() {
        my $vehicleFrictionProperties = self.getVehicleProperties_0().getVehicleFrictionProperties_0();
        self.getVehicleProperties_0().getVehicleFrictionProperties_0().friction_2(self.getVehicleProperties_0().getVelocityProperties_0(), $vehicleFrictionProperties.getTireFrictionNominator_0());
    }
    method trackTo_1($reason is copy) {
        my $waypointBehaviorBase = self.jf_waypointBehaviorBase;
        my $nextUnvisitedPathGeographicMapCellPosition = $waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0();
        my $point = $nextUnvisitedPathGeographicMapCellPosition.getMidPoint_0();
        my $dx = JR.i32((JR.i32(self.getXP_0() + self.getHalfWidth_0())) - $point.getX_0());
        my $dy = JR.i32((JR.i32(self.getYP_0() + self.getHalfHeight_0())) - $point.getY_0());
        $!jf_rtsLogHelper.trackTo_5(self, $nextUnvisitedPathGeographicMapCellPosition, $dx, $dy, $reason);
        self.trackToDXY_2($dx, $dy);
    }
    method trackToDXY_2($dx is copy, $dy is copy) {
        my $angleOfTarget = 0;
        self.trackToDXYTargetAngle_3($dx, $dy, $angleOfTarget);
    }
    method turnTo_3($dx is copy, $dy is copy, $targetAngle is copy) {
        my $waypointBehaviorBase = self.jf_waypointBehaviorBase;
        my $nextUnvisitedPathGeographicMapCellPosition = $waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0();
        my $evading = False;
        if ((JR.same(self.getUnitWaypointBehavior_0().getSensorAction_0(), JR.c('org::allbinary::game::layer::SensorActionFactory').getInstance_0().jf_EVADE))) {
            $!jf_rtsLogHelper.evade_1(self);
            $evading = True;
            $targetAngle = JR.i32($targetAngle + 180);
        }
        my $angleInfo = $!jf_rotationAnimationInterfaceP.getAngleInfoP_0();
        my $angle = JR.c('org::allbinary::math::FrameUtil').getInstance_0().adjustAngleToFrameAngle_1(JR.i32($angleInfo.getAngle_0() - 270));
        $!jf_rtsLogHelper.turnTo_8(self, $dx, $dy, $angleInfo, $angle, $!jf_movementAngle, $evading, $targetAngle);
        my $gameKeyEventFactory = JR.c('org::allbinary::game::input::event::GameKeyEventFactory').getInstance_0();
        if ((($dx == 0) && ($dy == 0))) {
            $!jf_rtsLogHelper.doneMoving_1(self);
            return True;
        } elsif (((JR.d2i($!jf_movementAngle.getValue_0())) == $angle)) {
            if ((($dx > 0) && (JR.same($!jf_movementAngle, $!jf_angleFactory.jf_LEFT)))) {
                $!jf_rtsLogHelper.movingLeft_1(self);
                return False;
            }
            if ((($dx < 0) && (JR.same($!jf_movementAngle, $!jf_angleFactory.jf_RIGHT)))) {
                $!jf_rtsLogHelper.movingRight_1(self);
                return False;
            }
            if ((($dy > 0) && (JR.same($!jf_movementAngle, $!jf_angleFactory.jf_UP)))) {
                $!jf_rtsLogHelper.movingUp_1(self);
                return False;
            }
            if ((($dy < 0) && (JR.same($!jf_movementAngle, $!jf_angleFactory.jf_DOWN)))) {
                $!jf_rtsLogHelper.movingDown_1(self);
                return False;
            }
            $!jf_rtsLogHelper.currentMoveEnded_1(self);
            if (((JR.same($!jf_movementAngle, $!jf_angleFactory.jf_LEFT)) || (JR.same($!jf_movementAngle, $!jf_angleFactory.jf_RIGHT)))) {
                self.handleDeltalY_2($dx, $dy);
            } elsif (((JR.same($!jf_movementAngle, $!jf_angleFactory.jf_UP)) || (JR.same($!jf_movementAngle, $!jf_angleFactory.jf_DOWN)))) {
                self.handleDeltalX_2($dx, $dy);
            }
            return True;
        } else {
            if ((!JR.same($nextUnvisitedPathGeographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
                if ((!JR.same($!jf_steeringInsideGeographicMapCellPosition, $nextUnvisitedPathGeographicMapCellPosition))) {
                    if (((JR.c('java::lang::Math').abs_1($dx) > JR.c('java::lang::Math').abs_1($dy)) && ($dy != 0))) {
                        self.handleDeltalY_2($dx, $dy);
                    } elsif (($dx != 0)) {
                        self.handleDeltalX_2($dx, $dy);
                    } else {
                        self.handleDeltalY_2($dx, $dy);
                    }
                }
                my $deltaAngle2 = JR.arith('MINUS', $!jf_movementAngle.getValue_0(), $angle);
                if (($deltaAngle2 > 0)) {
                    $!jf_rtsLogHelper.rotateRight_1(self);
                    self.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2(self, JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT));
                } else {
                    $!jf_rtsLogHelper.rotateLeft_1(self);
                    self.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2(self, JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT));
                }
                return True;
            } else {
                $!jf_rtsLogHelper.noRotation_1(self);
            }
            return False;
        }
    }
    method handleDeltalX_2($dx is copy, $dy is copy) {
        my $waypointBehaviorBase = self.jf_waypointBehaviorBase;
        my $nextUnvisitedPathGeographicMapCellPosition = $waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0();
        if (($dx > 0)) {
            $!jf_movementAngle = $!jf_angleFactory.jf_LEFT;
            $!jf_steeringInsideGeographicMapCellPosition = $nextUnvisitedPathGeographicMapCellPosition;
        } else {
            $!jf_movementAngle = $!jf_angleFactory.jf_RIGHT;
            $!jf_steeringInsideGeographicMapCellPosition = $nextUnvisitedPathGeographicMapCellPosition;
        }
        $!jf_rtsLogHelper.handle_2(self, $!jf_movementAngle);
    }
    method handleDeltalY_2($dx is copy, $dy is copy) {
        my $waypointBehaviorBase = self.jf_waypointBehaviorBase;
        my $nextUnvisitedPathGeographicMapCellPosition = $waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0();
        if (($dy > 0)) {
            $!jf_movementAngle = $!jf_angleFactory.jf_UP;
            $!jf_steeringInsideGeographicMapCellPosition = $nextUnvisitedPathGeographicMapCellPosition;
        } else {
            $!jf_movementAngle = $!jf_angleFactory.jf_DOWN;
            $!jf_steeringInsideGeographicMapCellPosition = $nextUnvisitedPathGeographicMapCellPosition;
        }
        $!jf_rtsLogHelper.handle_2(self, $!jf_movementAngle);
    }
    method trackToDXYTargetAngle_3($dx is copy, $dy is copy, $targetAngle is copy) {
        my $list = self.getUnitWaypointBehavior_0().getSteeringVisitorList_0();
        if (($list.size_0() > 0)) {
            {
                my $index = JR.i32($list.size_0() - 1);
                loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
                my $steeringVisitor = $list.get_1($index);
                my $anyType = $steeringVisitor.visit_1(self);
                if ((!($anyType).defined)) {
                    $list.removeAt_1($index);
                }
            }
            }
            self.fireOrMove_0();
        } elsif ((!self.turnTo_3($dx, $dy, $targetAngle))) {
            self.fireOrMove_0();
        }
    }
    method fireOrMove_0() {
        my $gameKeyEventFactory = JR.c('org::allbinary::game::input::event::GameKeyEventFactory').getInstance_0();
        if (self.getUnitWaypointBehavior_0().needToMove_0()) {
            self.jf_rtsLayer2LogHelper.steeringUp_1(self);
            if ((self.jf_showMoreCaptionStates && (!$!jf_captionAnimationHelper.isShowing_0()))) {
                $!jf_captionAnimationHelper.update_2($jsf_UnitLayer__MOVE, $!jf_basicColorFactory.jf_GREEN);
            }
            self.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2(self, JR.c('javax::microedition::lcdui::Canvas').jsget_UP));
        } else {
            $!jf_captionAnimationHelper.update_2(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_FIRE, $!jf_basicColorFactory.jf_RED);
            self.jf_rtsLayer2LogHelper.steeringFireOrStop_1(self);
            self.allStop_0();
            self.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2(self, JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM0));
            JR.c('org::allbinary::game::tracking::TrackingEventHandler').getInstance_0().fireEvent_1(self.getTrackingEvent_0());
        }
    }
    method move_0() {
        {
            my $velocityProperties = self.getVehicleProperties_0().getVelocityProperties_0();
            my $velocityXScaled = $velocityProperties.getVelocityXBasicDecimalP_0().getScaled_0();
            my $velocityYScaled = $velocityProperties.getVelocityYBasicDecimalP_0().getScaled_0();
            self.getUnitWaypointBehavior_0().move_0();
            if ((($velocityXScaled != 0) || ($velocityYScaled != 0))) {
                self.getUnitWaypointBehavior_0().setMoving_1(True);
                my $geographicMapCompositeInterface = self.jf_allBinaryGameLayerManagerP;
                my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
                $!jf_layerPartialCellPositionsUtil.getAllDXY_5($geographicMapInterface, self, JR.i32($velocityXScaled), JR.i32($velocityYScaled), JR.c('org::allbinary::game::layer::unit::UnitLayer').getPartialpositionlist_0());
                my $cellPosition = JR.c('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory').getInstance_0().getCellPositionWithDrop_1(JR.c('org::allbinary::game::layer::unit::UnitLayer').getPartialpositionlist_0());
                if ((JR.same($cellPosition, $!jf_cellPositionFactory.jf_NONE))) {
                    my $tiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0();
                    my $tiledLayerUtil = JR.c('org::allbinary::game::layer::TiledLayerUtil').getInstance_0();
                    my $x = JR.arith('PLUS', self.jf_x, JR.i32($velocityXScaled));
                    my $y = JR.arith('PLUS', self.jf_y, JR.i32($velocityYScaled));
                    $x = $tiledLayerUtil.keepOnMapX_3($tiledLayer, $x, self.getWidth_0());
                    $y = $tiledLayerUtil.keepOnMapY_3($tiledLayer, $y, self.getHeight_0());
                    self.setPosition_3($x, $y, self.jf_z);
                } else {
                    my $allbinaryLayer = JR.c('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory').getInstance_0().getLayerInterface_1($cellPosition);
                    self.getUnitWaypointBehavior_0().setMovingFromStopped_1(False);
                    self.getUnitWaypointBehavior_0().addBuildingChase_2($allbinaryLayer, $cellPosition);
                }
            }
            if (self.getUnitWaypointBehavior_0().isMoving_0()) {
                JR.c('org::allbinary::game::tracking::TrackingEventHandler').getInstance_0().fireEvent_1(self.getTrackingEvent_0());
            } else {
                self.getUnitWaypointBehavior_0().setMovingFromStopped_1(False);
            }
            if ((self.getUnitWaypointBehavior_0().isMovingFromStopped_0() && self.isVisible_0())) {
                JR.c('org::allbinary::media::audio::SecondaryPlayerQueueFactory').getInstance_0().add_1($!jf_moveSoundInterface);
            }
            CATCH { default {
                my $jcaughtN116753 = JR.caught($_);
                if (JR.instanceOf($jcaughtN116753, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN116753;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'move', $e);
                } else {
                    JR.throw($jcaughtN116753);
                }
            } }
        }
    }
    method allStop_0() {
        my $velocityProperties = self.getVehicleProperties_0().getVelocityProperties_0();
        $velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0);
        $velocityProperties.getVelocityYBasicDecimalP_0().setint_1(0);
    }
    method paint_1($graphics is copy) {
        if (self.isVisible_0()) {
            self.org::allbinary::game::layer::AdvancedRTSGameLayer::paint_1($graphics);
            my $viewPosition = self.getViewPosition_0();
            my $viewX = $viewPosition.getX_0();
            my $viewY = $viewPosition.getY_0();
            $!jf_decalAnimation.paintXY_3($graphics, $viewX, $viewY);
            self.jf_rangeAnimation.paintXY_3($graphics, $viewX, $viewY);
            self.jf_sensorRangeAnimation.paintXY_3($graphics, $viewX, $viewY);
            $!jf_damageFloatersPaintableInterface.paint_1($graphics);
            $!jf_healthBar.paint_1($graphics);
            $!jf_captionAnimationHelper.paintXY_3($graphics, $viewX, $viewY);
            $!jf_pathAnimation.paintXY_3($graphics, $viewX, $viewY);
            $!jf_resourceAnimation.paintXY_3($graphics, $viewX, $viewY);
        }
    }
    method onBuildingEvent_1($event is copy) {
        my $buildingLayer = $event.getRtsLayer_0();
        self.getUnitWaypointBehavior_0().moveAwayFromBuilding_1($buildingLayer);
    }
    method getVehicleProperties_0() {
        return $!jf_vehicleProperties;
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
    method setDestroyed_1($destroyed is copy) {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, 'setDestroyed');
        self.org::allbinary::game::layer::AdvancedRTSGameLayer::setDestroyed_1($destroyed);
        if (self.isDestroyed_0()) {
            JR.c('org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory').getInstance_1(self.getGroupInterface_0()[0]).removeListener_1(self.getUnitWaypointBehavior_0());
            JR.c('org::allbinary::game::tracking::TrackingEventHandler').getInstance_0().removeListener_1(self);
            JR.c('org::allbinary::game::layer::building::event::BuildingEventHandler').getInstance_0().removeListener_1(self);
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
    method getLoad_0() {
        return $!jf_resourceLoad;
    }
    method clearResourceAnimation_0() {
        $!jf_resourceAnimation = JR.c('org::allbinary::animation::NullIndexedAnimationFactory').getFactoryInstance_0().getInstance_1(0);
    }
    method setLoad_1($resource is copy) {
        if (($resource > 0)) {
            $!jf_resourceAnimation = $!jf_initResourceAnimation;
        } else {
            self.clearResourceAnimation_0();
        }
        $!jf_resourceLoad = $resource;
    }
    method addLoad_1($resource is copy) {
        $!jf_resourceLoad = JR.i32($!jf_resourceLoad + $resource);
    }
    method handleCost_1($ownerLayer is copy) {
        if ((self.getLoad_0() > 0)) {
            $!jf_CAPITAL_EVENT.setValue_1(self.getLoad_0());
            JR.c('org::allbinary::game::layer::capital::event::CapitalEventHandlerFactory').getInstance_1($ownerLayer.getGroupInterface_0()[0]).fireEvent_1($!jf_CAPITAL_EVENT);
            self.setLoad_1(0);
        }
    }
    method createHudPaintable_0() {
        my $rtsLayerHudPaintable = JR.c('org::allbinary::game::layer::RTSLayerHudPaintable').getInstance_0();
        $rtsLayerHudPaintable.setBasicColorP_1(self.jf_allBinaryGameLayerManagerP.getForegroundBasicColor_0());
        $rtsLayerHudPaintable.setRtsLayer_1(self);
        return $rtsLayerHudPaintable;
    }
    method getHudPaintable_0() {
        my $rtsLayerHudPaintable = JR.c('org::allbinary::game::layer::RTSLayerHudPaintable').getInstance_0();
        return $rtsLayerHudPaintable;
    }
    method getType_0() {
        return 1;
    }
    method getStaticType_0() {
        $jci_UnitLayer or org::allbinary::game::layer::unit::UnitLayer.jclinit;
        return 1;
    }
    method getUnitWaypointBehavior_0() {
        return self.getWaypointBehavior_0();
    }
    method getTrackingEvent_0() {
        return $!jf_trackingEvent;
    }
    method getCaptionAnimationHelper_0() {
        return $!jf_captionAnimationHelper;
    }
    method isSelfUpgradeable_0() {
        return False;
    }
    method getMaxResourceLoad_0() {
        return $!jf_maxResourceLoad;
    }
    method getPartialpositionlist_0() {
        $jci_UnitLayer or org::allbinary::game::layer::unit::UnitLayer.jclinit;
        return $jsf_UnitLayer__partialPositionList;
    }
}


JR.register('org::allbinary::game::layer::unit::UnitLayer', org::allbinary::game::layer::unit::UnitLayer);

