# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::RTSLayer;
need org::allbinary::game::combat::destroy::event::DestroyedEventListenerInterface;
my $jci_AdvancedRTSGameLayer;

class org::allbinary::game::layer::AdvancedRTSGameLayer is org::allbinary::game::layer::RTSLayer does org::allbinary::game::combat::destroy::event::DestroyedEventListenerInterface {
    has $.jf_shakeListener is rw = Any;
    has $.jf_vibration is rw = Any;
    has $.jf_duration is rw = 0;
    has $.jf_parentLayer is rw = Any;
    has $.jf_waypointBehaviorBase is rw = Any;

    submethod TWEAK() { $jci_AdvancedRTSGameLayer or org::allbinary::game::layer::AdvancedRTSGameLayer.jclinit; }

    method jclinit() {
        return if $jci_AdvancedRTSGameLayer;
        $jci_AdvancedRTSGameLayer = True;
        org::allbinary::game::layer::RTSLayer.jclinit;
    }

    method initFields_AdvancedRTSGameLayer() {
        $!jf_parentLayer = JR.c('org::allbinary::game::layer::NullPathFindingLayer').jsget_NULL_PATH_FINDING_LAYER;
        $!jf_waypointBehaviorBase = JR.c('org::allbinary::game::tick::NullTickable').getInstance_0();
        self;
    }
    method createSimulated_0() {
        $jci_AdvancedRTSGameLayer or org::allbinary::game::layer::AdvancedRTSGameLayer.jclinit;
        my $nullAnimationInterfaceFactoryInterface = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0();
        my $nullIndexedAnimationInterfaceFactoryInterface = JR.c('org::allbinary::animation::NullIndexedAnimationFactory').getFactoryInstance_0();
        return JR.c('org::allbinary::game::layer::AdvancedRTSGameLayer').new.jinit_AdvancedRTSGameLayer_18(JR.c('org::allbinary::game::multiplayer::layer::RemoteInfo').jsget_REMOTE_INFO, JR.c('org::allbinary::game::layer::NullPathFindingLayer').jsget_NULL_PATH_FINDING_LAYER, JR.c('org::allbinary::game::layer::AdvancedRTSProperties').createPropertiesSimulated_0(), JR.c('org::allbinary::game::identification::GroupFactory').getInstance_0().jf_NULL_GROUP_ARRAY, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::game::health::Health').jsget_NULL_HEALTH, JR.c('org::allbinary::game::input::form::NullRTSFormInputFactory').getInstance_0(), $nullAnimationInterfaceFactoryInterface, $nullIndexedAnimationInterfaceFactoryInterface, $nullAnimationInterfaceFactoryInterface, $nullAnimationInterfaceFactoryInterface, $nullIndexedAnimationInterfaceFactoryInterface, JR.c('org::allbinary::animation::NullIndexedAnimationFactory').getFactoryInstance_0(), JR.c('org::allbinary::graphics::RectangleFactory').jsget_SINGLETON, 0, 0, JR.c('org::allbinary::game::view::TileLayerPositionIntoViewPosition').new.jinit_TileLayerPositionIntoViewPosition_0());
    }
    method jinit_AdvancedRTSGameLayer_18($remoteInfo is copy, $parentLayer is copy, $advancedRTSProperties is copy, $groupInterface is copy, $rootName is copy, $name is copy, $healthInterface is copy, $rtsFormInput is copy, $animationInterfaceFactoryInterface is copy, $emptyAnimationInterfaceFactoryInterface is copy, $baseAnimationInterfaceFactoryInterface is copy, $buildAnimationInterfaceFactoryInterface is copy, $verticleBuildAnimationInterfaceFactoryInterface is copy, $proceduralAnimationInterfaceFactoryInterface is copy, $rectangle is copy, $x is copy, $y is copy, $viewPosition is copy) {
        self.jinit_RTSLayer_16($remoteInfo, $groupInterface, $rootName, $name, $healthInterface, $rtsFormInput, $animationInterfaceFactoryInterface, $emptyAnimationInterfaceFactoryInterface, $baseAnimationInterfaceFactoryInterface, $buildAnimationInterfaceFactoryInterface, $verticleBuildAnimationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y, $viewPosition);
        self.initFields_AdvancedRTSGameLayer();
        self.setVisible_1(False);
        self.setWaypointBehavior_1(JR.c('org::allbinary::game::layer::WaypointBehaviorBase').new.jinit_WaypointBehaviorBase_0());
        $!jf_shakeListener = $advancedRTSProperties.jf_shakeListener;
        $!jf_vibration = $advancedRTSProperties.jf_vibration;
        $!jf_duration = $advancedRTSProperties.jf_duration;
        self.setParentLayer_1($parentLayer);
        self;
    }
    method updateWaypointBehavior_1($geographicMapInterface is copy) {
        self.org::allbinary::game::layer::RTSLayer::updateWaypointBehavior_1($geographicMapInterface);
        self.getWaypointBehavior_0().getWaypoint_0().setAllBinaryGameLayerManager_1(self.jf_allBinaryGameLayerManagerP);
    }
    method initVisibility_1($rtsPlayerLayerInterface is copy) {
        my $advancedRTSPlayerLayerInterface = $rtsPlayerLayerInterface;
        if (($advancedRTSPlayerLayerInterface.isLocalPlayer_0() || (JR.same($advancedRTSPlayerLayerInterface.getGameType_0(), JR.c('org::allbinary::game::GameTypeFactory').getInstance_0().jf_BOT)))) {
            self.setVisible_1(True);
        } else {
            self.setVisible_1(False);
        }
    }
    method construct_1($rtsPlayerLayerInterface is copy) {
        self.org::allbinary::game::layer::RTSLayer::construct_1($rtsPlayerLayerInterface);
        self.initVisibility_1($rtsPlayerLayerInterface);
        JR.c('org::allbinary::game::layer::building::event::BuildingEventHandler').getInstance_0().addListenerInterface_1(self.getWaypointBehavior_0().getWaypoint_0());
    }
    method setDestroyed_1($destroyed is copy) {
        self.org::allbinary::game::layer::RTSLayer::setDestroyed_1($destroyed);
        if (self.isDestroyed_0()) {
            JR.c('org::allbinary::game::layer::building::event::BuildingEventHandler').getInstance_0().removeListener_1(self.getWaypointBehavior_0().getWaypoint_0());
            JR.c('org::allbinary::game::layer::building::event::BuildingEventHandler').getInstance_0().removeListener_1(self);
            JR.c('org::allbinary::game::combat::destroy::event::DestroyedEventHandler').getInstance_0().addListener_1(self);
            JR.c('org::allbinary::game::layer::RTSLayerUtil').getInstance_0().destroyAndClear_1(self.getWaypointBehavior_0().getOwnedWaypointList_0());
        }
    }
    method getParentLayer_0() {
        return $!jf_parentLayer;
    }
    method setParentLayer_1($parentLayer is copy) {
        $!jf_parentLayer = $parentLayer;
    }
    method getWaypointBehavior_0() {
        return $!jf_waypointBehaviorBase;
    }
    method setWaypointBehavior_1($unitWaypointHelper is copy) {
        $!jf_waypointBehaviorBase = $unitWaypointHelper;
    }
    method getWaypointLogHelper_0() {
        return self.jf_waypointLogHelperP;
    }
    method getWaypoint2LogHelper_0() {
        return self.jf_waypoint2LogHelperP;
    }
    method getWaypointRunnableLogHelper_0() {
        return self.jf_waypointRunnableLogHelperP;
    }
    method shouldAddWaypointFromBuilding_0() {
        if ((!JR.same($!jf_parentLayer, JR.c('org::allbinary::game::layer::NullPathFindingLayer').jsget_NULL_PATH_FINDING_LAYER))) {
            my $parentAdvancedRTSGameLayer = $!jf_parentLayer;
            if ((!JR.same($parentAdvancedRTSGameLayer.getType_0(), 1))) {
                return True;
            }
        }
        return False;
    }
    method isWaypointListEmptyOrOnlyTargets_0() {
        if ((self.getType_0() != 1)) {
            return True;
        }
        return False;
    }
    method buildingChase_2($allbinaryLayer is copy, $cellPosition is copy) {
        my $geographicMapCellPosition = self.getCurrentGeographicMapCellPosition_0();
        my $buildingDirection = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil').getInstance_0().getDirectionFromCellPositionToAdjacentCellPosition_2($geographicMapCellPosition, $cellPosition);
        my $angleInfo = self.getRotationAnimationInterface_0().getAngleInfoP_0();
        my $angle = JR.c('org::allbinary::math::FrameUtil').getInstance_0().adjustAngleToFrameAngle_1(JR.i32($angleInfo.getAngle_0() + 90));
        my $gameKeyEventFactory = JR.c('org::allbinary::game::input::event::GameKeyEventFactory').getInstance_0();
        if ((JR.same($buildingDirection, JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_UP))) {
            self.jf_rtsLayer2LogHelper.buildingAbove_1(self);
            if ((($angle > 180) && ($angle < 360))) {
                self.jf_rtsLayer2LogHelper.buildingChaseLeft_2(self, $angle);
                self.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2(self, JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT));
                if (($angle <= 190)) {
                    return True;
                }
            } else {
                self.jf_rtsLayer2LogHelper.buildingChaseRight_2(self, $angle);
                self.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2(self, JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT));
                if (($angle >= 170)) {
                    return True;
                }
            }
        } elsif ((JR.same($buildingDirection, JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_DOWN))) {
            self.jf_rtsLayer2LogHelper.buildingDown_1(self);
            if ((($angle > 180) && ($angle < 360))) {
                self.jf_rtsLayer2LogHelper.buildingChaseLeft_2(self, $angle);
                self.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2(self, JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT));
                if (($angle > 315)) {
                    return True;
                }
            } else {
                self.jf_rtsLayer2LogHelper.buildingChaseRight_2(self, $angle);
                self.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2(self, JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT));
                if (($angle < 45)) {
                    return True;
                }
            }
        } elsif ((JR.same($buildingDirection, JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_LEFT))) {
            self.jf_rtsLayer2LogHelper.buildingLeft_0();
            if ((($angle > 90) && ($angle < 270))) {
                self.jf_rtsLayer2LogHelper.buildingChaseDown_2(self, $angle);
                self.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2(self, JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT));
                if (($angle < 135)) {
                    return True;
                }
            } else {
                self.jf_rtsLayer2LogHelper.buildingChaseUp_2(self, $angle);
                self.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2(self, JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT));
                if (($angle > 45)) {
                    return True;
                }
            }
        } elsif ((JR.same($buildingDirection, JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_RIGHT))) {
            self.jf_rtsLayer2LogHelper.buildingRight_0();
            if ((($angle > 90) && ($angle < 270))) {
                self.jf_rtsLayer2LogHelper.buildingChaseDown_2(self, $angle);
                self.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2(self, JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT));
                if (($angle > 225)) {
                    return True;
                }
            } else {
                self.jf_rtsLayer2LogHelper.buildingChaseUp_2(self, $angle);
                self.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2(self, JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT));
                if ((($angle < 315) && ($angle > 180))) {
                    return True;
                }
            }
        } else {
            return True;
        }
        return False;
    }
    method getSurroundingGeographicMapCellPositionList_0() {
        my $geographicMapCompositeInterface = self.jf_allBinaryGameLayerManagerP;
        my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        self.jf_geographicMapCellPositionAreaBase.update_1($geographicMapInterface);
        return self.jf_geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList_0();
    }
    method setSelected_1($selected is copy) {
        self.org::allbinary::game::layer::RTSLayer::setSelected_1($selected);
        if (self.jf_debug) {
            if ($selected) {
                self.jf_waypointLogHelperP = JR.c('org::allbinary::game::layer::waypoint::WaypointSelectedLogHelper').getInstance_0();
                self.jf_waypoint2LogHelperP = JR.c('org::allbinary::game::layer::waypoint::Waypoint2SelectedLogHelper').getInstance_0();
                self.jf_waypointRunnableLogHelperP = JR.c('org::allbinary::game::layer::waypoint::WaypointRunnableSelectedLogHelper').getInstance_0();
            } else {
                self.jf_waypointLogHelperP = JR.c('org::allbinary::game::layer::waypoint::WaypointLogHelper').getInstance_0();
                self.jf_waypoint2LogHelperP = JR.c('org::allbinary::game::layer::waypoint::Waypoint2LogHelper').getInstance_0();
                self.jf_waypointRunnableLogHelperP = JR.c('org::allbinary::game::layer::waypoint::WaypointRunnableLogHelper').getInstance_0();
            }
        }
    }
    method onDestroyed_1($destroyedEvent is copy) {
        {
            my $layerInterface = $destroyedEvent.getLayerInterface_0();
            if ((JR.same($layerInterface, self))) {
                JR.c('org::allbinary::game::combat::destroy::event::DestroyedEventHandler').getInstance_0().removeListener_1(self);
                my $waypoint = self.getWaypointBehavior_0().getWaypoint_0();
                $waypoint.reset_0();
            }
            CATCH { default {
                my $jcaughtN97728 = JR.caught($_);
                if (JR.instanceOf($jcaughtN97728, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN97728;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'onDestroyed', $e);
                } else {
                    JR.throw($jcaughtN97728);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::layer::AdvancedRTSGameLayer', org::allbinary::game::layer::AdvancedRTSGameLayer);

