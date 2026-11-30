# Generated Code Do Not Modify
# package org.allbinary.game.input.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::form::RTSFormInput;
my $jci_BuildingRTSFormInput;

class org::allbinary::game::input::form::BuildingRTSFormInput is org::allbinary::game::input::form::RTSFormInput {
    has $.jf_isUnitProducer is rw = False;
    has $.jf_buildOnPathGameNotificationEvent is rw = Any;
    has $.jf_spotTakenGameNotificationEvent is rw = Any;
    has $.jf_selectBuildSpotGameNotificationEvent is rw = Any;
    has $.jf_roadCollisionGameNotificationEvent is rw = Any;
    has $.jf_noMoneyGameNotificationEvent is rw = Any;
    has $.jf_buildingCollisionGameNotificationEvent is rw = Any;
    has $.jf_structureToCloseCollisionGameNotificationEvent is rw = Any;
    has $.jf_buildingGameNotificationEvent is rw = Any;
    has $.jf_mapEdgeGameNotificationEvent is rw = Any;
    has $.jf_dropCellPositionHistory is rw = Any;

    submethod TWEAK() { $jci_BuildingRTSFormInput or org::allbinary::game::input::form::BuildingRTSFormInput.jclinit; }

    method jclinit() {
        return if $jci_BuildingRTSFormInput;
        $jci_BuildingRTSFormInput = True;
        org::allbinary::game::input::form::RTSFormInput.jclinit;
    }

    method initFields_BuildingRTSFormInput() {
        $!jf_dropCellPositionHistory = JR.c('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory').getInstance_0();
        self;
    }
    method jinit_BuildingRTSFormInput_2($groupInterface is copy, $isUnitProducer is copy) {
        self.jinit_RTSFormInput_1($groupInterface);
        self.initFields_BuildingRTSFormInput();
        $!jf_isUnitProducer = $isUnitProducer;
        my $smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
        my $basicColorFactory = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0();
        $!jf_buildOnPathGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_BUILD_ON_PATH, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.jf_PINK, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        $!jf_spotTakenGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_SPOT_TAKEN, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.jf_PINK, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        $!jf_selectBuildSpotGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_SELECT_BUILD_SPOT, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.jf_PINK, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        $!jf_roadCollisionGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_ROAD_COLLISION, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.jf_PINK, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        $!jf_noMoneyGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_NO_MONEY, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.jf_PINK, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        $!jf_buildingCollisionGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_BUILDING_COLLISION, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.jf_PINK, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        $!jf_structureToCloseCollisionGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_STRUCTURE_TO_CLOSE, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.jf_PINK, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        $!jf_buildingGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_BUILDING, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.jf_PINK, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        $!jf_mapEdgeGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_MAP_EDGE, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.jf_PINK, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        self;
    }
    method setAllBinaryGameLayerManager_1($allBinaryGameLayerManager is copy) {
        self.org::allbinary::game::input::form::RTSFormInput::setAllBinaryGameLayerManager_1($allBinaryGameLayerManager);
        my $geographicMapCompositeInterface = $allBinaryGameLayerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        $!jf_buildOnPathGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
        $!jf_spotTakenGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
        $!jf_selectBuildSpotGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
        $!jf_roadCollisionGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
        $!jf_noMoneyGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
        $!jf_buildingCollisionGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
        $!jf_structureToCloseCollisionGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
        $!jf_buildingGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
        $!jf_mapEdgeGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
    }
    method processGameSpecific_5($associatedRtsLayer is copy, $rtsPlayerLayerInterface is copy, $layerManager is copy, $item is copy, $itemIndex is copy) {
        self.org::allbinary::game::input::form::RTSFormInput::process_1($layerManager);
        self.buildFromMotionInput_4($rtsPlayerLayerInterface, $layerManager, $item, $itemIndex);
    }
    method isPositionBlocked_0() {
        return $!jf_dropCellPositionHistory.isCellPositionWithDrop_1(self.getSelectedGeographicCellPosition_0());
    }
    method isDemoLocked_1($item is copy) {
        my $factoryItem = $item;
        my $layerInterfaceFactoryInterface = $factoryItem.getLayerInterfaceFactoryInterface_0();
        if ((JR.c('org::allbinary::logic::system::security::licensing::LockedUtil').getInstance_0().isLocked_0() && $layerInterfaceFactoryInterface.isDemoLocked_0())) {
            return True;
        } else {
            return False;
        }
    }
    method buildFromMotionInput_4($rtsPlayerLayerInterface is copy, $layerManager is copy, $item is copy, $itemIndex is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self.jf_logUtil.putF_3($commonStrings.jf_START, self, 'buildFromMotionInput');
        if ((!($layerManager).defined)) {
            JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
        }
        my $geographicMapCompositeInterface = $layerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        if (self.isDemoLocked_1($item)) {
            $rtsPlayerLayerInterface.add_1(JR.c('org::allbinary::media::audio::ErrorSound').getInstance_0());
            JR.c('org::allbinary::logic::system::security::licensing::LockedFeatureNotificationUtil').getInstance_0().fireWithColor_1($geographicMapInterface.getForegroundBasicColor_0());
            return;
        }
        my $geographicMapCellPosition = self.getSelectedGeographicCellPosition_0();
        if ((!JR.same($geographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            if ((!self.isPositionBlocked_0())) {
                my $geographicMapCellType = $geographicMapInterface.getCellTypeAt_1($geographicMapCellPosition);
                my $raceTrackGeographicMapCellTypeFactory = $geographicMapInterface.getGeographicMapCellTypeFactory_0();
                if ((!$raceTrackGeographicMapCellTypeFactory.isPath_1($geographicMapCellType))) {
                    if ((JR.same(self.jf_newUnconstructedRTSLayerInterfaceArray[$itemIndex], JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0()))) {
                        self.jf_newUnconstructedRTSLayerInterfaceArray[$itemIndex] = self.getInstance_3($layerManager, $item, $geographicMapCellPosition);
                    } else {
                        my $positionedLayer = self.jf_newUnconstructedRTSLayerInterfaceArray[$itemIndex];
                        my $cellPoint = $geographicMapCellPosition.getPoint_0();
                        $positionedLayer.setPosition_3($cellPoint.getX_0(), $cellPoint.getY_0(), $cellPoint.getZ_0());
                        $positionedLayer.jf_geographicMapCellPositionAreaBase.update_1($geographicMapInterface);
                    }
                    my $rtsLayer = self.jf_newUnconstructedRTSLayerInterfaceArray[$itemIndex];
                    self.attemptBuild_4($rtsPlayerLayerInterface, $layerManager, $rtsLayer, $itemIndex);
                } else {
                    $rtsPlayerLayerInterface.add_1(JR.c('org::allbinary::media::audio::ErrorSound').getInstance_0());
                    if ((!$rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                        JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_buildOnPathGameNotificationEvent);
                    }
                }
            } else {
                $rtsPlayerLayerInterface.add_1(JR.c('org::allbinary::media::audio::ErrorSound').getInstance_0());
                if ((!$rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                    JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_spotTakenGameNotificationEvent);
                }
            }
        } else {
            $rtsPlayerLayerInterface.add_1(JR.c('org::allbinary::media::audio::ErrorSound').getInstance_0());
            if ((!$rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_selectBuildSpotGameNotificationEvent);
            }
        }
    }
    method attemptBuild_4($rtsPlayerLayerInterface is copy, $layerManager is copy, $layerInterface is copy, $itemIndex is copy) {
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Layer: ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($layerInterface)).toString_0(), self, 'attemptBuild');
        my $geographicMapCellPositionArea = $layerInterface.jf_geographicMapCellPositionAreaBase;
        my $occupyList = $geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0();
        if ((!self.isBuildAttemptValid_2($rtsPlayerLayerInterface, $layerInterface))) {
            return False;
        }
        my $geographicMapCellType = Any;
        {
            my $index = JR.i32($occupyList.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $geographicMapCompositeInterface = $layerManager;
            my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
            $geographicMapCellType = $geographicMapInterface.getCellTypeAt_1($occupyList.get_1($index));
            my $raceTrackGeographicMapCellTypeFactory = $geographicMapInterface.getGeographicMapCellTypeFactory_0();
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
            self.add_3($rtsPlayerLayerInterface, $layerManager, $layerInterface);
            return True;
        } else {
            $rtsPlayerLayerInterface.add_1(JR.c('org::allbinary::media::audio::ErrorSound').getInstance_0());
            if ((!$rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_noMoneyGameNotificationEvent);
            }
            return False;
        }
    }
    method isBuildAttemptValid_2($rtsPlayerLayerInterface is copy, $layerInterface is copy) {
        my $geographicMapCellPositionArea = $layerInterface.jf_geographicMapCellPositionAreaBase;
        my $occupyList = $geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0();
        if ($!jf_dropCellPositionHistory.anyCellPositionWithDrop_1($occupyList)) {
            $rtsPlayerLayerInterface.add_1(JR.c('org::allbinary::media::audio::ErrorSound').getInstance_0());
            if ((!$rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_buildingCollisionGameNotificationEvent);
            }
            return False;
        }
        if (($!jf_isUnitProducer && $!jf_dropCellPositionHistory.anyCellPositionWithDrop_1($geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList_0()))) {
            $rtsPlayerLayerInterface.add_1(JR.c('org::allbinary::media::audio::ErrorSound').getInstance_0());
            if ((!$rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_structureToCloseCollisionGameNotificationEvent);
            }
            return False;
        } else {
            if (self.isSurroundingCellsOffMap_1($layerInterface)) {
                $rtsPlayerLayerInterface.add_1(JR.c('org::allbinary::media::audio::ErrorSound').getInstance_0());
                if ((!$rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                    JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_mapEdgeGameNotificationEvent);
                }
                return False;
            }
        }
        return True;
    }
    method add_3($rtsPlayerLayerInterface is copy, $layerManager is copy, $layerInterface is copy) {
        my $geographicMapCellPositionArea = $layerInterface.jf_geographicMapCellPositionAreaBase;
        my $occupyList = $geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0();
        $!jf_dropCellPositionHistory.addAll_2($occupyList, $layerInterface);
        my $rtsPlayerGameInput = $rtsPlayerLayerInterface.getPlayerGameInput_0();
        $rtsPlayerGameInput.setSelectedRTSLayer_2($layerInterface, self.getSelectedGeographicCellPosition_0());
        $layerManager.append_1($layerInterface);
        $rtsPlayerLayerInterface.add_1(JR.c('org::allbinary::media::audio::BuildingSound').getInstance_0());
        if ((!$rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
            JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_buildingGameNotificationEvent);
        }
    }
    method isSurroundingCellsOffMap_1($layerInterface is copy) {
        my $geographicMapCellPositionArea = $layerInterface.jf_geographicMapCellPositionAreaBase;
        my $occupyList = $geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0();
        my $surroundList = $geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList_0();
        my $occupySize = $occupyList.size_0();
        my $surroundSize = $surroundList.size_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('occupySize: ');
        $stringBuffer.appendint_1($occupySize);
        $stringBuffer.append_1(' surroundSize: ');
        $stringBuffer.appendint_1($surroundSize);
        $stringBuffer.append_1(' surroundList: ');
        $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($surroundList));
        self.jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'isSurroundingCellsOffMap');
        my $isSurroundOffMap = False;
        if ((($occupySize == 1) && ($surroundSize != 8))) {
            $isSurroundOffMap = True;
        } elsif ((($occupySize == 4) && ($surroundSize != 12))) {
            $isSurroundOffMap = True;
        }
        if ((($occupySize == 0) || $isSurroundOffMap)) {
            return True;
        } else {
            return False;
        }
    }
}


JR.register('org::allbinary::game::input::form::BuildingRTSFormInput', org::allbinary::game::input::form::BuildingRTSFormInput);

