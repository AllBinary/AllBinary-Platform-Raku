# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::unit::UnitWaypointBehavior;
need org::allbinary::game::layer::SteeringVisitor;
my $jci_UnitWaypointBehavior2;
my $jsf_UnitWaypointBehavior2__runningWaypointPathList = Any;
my $jsf_UnitWaypointBehavior2__TARGET_DISTANCE = 'Target Distance';
my $jsf_UnitWaypointBehavior2__TARGET_LAYER = 'Target Layer';
my $jci_UnitWaypointBehavior2_BuildingSteeringVisitor;

class org::allbinary::game::layer::unit::UnitWaypointBehavior2 is org::allbinary::game::layer::unit::UnitWaypointBehavior {
    has $.jf_logUtil is rw = Any;
    has $.jf_unitWaypointStrings is rw = Any;
    has $.jf_basicColorFactory is rw = Any;
    has $.jf_layerDistanceUtil is rw = Any;
    has $.jf_pathFindingThreadPool is rw = Any;
    has $.jf_progressTimeDelayHelper is rw = Any;
    has $.jf_wanderPathsList is rw = Any;
    has $.jf_waypointPathRunnable is rw = Any;
    has $.jf_sensorRange is rw = 0;
    has $.jf_closeRange is rw = 0;
    has $.jf_nextUnvisitedPathGeographicMapCellPosition is rw = Any;
    has $.jf_afterNextUnvisitedPathGeographicMapCellPosition is rw = Any;
    has $.jf_waitingOnTargetPath is rw = False;
    has $.jf_waitingOnWaypointPath is rw = False;
    has $.jf_targetWithoutCachedPathLayerInterface is rw = Any;
    has $.jf_buildingSteeringVisitor is rw = Any;

    submethod TWEAK() { $jci_UnitWaypointBehavior2 or org::allbinary::game::layer::unit::UnitWaypointBehavior2.jclinit; }

    method jclinit() {
        return if $jci_UnitWaypointBehavior2;
        $jci_UnitWaypointBehavior2 = True;
        org::allbinary::game::layer::unit::UnitWaypointBehavior.jclinit;
        $jsf_UnitWaypointBehavior2__runningWaypointPathList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
    }
    method jsget_runningWaypointPathList() is rw { $jci_UnitWaypointBehavior2 or org::allbinary::game::layer::unit::UnitWaypointBehavior2.jclinit; $jsf_UnitWaypointBehavior2__runningWaypointPathList }
    method jsget_TARGET_DISTANCE() is rw { $jci_UnitWaypointBehavior2 or org::allbinary::game::layer::unit::UnitWaypointBehavior2.jclinit; $jsf_UnitWaypointBehavior2__TARGET_DISTANCE }
    method jsget_TARGET_LAYER() is rw { $jci_UnitWaypointBehavior2 or org::allbinary::game::layer::unit::UnitWaypointBehavior2.jclinit; $jsf_UnitWaypointBehavior2__TARGET_LAYER }

    method initFields_UnitWaypointBehavior2() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_unitWaypointStrings = JR.c('org::allbinary::game::layer::unit::UnitWaypointStrings').getInstance_0();
        $!jf_basicColorFactory = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0();
        $!jf_layerDistanceUtil = JR.c('org::allbinary::math::LayerDistanceUtil').getInstance_0();
        $!jf_pathFindingThreadPool = JR.c('org::allbinary::thread::PathFindingThreadPool').getInstance_0();
        $!jf_sensorRange = 0;
        $!jf_closeRange = 0;
        $!jf_nextUnvisitedPathGeographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $!jf_afterNextUnvisitedPathGeographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $!jf_targetWithoutCachedPathLayerInterface = JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0();
        $!jf_buildingSteeringVisitor = JR.c('org::allbinary::game::layer::unit::UnitWaypointBehavior2_BuildingSteeringVisitor').new.jinit_UnitWaypointBehavior2_BuildingSteeringVisitor_0();
        self;
    }
    method jinit_UnitWaypointBehavior2_2($ownerAdvancedRTSGameLayer is copy, $fakeWaypoint is copy) {
        self.jinit_UnitWaypointBehavior_2($ownerAdvancedRTSGameLayer, $fakeWaypoint);
        self.initFields_UnitWaypointBehavior2();
        $!jf_progressTimeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(5000);
        $!jf_wanderPathsList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        $!jf_waypointPathRunnable = (JR.c('org::allbinary::J2MEUtil').isHTML_0() ?? JR.c('org::allbinary::game::layer::MultipassWaypointPathRunnable').new.jinit_MultipassWaypointPathRunnable_0() !! JR.c('org::allbinary::game::layer::WaypointPathRunnable').new.jinit_WaypointPathRunnable_0());
        self;
    }
    method initRange_1($weaponRange is copy) {
        self.org::allbinary::game::layer::unit::UnitWaypointBehavior::initRange_1($weaponRange);
        $!jf_closeRange = $weaponRange;
        $!jf_sensorRange = JR.i32($weaponRange * 4);
        self.jf_associatedAdvancedRTSGameLayer.jf_waypoint2LogHelperP.initRange_3(self.jf_associatedAdvancedRTSGameLayer, $!jf_closeRange, $!jf_sensorRange);
    }
    method getNextUnvisitedPathGeographicMapCellPosition_0() {
        return $!jf_nextUnvisitedPathGeographicMapCellPosition;
    }
    method isRunning_0() {
        if ($!jf_waypointPathRunnable.isRunning_0()) {
            return True;
        } else {
            return False;
        }
    }
    method processTick_1($allBinaryLayerManager is copy) {
        if ($!jf_waypointPathRunnable.isRunning_0()) {
            if ((!JR.same(self.jf_waypointPathsListP, $jsf_UnitWaypointBehavior2__runningWaypointPathList))) {
                $!jf_waypointPathRunnable.setRunning_1(False);
                if ($!jf_waitingOnTargetPath) {
                    self.setTargetPath_0();
                } elsif ($!jf_waitingOnWaypointPath) {
                    self.setWaypointPath_1($!jf_waypointPathRunnable.getTargetLayer_0());
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Should not happen'));
                }
            } else {
                return;
            }
        }
        self.processTargetList_0();
        if ((!$!jf_waypointPathRunnable.isRunning_0())) {
            self.processWaypoint_0();
        } else {
            return;
        }
        if ((!$!jf_waypointPathRunnable.isRunning_0())) {
            self.processTargeting_0();
        } else {
            return;
        }
        if ((!$!jf_waypointPathRunnable.isRunning_0())) {
            self.teleportIfNoProgress_0();
        } else {
            return;
        }
    }
    method onEnemyMovement_1($layerInterface is copy) {
        my $anotherTargetDistance = $!jf_layerDistanceUtil.getDistance_2(self.jf_associatedAdvancedRTSGameLayer, $layerInterface);
        if ((JR.same($layerInterface, self.jf_currentTargetLayerInterfaceP))) {
            self.setCurrentTargetDistance_1($anotherTargetDistance);
        } else {
            self.processPossibleTarget_2($layerInterface, $anotherTargetDistance);
        }
    }
    method processPossibleTarget_2($layerInterface is copy, $anotherTargetDistance is copy) {
        my $isShorterThanCurrentTargetDistance = (self.getCurrentTargetDistance_0() > $anotherTargetDistance);
        my $isCurrentTargetDestroyed = ((!JR.same(self.jf_currentTargetLayerInterfaceP, JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0())) && self.jf_currentTargetLayerInterfaceP.isDestroyed_0());
        self.jf_associatedAdvancedRTSGameLayer.jf_waypoint2LogHelperP.processPossibleTarget_6(self.jf_associatedAdvancedRTSGameLayer, self, $layerInterface, $anotherTargetDistance, $isShorterThanCurrentTargetDistance, $isCurrentTargetDestroyed);
        if (((self.isWaypointListEmptyOrOnlyTargets_0() && self.isInSensorRange_2($layerInterface, $anotherTargetDistance)) && (($isShorterThanCurrentTargetDistance || $isCurrentTargetDestroyed)))) {
            self.jf_associatedAdvancedRTSGameLayer.jf_waypoint2LogHelperP.processSetTarget_4(self.jf_associatedAdvancedRTSGameLayer, self, $layerInterface, $anotherTargetDistance);
            self.setTarget_2($layerInterface, $anotherTargetDistance);
        } elsif ((self.isCloseRange_2($layerInterface, $anotherTargetDistance) && (($isShorterThanCurrentTargetDistance || $isCurrentTargetDestroyed)))) {
            self.jf_associatedAdvancedRTSGameLayer.jf_waypoint2LogHelperP.processPossibleTargetCloser_4(self.jf_associatedAdvancedRTSGameLayer, self, $layerInterface, $anotherTargetDistance);
            self.setTarget_2($layerInterface, $anotherTargetDistance);
        }
    }
    method teleportIfNoProgress_0() {
        if ((self.isTrackingWaypoint_0() || self.jf_associatedAdvancedRTSGameLayer.getParentLayer_0().isDestroyed_0())) {
            if (($!jf_progressTimeDelayHelper.isTimeTNT_0() && (!JR.same($!jf_nextUnvisitedPathGeographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))) {
                self.jf_associatedAdvancedRTSGameLayer.teleportTo_1($!jf_nextUnvisitedPathGeographicMapCellPosition);
            }
            if (self.getCompleteTimeDelayHelper_0().isTimeTNT_0()) {
                my $geographicMapCellPosition = self.jf_currentGeographicMapCellHistoryP.getTracked_0().get_1(JR.i32(self.jf_currentGeographicMapCellHistoryP.getSize_0() - 1));
                self.jf_associatedAdvancedRTSGameLayer.teleportTo_1($geographicMapCellPosition);
            }
        }
    }
    method setTarget_2($layerInterface is copy, $anotherTargetDistance is copy) {
        self.jf_associatedAdvancedRTSGameLayer.jf_waypoint2LogHelperP.setTarget_4(self.jf_associatedAdvancedRTSGameLayer, self, $layerInterface, $anotherTargetDistance);
        self.jf_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($!jf_unitWaypointStrings.jf_TARGET, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_GREEN);
        self.jf_associatedAdvancedRTSGameLayer.setLoad_1(0);
        self.setCurrentTargetDistance_1($anotherTargetDistance);
        self.setCurrentTargetLayerInterface_1($layerInterface);
        self.setTrackingWaypoint_1(False);
        self.jf_targetList.clear_0();
        if (((!self.isCloseRange_2($layerInterface, $anotherTargetDistance)) && self.canInsertWaypoint_2(0, self.jf_currentTargetLayerInterfaceP))) {
            my $geographicMapCellPosition = self.jf_associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0();
            my $pathFindingLayerInterface = (self.jf_currentTargetLayerInterfaceP);
            my $waypoint = $pathFindingLayerInterface.getWaypointBehavior_0().getWaypoint_0();
            my $list = $waypoint.getPathsListFromCacheOnly_1($geographicMapCellPosition);
            self.setWaypointPathsList_1($list);
            if ((!(self.jf_waypointPathsListP).defined)) {
                $!jf_targetWithoutCachedPathLayerInterface = self.jf_currentTargetLayerInterfaceP;
            } elsif ((self.jf_waypointPathsListP.size_0() != 0)) {
                self.setTargetPath_0();
            }
        }
    }
    method setTargetPath_0() {
        if ((!JR.same(self.jf_currentTargetLayerInterfaceP, JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0()))) {
            if (self.jf_currentTargetLayerInterfaceP.isDestroyed_0()) {
                self.jf_associatedAdvancedRTSGameLayer.jf_waypoint2LogHelperP.setTargetPath_1(self.jf_associatedAdvancedRTSGameLayer);
                self.jf_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($!jf_unitWaypointStrings.jf_KILL, $!jf_basicColorFactory.jf_ORANGE);
                self.clearTarget_0();
                return;
            }
            if ((JR.same(self.jf_currentTargetLayerInterfaceP, $!jf_waypointPathRunnable.getTargetLayer_0()))) {
                self.jf_associatedAdvancedRTSGameLayer.jf_waypoint2LogHelperP.setTargetPathIgnoreNewPath_2(self.jf_associatedAdvancedRTSGameLayer, self);
                self.insertWaypoint_2(0, self.jf_currentTargetLayerInterfaceP);
                self.setRandomGeographicMapCellHistory_1(self.jf_waypointPathsListP);
            }
        }
    }
    method setGeographicMapCellHistoryPath_1($geographicMapCellPositionBasicArrayList is copy) {
        self.setCurrentPathGeographicMapCellPosition_1(JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        $!jf_nextUnvisitedPathGeographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        self.org::allbinary::game::layer::unit::UnitWaypointBehavior::setGeographicMapCellHistoryPath_1($geographicMapCellPositionBasicArrayList);
    }
    method processWaypoint_0() {
        my $size = self.jf_targetList.size_0();
        if (($size > 0)) {
            my $targetLayer = self.jf_targetList.get_1(0);
            self.jf_associatedAdvancedRTSGameLayer.jf_waypoint2LogHelperP.processWaypoint_4(self.jf_associatedAdvancedRTSGameLayer, self, $targetLayer, $size);
            if ($targetLayer.isDestroyed_0()) {
                self.jf_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($!jf_unitWaypointStrings.jf_WAYPOINT_DESTROYED_SHORT, $!jf_basicColorFactory.jf_YELLOW);
                self.removeWaypoint_2($targetLayer, $!jf_unitWaypointStrings.jf_WAYPOINT_DESTROYED);
            } else {
                my $geographicMapCellPosition = self.jf_associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0();
                if (self.isTrackingWaypoint_0()) {
                    self.jf_associatedAdvancedRTSGameLayer.jf_waypoint2LogHelperP.processWaypointTracked_2(self.jf_associatedAdvancedRTSGameLayer, self);
                    if (self.visitIfAtMidPoint_1($geographicMapCellPosition)) {
                        self.jf_associatedAdvancedRTSGameLayer.jf_waypoint2LogHelperP.processWaypointTrackedVisit_2(self.jf_associatedAdvancedRTSGameLayer, $geographicMapCellPosition);
                    }
                    if ((self.jf_currentGeographicMapCellHistoryP.isAllVisited2_0() && (!JR.same(self.jf_currentTargetLayerInterfaceP, JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0())))) {
                        my $oldWaypointLayer = self.jf_currentTargetLayerInterfaceP;
                        $oldWaypointLayer.getWaypointBehavior_0().getWaypoint_0().visit_1(self.jf_associatedAdvancedRTSGameLayer);
                        self.jf_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($!jf_unitWaypointStrings.jf_ALL_VISITED_SHORT, $!jf_basicColorFactory.jf_GREEN);
                        self.removeWaypoint_2(self.jf_currentTargetLayerInterfaceP, $!jf_unitWaypointStrings.jf_ALL_VISITED);
                    }
                } elsif (((!(self.jf_currentTargetLayerInterfaceP).defined) || self.jf_waypointOverridesAttacking)) {
                    my $list = $targetLayer.getWaypointBehavior_0().getWaypoint_0().getPathsListFromCacheOnly_1($geographicMapCellPosition);
                    self.setWaypointPathsList_1($list);
                    if ((!(self.jf_waypointPathsListP).defined)) {
                        $!jf_waitingOnWaypointPath = True;
                        self.jf_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($!jf_unitWaypointStrings.jf_THINKING, $!jf_basicColorFactory.jf_GREEN);
                        self.runWaypointPathTask_1($targetLayer);
                        return;
                    }
                    self.setWaypointPath_1($targetLayer);
                }
            }
        }
    }
    method wander_0() {
        if (self.jf_currentGeographicMapCellHistoryP.isAllVisited2_0()) {
            self.jf_associatedAdvancedRTSGameLayer.jf_waypoint2LogHelperP.wander_1(self.jf_associatedAdvancedRTSGameLayer);
            self.jf_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($!jf_unitWaypointStrings.jf_WANDERING, $!jf_basicColorFactory.jf_RED);
            $!jf_wanderPathsList.clear_0();
            $!jf_wanderPathsList.add_1(self.jf_associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList_0());
            self.setRandomGeographicMapCellHistory_1($!jf_wanderPathsList);
        }
        self.visitIfAtMidPoint_1(self.getCurrentPathGeographicMapCellPosition_0());
        self.updateCurrentPathGeographicMapCellPosition_0();
        self.jf_associatedAdvancedRTSGameLayer.trackTo_1($!jf_unitWaypointStrings.jf_NEXT_PATH_NODE);
    }
    method visitIfAtMidPoint_1($geographicMapCellPosition is copy) {
        my $unitLayer = self.jf_associatedAdvancedRTSGameLayer;
        if (((!JR.same($geographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (JR.same($!jf_nextUnvisitedPathGeographicMapCellPosition, $geographicMapCellPosition)))) {
            my $point = $geographicMapCellPosition.getMidPoint_0();
            my $afterNextPoint = $!jf_afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint_0();
            my $beyondMidPoint = True;
            if (($geographicMapCellPosition.getColumn_0() == $!jf_afterNextUnvisitedPathGeographicMapCellPosition.getColumn_0())) {
            } elsif (($point.getX_0() < $afterNextPoint.getX_0())) {
                if ((JR.i32($unitLayer.getXP_0() + $unitLayer.getHalfWidth_0()) < $point.getX_0())) {
                    $beyondMidPoint = False;
                }
            } else {
                if ((JR.i32($unitLayer.getXP_0() + $unitLayer.getHalfWidth_0()) > $point.getX_0())) {
                    $beyondMidPoint = False;
                }
            }
            if (($geographicMapCellPosition.getRow_0() == $!jf_afterNextUnvisitedPathGeographicMapCellPosition.getRow_0())) {
            } elsif (($point.getY_0() < $afterNextPoint.getY_0())) {
                if ((JR.i32($unitLayer.getYP_0() + $unitLayer.getHalfHeight_0()) < $point.getY_0())) {
                    $beyondMidPoint = False;
                }
            } else {
                if ((JR.i32($unitLayer.getYP_0() + $unitLayer.getHalfHeight_0()) > $point.getY_0())) {
                    $beyondMidPoint = False;
                }
            }
            if ($beyondMidPoint) {
                return self.jf_currentGeographicMapCellHistoryP.visit_1($geographicMapCellPosition);
            }
        }
        return False;
    }
    method processTargetList_0() {
        $!jf_targetWithoutCachedPathLayerInterface = JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0();
        {
            my $index = JR.i32(self.getPossibleTargetList_0().size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $layerInterface = self.getPossibleTargetList_0().get_1($index);
            if ($layerInterface.isDestroyed_0()) {
                self.getPossibleTargetList_0().remove_1($layerInterface);
            } else {
                self.onEnemyMovement_1($layerInterface);
            }
        }
        }
        if ((!JR.same($!jf_targetWithoutCachedPathLayerInterface, JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0()))) {
            $!jf_waitingOnTargetPath = True;
            self.jf_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($!jf_unitWaypointStrings.jf_THINKING_ABOUT_TARGET, $!jf_basicColorFactory.jf_GREEN);
            self.runWaypointPathTask_1(self.jf_currentTargetLayerInterfaceP);
        }
        self.getPossibleTargetList_0().clear_0();
    }
    method processTargeting_0() {
        if (((!JR.same(self.jf_currentTargetLayerInterfaceP, JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0())) && ((self.isInSensorRange_2(self.jf_currentTargetLayerInterfaceP, self.getCurrentTargetDistance_0()) || self.isTrackingWaypoint_0())))) {
            if (self.jf_currentTargetLayerInterfaceP.isDestroyed_0()) {
                self.jf_associatedAdvancedRTSGameLayer.jf_waypoint2LogHelperP.targetDestroyed_1(self.jf_associatedAdvancedRTSGameLayer);
                self.jf_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($!jf_unitWaypointStrings.jf_KILL, $!jf_basicColorFactory.jf_ORANGE);
                self.clearTarget_0();
                return;
            }
            my $dx = 0;
            my $dy = 0;
            if (self.isTrackingWaypoint_0()) {
                self.updateCurrentPathGeographicMapCellPosition_0();
                my $point = $!jf_nextUnvisitedPathGeographicMapCellPosition.getMidPoint_0();
                $dx = JR.i32(JR.i32(self.jf_associatedAdvancedRTSGameLayer.getXP_0() + self.jf_associatedAdvancedRTSGameLayer.getHalfWidth_0()) - $point.getX_0());
                $dy = JR.i32(JR.i32(self.jf_associatedAdvancedRTSGameLayer.getYP_0() + self.jf_associatedAdvancedRTSGameLayer.getHalfHeight_0()) - $point.getY_0());
                self.jf_associatedAdvancedRTSGameLayer.jf_waypoint2LogHelperP.processTargeting_3(self.jf_associatedAdvancedRTSGameLayer, $dx, $dy);
            } else {
                self.jf_associatedAdvancedRTSGameLayer.jf_waypoint2LogHelperP.processTargetingNonWayPoint_3(self.jf_associatedAdvancedRTSGameLayer, $dx, $dy);
                $dx = JR.i32((JR.i32(self.jf_associatedAdvancedRTSGameLayer.getXP_0() + self.jf_associatedAdvancedRTSGameLayer.getHalfWidth_0())) - (JR.i32(self.jf_currentTargetLayerInterfaceP.getXP_0() + self.jf_currentTargetLayerInterfaceP.getHalfWidth_0())));
                $dy = JR.i32((JR.i32(self.jf_associatedAdvancedRTSGameLayer.getYP_0() + self.jf_associatedAdvancedRTSGameLayer.getHalfHeight_0())) - (JR.i32(self.jf_currentTargetLayerInterfaceP.getYP_0() + self.jf_currentTargetLayerInterfaceP.getHalfHeight_0())));
            }
            self.jf_associatedAdvancedRTSGameLayer.trackToDXY_2($dx, $dy);
        } else {
            if (self.jf_associatedAdvancedRTSGameLayer.getParentLayer_0().isDestroyed_0()) {
                self.wander_0();
            } else {
                if (self.jf_associatedAdvancedRTSGameLayer.jf_showMoreCaptionStates) {
                    self.jf_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($!jf_unitWaypointStrings.jf_STOP, $!jf_basicColorFactory.jf_YELLOW);
                }
                self.jf_associatedAdvancedRTSGameLayer.allStop_0();
            }
        }
    }
    method updateCurrentPathGeographicMapCellPosition_0() {
        self.setLastPathGeographicMapCellPosition_1(self.getCurrentPathGeographicMapCellPosition_0());
        self.setCurrentPathGeographicMapCellPosition_1($!jf_nextUnvisitedPathGeographicMapCellPosition);
        $!jf_nextUnvisitedPathGeographicMapCellPosition = self.jf_currentGeographicMapCellHistoryP.getFirstUnvisited_0();
        $!jf_afterNextUnvisitedPathGeographicMapCellPosition = self.jf_currentGeographicMapCellHistoryP.getAfterIfNotLast_1($!jf_nextUnvisitedPathGeographicMapCellPosition);
        if ((!JR.same(self.getCurrentPathGeographicMapCellPosition_0(), $!jf_nextUnvisitedPathGeographicMapCellPosition))) {
            $!jf_progressTimeDelayHelper.setStartTimeTNT_0();
        }
    }
    method setWaypointPath_1($waypointLayer is copy) {
        if ((self.jf_waypointPathsListP.size_0() != 0)) {
            self.setCurrentTargetLayerInterface_1($waypointLayer);
            my $MAX = JR.c('java::lang::Integer').jsget_MAX_VALUE;
            self.setCurrentTargetDistance_1($MAX);
            self.setRandomGeographicMapCellHistory_1(self.jf_waypointPathsListP);
        } else {
            $waypointLayer.getWaypointBehavior_0().getWaypoint_0().visit_1(self.jf_associatedAdvancedRTSGameLayer);
            self.jf_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($!jf_unitWaypointStrings.jf_ALREADY_THERE_SHORT, $!jf_basicColorFactory.jf_YELLOW);
            self.removeWaypoint_2($waypointLayer, $!jf_unitWaypointStrings.jf_ALREADY_THERE);
        }
    }
    method runWaypointPathTask_1($waypointLayer is copy) {
        self.setWaypointPathsList_1($jsf_UnitWaypointBehavior2__runningWaypointPathList);
        if ($!jf_waypointPathRunnable.isRunning_0()) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Should never be running here'));
        }
        $!jf_waypointPathRunnable.setRunning_1(True);
        $!jf_waypointPathRunnable.setUnitLayer_1(self.jf_associatedAdvancedRTSGameLayer);
        $!jf_waypointPathRunnable.setTargetLayer_1($waypointLayer);
        $!jf_pathFindingThreadPool.runTask_1($!jf_waypointPathRunnable);
    }
    method removeWaypoint_2($waypointLayer is copy, $reason is copy) {
        self.jf_associatedAdvancedRTSGameLayer.jf_waypoint2LogHelperP.removeWaypoint_4(self.jf_associatedAdvancedRTSGameLayer, self, $waypointLayer, $reason);
        self.jf_targetList.remove_1($waypointLayer);
        self.jf_associatedAdvancedRTSGameLayer.jf_waypoint2LogHelperP.removeWaypointList_3(self.jf_associatedAdvancedRTSGameLayer, self, self.jf_targetList);
        if ((JR.same(self.jf_currentTargetLayerInterfaceP, $waypointLayer))) {
            self.jf_associatedAdvancedRTSGameLayer.jf_waypoint2LogHelperP.removeWaypointClear_1(self.jf_associatedAdvancedRTSGameLayer);
            self.clearTarget_0();
        }
    }
    method clearTarget_0() {
        self.jf_associatedAdvancedRTSGameLayer.jf_waypoint2LogHelperP.clearTarget_1(self.jf_associatedAdvancedRTSGameLayer);
        self.setCurrentTargetLayerInterface_1(JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0());
        self.setTrackingWaypoint_1(False);
        my $MAX = JR.c('java::lang::Integer').jsget_MAX_VALUE;
        self.setCurrentTargetDistance_1($MAX);
        JR.c('org::allbinary::game::tracking::TrackingEventHandler').getInstance_0().fireEvent_1(self.jf_associatedAdvancedRTSGameLayer.getTrackingEvent_0());
    }
    method isWaypointListEmptyOrOnlyTargets_0() {
        my $list = self.jf_targetList;
        if (($list.size_0() == 0)) {
            return True;
        }
        {
            my $index = JR.i32($list.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $layerInterface = $list.get_1($index);
            if ($layerInterface.isWaypointListEmptyOrOnlyTargets_0()) {
                return False;
            }
        }
        }
        return True;
    }
    method isCloseRange_2($layerInterface is copy, $targetDistance is copy) {
        return ($targetDistance < JR.i32($!jf_closeRange + $layerInterface.getHalfHeight_0()));
    }
    method isInSensorRange_2($layerInterface is copy, $targetDistance is copy) {
        return ($targetDistance < JR.i32($!jf_sensorRange + $layerInterface.getHalfHeight_0()));
    }
    method getCurrentTargetingStateString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        if ((!JR.same(self.jf_currentTargetLayerInterfaceP, JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0()))) {
            $stringBuffer.append_1($jsf_UnitWaypointBehavior2__TARGET_LAYER);
            $stringBuffer.append_1(self.jf_commonSeps.jf_SPACE);
            $stringBuffer.append_1(self.jf_currentTargetLayerInterfaceP.getName_0());
            $stringBuffer.append_1(' with ');
            $stringBuffer.append_1($jsf_UnitWaypointBehavior2__TARGET_DISTANCE);
            $stringBuffer.append_1(self.jf_commonSeps.jf_SPACE);
            $stringBuffer.appendint_1(self.getCurrentTargetDistance_0());
        }
        return $stringBuffer.toString_0();
    }
    method addWaypointFromUser_1($advancedRTSGameLayer is copy) {
        if ($advancedRTSGameLayer.isDestroyed_0()) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Trying to add a dead: ') ~ JR.str($advancedRTSGameLayer))));
        }
        self.jf_associatedAdvancedRTSGameLayer.jf_waypoint2LogHelperP.addWaypointFromUser_2(self.jf_associatedAdvancedRTSGameLayer, $advancedRTSGameLayer);
        self.jf_targetList.clear_0();
        self.jf_targetList.add_1($advancedRTSGameLayer);
        self.clearTarget_0();
    }
    method addBuildingChase_2($allbinaryLayer is copy, $cellPosition is copy) {
        if ((!$!jf_buildingSteeringVisitor.getList_0().contains_1($allbinaryLayer))) {
            $!jf_buildingSteeringVisitor.getList_0().add_1($allbinaryLayer);
            $!jf_buildingSteeringVisitor.getPositionList_0().add_1($cellPosition);
        }
        if ((!self.getSteeringVisitorList_0().contains_1($!jf_buildingSteeringVisitor))) {
            self.getSteeringVisitorList_0().add_1($!jf_buildingSteeringVisitor);
        }
    }
    method buildingChase_2($allbinaryLayer is copy, $cellPosition is copy) {
        return self.jf_associatedAdvancedRTSGameLayer.buildingChase_2($allbinaryLayer, $cellPosition);
    }
}

class org::allbinary::game::layer::unit::UnitWaypointBehavior2_BuildingSteeringVisitor is org::allbinary::game::layer::SteeringVisitor {
    has $.jf_positionList is rw = Any;

    submethod TWEAK() { $jci_UnitWaypointBehavior2_BuildingSteeringVisitor or org::allbinary::game::layer::unit::UnitWaypointBehavior2_BuildingSteeringVisitor.jclinit; }

    method jclinit() {
        return if $jci_UnitWaypointBehavior2_BuildingSteeringVisitor;
        $jci_UnitWaypointBehavior2_BuildingSteeringVisitor = True;
        org::allbinary::game::layer::SteeringVisitor.jclinit;
    }

    method initFields_UnitWaypointBehavior2_BuildingSteeringVisitor() {
            $!jf_positionList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }

    method jinit_UnitWaypointBehavior2_BuildingSteeringVisitor_0() {
        self.jinit_SteeringVisitor_0();
        self.initFields_UnitWaypointBehavior2_BuildingSteeringVisitor();
        self;
    }
        method visit_1($anyType is copy) {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            {
                if ((self.getList_0().size_0() > 0)) {
                    my $allbinaryLayer = self.getList_0().get_1(0);
                    my $cellPosition = self.getPositionList_0().get_1(0);
                    my $clear = self.jouter.buildingChase_2($allbinaryLayer, $cellPosition);
                    if ($clear) {
                        self.getList_0().clear_0();
                        $!jf_positionList.clear_0();
                        return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
                    }
                    return JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE;
                }
                return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
                CATCH { default {
                    my $jcaughtN93327 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN93327, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN93327;
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'visit', $e);
                return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
                    } else {
                        JR.throw($jcaughtN93327);
                    }
                } }
            }
        }
        method getPositionList_0() {
            return $!jf_positionList;
        }
}


JR.register('org::allbinary::game::layer::unit::UnitWaypointBehavior2', org::allbinary::game::layer::unit::UnitWaypointBehavior2);
JR.register('org::allbinary::game::layer::unit::UnitWaypointBehavior2_BuildingSteeringVisitor', org::allbinary::game::layer::unit::UnitWaypointBehavior2_BuildingSteeringVisitor);

