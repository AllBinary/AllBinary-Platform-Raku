# Generated Code Do Not Modify
# package org.allbinary.game.input.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::form::RTSFormInput;
my $jci_WaypointRTSFormInput;

class org::allbinary::game::input::form::WaypointRTSFormInput is org::allbinary::game::input::form::RTSFormInput {
    has $.jf_WAYPOINT_EVENT is rw = Any;
    has $.jf_dragToSpotGameNotificationEvent is rw = Any;
    has $.jf_spotTakenGameNotificationEvent is rw = Any;
    has $.jf_buildingCollisionGameNotificationEvent is rw = Any;
    has $.jf_roadCollisionGameNotificationEvent is rw = Any;
    has $.jf_newWaypointGameNotificationEvent is rw = Any;
    has $.jf_noMoneyGameNotificationEvent is rw = Any;
    has $.jf_isPrimaryWaypointCreator is rw = False;
    has $.jf_stickyAssociatedRtsLayer is rw = Any;

    submethod TWEAK() { $jci_WaypointRTSFormInput or org::allbinary::game::input::form::WaypointRTSFormInput.jclinit; }

    method jclinit() {
        return if $jci_WaypointRTSFormInput;
        $jci_WaypointRTSFormInput = True;
        org::allbinary::game::input::form::RTSFormInput.jclinit;
    }

    method initFields_WaypointRTSFormInput() {
        $!jf_WAYPOINT_EVENT = JR.c('org::allbinary::game::layer::RTSLayerEvent').new.jinit_RTSLayerEvent_1(JR.c('org::allbinary::game::layer::NullRTSLayer').jsget_NULL_RTS_LAYER);
        $!jf_stickyAssociatedRtsLayer = JR.c('org::allbinary::game::layer::NullPathFindingLayer').jsget_NULL_PATH_FINDING_LAYER;
        self;
    }
    method jinit_WaypointRTSFormInput_2($groupInterface is copy, $isPrimaryWaypointCreator is copy) {
        self.jinit_RTSFormInput_1($groupInterface);
        self.initFields_WaypointRTSFormInput();
        $!jf_isPrimaryWaypointCreator = $isPrimaryWaypointCreator;
        my $smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
        my $basicColorFactory = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0();
        $!jf_dragToSpotGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_DRAG_TO_SPOT, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.jf_WHITE, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        $!jf_spotTakenGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_SPOT_TAKEN, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.jf_WHITE, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        $!jf_buildingCollisionGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_BUILDING_COLLISION, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.jf_WHITE, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        $!jf_roadCollisionGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_ROAD_COLLISION, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.jf_WHITE, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        $!jf_newWaypointGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_NEW_WAYPOINT, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.jf_WHITE, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        $!jf_noMoneyGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_NO_MONEY, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.jf_WHITE, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        self;
    }
    method setAllBinaryGameLayerManager_1($allBinaryGameLayerManager is copy) {
        self.org::allbinary::game::input::form::RTSFormInput::setAllBinaryGameLayerManager_1($allBinaryGameLayerManager);
        my $geographicMapCompositeInterface = $allBinaryGameLayerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        $!jf_dragToSpotGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
        $!jf_spotTakenGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
        $!jf_buildingCollisionGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
        $!jf_roadCollisionGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
        $!jf_newWaypointGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
        $!jf_noMoneyGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
    }
    method processAtPoint_4($associatedRtsLayer is copy, $rtsPlayerLayerInterface is copy, $layerManager is copy, $point is copy) {
        self.org::allbinary::game::input::form::RTSFormInput::process_1($layerManager);
        if ((self.isStickyItemSelected_0() || (JR.same($associatedRtsLayer, JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0())))) {
            if ((self.isStickyItemSelected_0() && (JR.same($associatedRtsLayer, JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0())))) {
                my $geographicMapCompositeInterface = $layerManager;
                my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
                my $allBinaryTiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0();
                my $x = JR.i32($point.getX_0() + $allBinaryTiledLayer.getXP_0());
                my $y = JR.i32($point.getY_0() + $allBinaryTiledLayer.getYP_0());
                my $geographicMapCellPosition = $geographicMapInterface.getCellPositionAtXY_2($x, $y);
                self.processCellPosition_3($rtsPlayerLayerInterface, $layerManager, $geographicMapCellPosition);
            } else {
                if ((!$rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                    JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_dragToSpotGameNotificationEvent);
                }
            }
        } else {
            if ((!$rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_spotTakenGameNotificationEvent);
            }
        }
    }
    method processCellPosition_3($rtsPlayerLayerInterface is copy, $layerManager is copy, $geographicMapCellPosition is copy) {
        my $itemIndex = self.getSelectedStickyItemIndex_0();
        if ((JR.same(self.jf_newUnconstructedRTSLayerInterfaceArray[$itemIndex], JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0()))) {
            self.jf_newUnconstructedRTSLayerInterfaceArray[$itemIndex] = self.getInstance_3($layerManager, self.getSelectedStickyItem_0(), $geographicMapCellPosition);
        } else {
            my $cellPoint = $geographicMapCellPosition.getPoint_0();
            my $rtsLayer = self.jf_newUnconstructedRTSLayerInterfaceArray[$itemIndex];
            $rtsLayer.setPosition_3($cellPoint.getX_0(), $cellPoint.getY_0(), $rtsLayer.getZP_0());
            my $geographicMapCompositeInterface = $rtsLayer.jf_allBinaryGameLayerManagerP;
            my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
            $rtsLayer.jf_geographicMapCellPositionAreaBase.update_1($geographicMapInterface);
        }
        self.attemptBuild_4($rtsPlayerLayerInterface, $layerManager, self.jf_newUnconstructedRTSLayerInterfaceArray[$itemIndex], $itemIndex);
    }
    method processStickyGameSpecific_5($associatedRtsLayer is copy, $rtsPlayerLayerInterface is copy, $layerManager is copy, $item is copy, $index is copy) {
        self.jf_logUtil.putF_3((JR.s('Set Sticking Item: ') ~ JR.str($item)), self, 'processSticky');
        self.setSelectedStickyItem_1($item);
        self.setSelectedStickyItemIndex_1($index);
        self.setStickyItemSelected_1(True);
        $!jf_stickyAssociatedRtsLayer = $associatedRtsLayer;
        self.getHashtable_0().put_2(JR.c('org::allbinary::layer::Layer').jsget_ID, $associatedRtsLayer);
    }
    method attemptBuild_4($rtsPlayerLayerInterface is copy, $layerManager is copy, $layerInterface is copy, $itemIndex is copy) {
        self.jf_logUtil.putF_3((JR.s('Layer: ') ~ JR.str($layerInterface)), self, 'attemptBuild');
        if ((!($layerInterface).defined)) {
            self.jf_logUtil.put_4('Layer was null', self, 'attemptBuild', JR.c('java::lang::Exception').new.jinit_Exception_0());
            return False;
        }
        my $geographicMapCellPositionArea = $layerInterface.jf_geographicMapCellPositionAreaBase;
        my $list = $geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0();
        if ((JR.c('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory').getInstance_0().anyCellPositionWithDrop_1($list) || JR.c('org::allbinary::game::layer::waypoint::WaypointCellPositionHistory').getInstance_0().anyCellPositionWithDrop_1($list))) {
            $rtsPlayerLayerInterface.add_1(JR.c('org::allbinary::media::audio::ErrorSound').getInstance_0());
            if ((!$rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_buildingCollisionGameNotificationEvent);
            }
            return False;
        }
        my $geographicMapCompositeInterface = $layerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        my $raceTrackGeographicMapCellTypeFactory = $geographicMapInterface.getGeographicMapCellTypeFactory_0();
        my $geographicMapCellType = Any;
        {
            my $index = $list.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $geographicMapCellType = $geographicMapInterface.getCellTypeAt_1($list.get_1($index));
            if ($raceTrackGeographicMapCellTypeFactory.isPath_1($geographicMapCellType)) {
                $rtsPlayerLayerInterface.add_1(JR.c('org::allbinary::media::audio::ErrorSound').getInstance_0());
                if ((!$rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                    JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_roadCollisionGameNotificationEvent);
                }
                return False;
            }
        }
        }
        my $cost = $layerInterface.getCost_0();
        my $capital = $rtsPlayerLayerInterface.getCapital_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('Trying to Build: ');
        $stringBuffer.append_1($layerInterface.getName_0());
        $stringBuffer.append_1(' for: $');
        $stringBuffer.appendint_1($cost);
        $stringBuffer.append_1(' with ');
        $stringBuffer.appendint_1($capital.getTotalMoney_0());
        self.jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'attemptBuild');
        if (($cost <= $capital.getTotalMoney_0())) {
            $layerInterface.construct_1($rtsPlayerLayerInterface);
            self.jf_newUnconstructedRTSLayerInterfaceArray[$itemIndex] = JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0();
            $capital.removeMoney_1($cost);
            JR.c('org::allbinary::game::layer::waypoint::WaypointCellPositionHistory').getInstance_0().addList_2($list, $layerInterface);
            my $geographicMapCellPosition = $geographicMapInterface.getCellPositionAtXY_2($layerInterface.getXP_0(), $layerInterface.getYP_0());
            my $waypointLayer = $layerInterface;
            self.addWayPoint_1($waypointLayer);
            my $rtsPlayerGameInput = $rtsPlayerLayerInterface.getPlayerGameInput_0();
            $rtsPlayerGameInput.setSelectedRTSLayer_2($layerInterface, $geographicMapCellPosition);
            my $advancedRTSPlayerLayerInterface = $rtsPlayerLayerInterface;
            $advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers_0().addWaypoint_1($layerInterface);
            $layerManager.append_1($layerInterface);
            my $waypointAvancedRTSGameLayer = $waypointLayer;
            $rtsPlayerLayerInterface.add_1($waypointAvancedRTSGameLayer.getWaypointBehavior_0().getWaypoint_0().getSound_0());
            if ((!$rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_newWaypointGameNotificationEvent);
            }
            return True;
        } else {
            $rtsPlayerLayerInterface.add_1(JR.c('org::allbinary::media::audio::ErrorSound').getInstance_0());
            if ((!$rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_noMoneyGameNotificationEvent);
            }
            return False;
        }
    }
    method addWayPoint_1($layerInterface is copy) {
        my $stickyAssociatedAdvandedRtsLayer = $!jf_stickyAssociatedRtsLayer;
        my $list = $stickyAssociatedAdvandedRtsLayer.getWaypointBehavior_0().getOwnedWaypointList_0();
        JR.c('org::allbinary::game::layer::RTSLayerUtil').getInstance_0().destroyAndClear_1($list);
        $list.add_1($layerInterface);
        if ($!jf_isPrimaryWaypointCreator) {
            JR.c('org::allbinary::game::input::form::PrimaryWaypointHelper').getInstance_0().setWaypointLayer_1($layerInterface);
        }
        $!jf_WAYPOINT_EVENT.setRtsLayer_1($layerInterface);
        JR.c('org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory').getInstance_1($layerInterface.getGroupInterface_0()[0]).fireEvent_1($!jf_WAYPOINT_EVENT);
    }
}


JR.register('org::allbinary::game::input::form::WaypointRTSFormInput', org::allbinary::game::input::form::WaypointRTSFormInput);

