# Generated Code Do Not Modify
# package org.allbinary.game.input.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::form::BuildingRTSFormInput;
my $jci_BuildingAdvancedRTSFormInput;

class org::allbinary::game::input::form::BuildingAdvancedRTSFormInput is org::allbinary::game::input::form::BuildingRTSFormInput {
    has $.jf_atLeastOneHouseGameNotificationEvent is rw = Any;
    has $.jf_BUILD_BUILDING_RTS_LAYER_EVENT is rw = Any;

    submethod TWEAK() { $jci_BuildingAdvancedRTSFormInput or org::allbinary::game::input::form::BuildingAdvancedRTSFormInput.jclinit; }

    method jclinit() {
        return if $jci_BuildingAdvancedRTSFormInput;
        $jci_BuildingAdvancedRTSFormInput = True;
        org::allbinary::game::input::form::BuildingRTSFormInput.jclinit;
    }

    method initFields_BuildingAdvancedRTSFormInput() {
        $!jf_BUILD_BUILDING_RTS_LAYER_EVENT = JR.c('org::allbinary::game::layer::RTSLayerEvent').new.jinit_RTSLayerEvent_1(JR.c('org::allbinary::game::layer::NullPathFindingLayer').jsget_NULL_PATH_FINDING_LAYER);
        self;
    }
    method jinit_BuildingAdvancedRTSFormInput_2($groupInterface is copy, $isUnitProducer is copy) {
        self.jinit_BuildingRTSFormInput_2($groupInterface, $isUnitProducer);
        self.initFields_BuildingAdvancedRTSFormInput();
        my $basicColorFactory = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0();
        $!jf_atLeastOneHouseGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, 'Build At Least One House First', JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(2), $basicColorFactory.jf_WHITE, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        self;
    }
    method setAllBinaryGameLayerManager_1($allBinaryGameLayerManager is copy) {
        self.org::allbinary::game::input::form::BuildingRTSFormInput::setAllBinaryGameLayerManager_1($allBinaryGameLayerManager);
        my $geographicMapCompositeInterface = $allBinaryGameLayerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        $!jf_atLeastOneHouseGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
    }
    method isPositionBlocked_0() {
        if ((JR.c('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory').getInstance_0().isCellPositionWithDrop_1(self.getSelectedGeographicCellPosition_0()) || JR.c('org::allbinary::game::layer::waypoint::WaypointCellPositionHistory').getInstance_0().isCellPositionWithDrop_1(self.getSelectedGeographicCellPosition_0()))) {
            return True;
        } else {
            return False;
        }
    }
    method isBuildAttemptValid_2($rtsPlayerLayerInterface is copy, $layerInterface is copy) {
        my $advancedRTSPlayerLayerInterface = $rtsPlayerLayerInterface;
        my $advancedPlayerOwnedRTSLayers = $advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers_0();
        my $totalHouses = $advancedPlayerOwnedRTSLayers.getHouseList_0().size_0();
        if ((($totalHouses < 1) && ($layerInterface.getName_0().indexOf_1(' House') < 0))) {
            $rtsPlayerLayerInterface.add_1(JR.c('org::allbinary::media::audio::ErrorSound').getInstance_0());
            if ((!$rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_atLeastOneHouseGameNotificationEvent);
            }
            return False;
        }
        return self.org::allbinary::game::input::form::BuildingRTSFormInput::isBuildAttemptValid_2($rtsPlayerLayerInterface, $layerInterface);
    }
    method add_3($rtsPlayerLayerInterface is copy, $layerManager is copy, $layerInterface is copy) {
        $!jf_BUILD_BUILDING_RTS_LAYER_EVENT.setRtsLayer_1($layerInterface);
        JR.c('org::allbinary::game::layer::building::event::BuildingEventHandler').getInstance_0().fireEvent_1($!jf_BUILD_BUILDING_RTS_LAYER_EVENT);
        if (($rtsPlayerLayerInterface).isLocalPlayer_0()) {
            JR.c('org::allbinary::game::layer::building::event::LocalPlayerBuildingEventHandler').getInstance_0().fireEvent_1($!jf_BUILD_BUILDING_RTS_LAYER_EVENT);
        }
        self.org::allbinary::game::input::form::BuildingRTSFormInput::add_3($rtsPlayerLayerInterface, $layerManager, $layerInterface);
    }
}


JR.register('org::allbinary::game::input::form::BuildingAdvancedRTSFormInput', org::allbinary::game::input::form::BuildingAdvancedRTSFormInput);

