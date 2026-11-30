# Generated Code Do Not Modify
# package org.allbinary.game.input.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::form::RTSFormInput;
my $jci_UnitRTSFormInput;
my $jsf_UnitRTSFormInput__DECAL_ID = Any;

class org::allbinary::game::input::form::UnitRTSFormInput is org::allbinary::game::input::form::RTSFormInput {
    has $.jf_noMoneyGameNotificationEvent is rw = Any;
    has $.jf_newUnitGameNotificationEvent is rw = Any;

    submethod TWEAK() { $jci_UnitRTSFormInput or org::allbinary::game::input::form::UnitRTSFormInput.jclinit; }

    method jclinit() {
        return if $jci_UnitRTSFormInput;
        $jci_UnitRTSFormInput = True;
        org::allbinary::game::input::form::RTSFormInput.jclinit;
        $jsf_UnitRTSFormInput__DECAL_ID = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(23);
    }
    method jsget_DECAL_ID() is rw { $jci_UnitRTSFormInput or org::allbinary::game::input::form::UnitRTSFormInput.jclinit; $jsf_UnitRTSFormInput__DECAL_ID }

    method initFields_UnitRTSFormInput() {
        self;
    }
    method jinit_UnitRTSFormInput_1($groupInterface is copy) {
        self.jinit_RTSFormInput_1($groupInterface);
        self.initFields_UnitRTSFormInput();
        my $smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
        my $basicColorFactory = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0();
        $!jf_noMoneyGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_NO_MONEY, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.jf_WHITE, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        $!jf_newUnitGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_NEW_UNIT, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.jf_WHITE, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        self.getHashtable_0().put_2(JR.c('org::allbinary::game::layer::waypoint::WorkWaypoint').jsget_ID, $smallIntegerSingletonFactory.getAt_1(50));
        self;
    }
    method setAllBinaryGameLayerManager_1($allBinaryGameLayerManager is copy) {
        self.org::allbinary::game::input::form::RTSFormInput::setAllBinaryGameLayerManager_1($allBinaryGameLayerManager);
        my $geographicMapCompositeInterface = $allBinaryGameLayerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        $!jf_noMoneyGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
        $!jf_newUnitGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
    }
    method processGameSpecific_5($associatedRtsLayer is copy, $rtsPlayerLayerInterface is copy, $layerManager is copy, $item is copy, $itemIndex is copy) {
        self.org::allbinary::game::input::form::RTSFormInput::process_1($layerManager);
        my $associatedRtsLayer2 = $associatedRtsLayer;
        my $geographicMapCellPositionArea = $associatedRtsLayer2.jf_geographicMapCellPositionAreaBase;
        my $geographicMapCellPosition = $geographicMapCellPositionArea.getNextSurroundingGeographicMapCellPosition_0();
        self.getHashtable_0().put_2(JR.c('org::allbinary::layer::Layer').jsget_ID, $associatedRtsLayer);
        self.getHashtable_0().put_2($jsf_UnitRTSFormInput__DECAL_ID, ($rtsPlayerLayerInterface).getDecalBasicColor_0());
        if ((JR.same(self.jf_newUnconstructedRTSLayerInterfaceArray[$itemIndex], JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0()))) {
            self.jf_newUnconstructedRTSLayerInterfaceArray[$itemIndex] = self.getInstance_3($layerManager, $item, $geographicMapCellPosition);
        } else {
            my $selectedCellPoint = $geographicMapCellPosition.getPoint_0();
            my $positionedLayer = self.jf_newUnconstructedRTSLayerInterfaceArray[$itemIndex];
            $positionedLayer.setPosition_3($selectedCellPoint.getX_0(), $selectedCellPoint.getY_0(), $positionedLayer.getZP_0());
            my $geographicMapCompositeInterface = $positionedLayer.jf_allBinaryGameLayerManagerP;
            my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
            $positionedLayer.jf_geographicMapCellPositionAreaBase.update_1($geographicMapInterface);
        }
        my $cellPoint = $geographicMapCellPosition.getMidPoint_0();
        my $rtsLayer = self.jf_newUnconstructedRTSLayerInterfaceArray[$itemIndex];
        $rtsLayer.setPosition_3(JR.i32($cellPoint.getX_0() - $rtsLayer.getHalfWidth_0()), JR.i32($cellPoint.getY_0() - $rtsLayer.getHalfHeight_0()), $rtsLayer.getZP_0());
        self.attemptBuild_5($associatedRtsLayer2, $rtsPlayerLayerInterface, $layerManager, $rtsLayer, $itemIndex);
    }
    method attemptBuild_5($associatedRtsLayer is copy, $rtsPlayerLayerInterface is copy, $layerManager is copy, $layerInterface is copy, $itemIndex is copy) {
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
            $rtsPlayerLayerInterface.add_1(JR.c('org::allbinary::media::audio::BuildingSound').getInstance_0());
            $capital.removeMoney_1($cost);
            JR.c('org::allbinary::game::input::form::AssignWaypointsUtil').getInstance_0().set_2($layerInterface, $associatedRtsLayer);
            $layerManager.appendAt_2($layerInterface, JR.c('org::allbinary::game::input::form::PlayersSingletonFactory').jsget_total);
            my $advancedRTSPlayerLayerInterface = $rtsPlayerLayerInterface;
            my $advancedPlayerOwnedRTSLayers = $advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers_0();
            $advancedPlayerOwnedRTSLayers.addUnit_1($layerInterface);
            if ((!$rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_newUnitGameNotificationEvent);
            }
        } else {
            $rtsPlayerLayerInterface.add_1(JR.c('org::allbinary::media::audio::ErrorSound').getInstance_0());
            if ((!$rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_noMoneyGameNotificationEvent);
            }
        }
    }
}


JR.register('org::allbinary::game::input::form::UnitRTSFormInput', org::allbinary::game::input::form::UnitRTSFormInput);

