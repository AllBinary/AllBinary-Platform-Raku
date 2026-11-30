# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::PlayerGameInput;
my $jci_RTSPlayerGameInput;

class org::allbinary::game::input::RTSPlayerGameInput is org::allbinary::game::input::PlayerGameInput {
    has $.jf_inputProcessorArray is rw = Any;
    has $.jf_removeInputProcessorArray is rw = Any;
    has $.jf_inputList is rw = Any;
    has $.jf_isSingleKeyProcessing is rw = False;
    has $.jf_gameCanvas is rw = Any;
    has $.jf_motionGestureInputList is rw = Any;
    has $.jf_scrollPlayerGameInput is rw = Any;
    has $.jf_selectedRTSLayerPlayerGameInput is rw = Any;
    has $.jf_towerInfoPaintable is rw = Any;
    has $.jf_rtsPlayerLayerInterface is rw = Any;
    has $.jf_layerPositionFinderInterface is rw = Any;
    has $.jf_selectedRtsFormInput is rw = Any;

    submethod TWEAK() { $jci_RTSPlayerGameInput or org::allbinary::game::input::RTSPlayerGameInput.jclinit; }

    method jclinit() {
        return if $jci_RTSPlayerGameInput;
        $jci_RTSPlayerGameInput = True;
        org::allbinary::game::input::PlayerGameInput.jclinit;
    }

    method initFields_RTSPlayerGameInput() {
        $!jf_inputProcessorArray = JR.newArray(JR.c('org::allbinary::game::input::InputFactory').getInstance_0().jf_MAX, Any);
        $!jf_removeInputProcessorArray = JR.newArray(JR.c('org::allbinary::game::input::InputFactory').getInstance_0().jf_MAX, Any);
        $!jf_isSingleKeyProcessing = (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::InputFeatureFactory').getInstance_0().jf_SINGLE_KEY_REPEAT_PRESS) || JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::InputFeatureFactory').getInstance_0().jf_SINGLE_KEY_PRESS));
        $!jf_motionGestureInputList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_selectedRtsFormInput = JR.c('org::allbinary::game::input::form::NullRTSFormInputFactory').getInstance_0();
        self;
    }
    method jinit_RTSPlayerGameInput_7($gameCanvas is copy, $inputList is copy, $playerInputId is copy, $towerInfoPaintable is copy, $rtsPlayerLayerInterface is copy, $layerPositionFinderInterface is copy, $selectRTSLayerVisitorFactoryInterface is copy) {
        self.jinit_PlayerGameInput_3($inputList, JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0(), $playerInputId);
        self.initFields_RTSPlayerGameInput();
        self.initInputProcessors_0();
        $!jf_gameCanvas = $gameCanvas;
        $!jf_inputList = $inputList;
        $!jf_towerInfoPaintable = $towerInfoPaintable;
        $!jf_rtsPlayerLayerInterface = $rtsPlayerLayerInterface;
        $!jf_selectedRTSLayerPlayerGameInput = JR.c('org::allbinary::game::input::SelectedRTSLayersPlayerGameInput').new.jinit_SelectedRTSLayersPlayerGameInput_5(self.getRTSLayerInfoPaintable_0(), self.getRtsPlayerLayerInterface_0(), $!jf_inputList, $playerInputId, $selectRTSLayerVisitorFactoryInterface);
        if ((!JR.same($!jf_rtsPlayerLayerInterface, JR.c('org::allbinary::game::layer::NullRTSLayer').jsget_NULL_RTS_LAYER))) {
            self.setSelectedRtsFormInput_1($!jf_rtsPlayerLayerInterface.getRTSFormInput_0());
        }
        my $geographicMapCompositeInterface = $!jf_gameCanvas.getLayerManager_0();
        my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        $!jf_scrollPlayerGameInput = JR.c('org::allbinary::game::input::ScrollMapPlayerGameInput').new.jinit_ScrollMapPlayerGameInput_3($geographicMapInterface, $!jf_inputList, $playerInputId);
        $!jf_layerPositionFinderInterface = $layerPositionFinderInterface;
        self;
    }
    method setAllBinaryGameLayerManager_1($allBinaryGameLayerManager is copy) {
        $!jf_selectedRTSLayerPlayerGameInput.setAllBinaryGameLayerManager_1($allBinaryGameLayerManager);
        if ((!JR.same($!jf_selectedRtsFormInput, JR.c('org::allbinary::game::input::form::NullRTSFormInputFactory').getInstance_0()))) {
            $!jf_selectedRtsFormInput.setAllBinaryGameLayerManager_1($allBinaryGameLayerManager);
        }
    }
    method onDisplayChangeEvent_1($displayChangeEvent is copy) {
        {
            self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, 'onDisplayChangeEvent');
            self.getRTSLayerInfoPaintable_0().update_0();
            CATCH { default {
                my $jcaughtN96376 = JR.caught($_);
                if (JR.instanceOf($jcaughtN96376, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN96376;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'onDisplayChangeEvent', $e);
                } else {
                    JR.throw($jcaughtN96376);
                }
            } }
        }
    }
    method left_0() {
        $!jf_rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0().processInputKey_1(JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT);
    }
    method right_0() {
        $!jf_rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0().processInputKey_1(JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT);
    }
    method initInputProcessors_0() {
        $!jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT] = JR.c('org::allbinary::game::input::RTSPlayerLeftGameInputProcessor').new.jinit_RTSPlayerLeftGameInputProcessor_1(self);
        $!jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM0] = $!jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT];
        $!jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT] = JR.c('org::allbinary::game::input::RTSPlayerRightGameInputProcessor').new.jinit_RTSPlayerRightGameInputProcessor_1(self);
        $!jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_POUND] = $!jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT];
        $!jf_removeInputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1] = JR.c('org::allbinary::game::input::RTSPlayerFireGameInputProcessor').new.jinit_RTSPlayerFireGameInputProcessor_1(self);
        $!jf_removeInputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM3] = $!jf_removeInputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1];
        $!jf_removeInputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM3] = $!jf_removeInputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1];
        $!jf_removeInputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT] = $!jf_removeInputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1];
        $!jf_removeInputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT] = $!jf_removeInputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1];
        $!jf_removeInputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM0] = $!jf_removeInputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1];
        $!jf_removeInputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_POUND] = $!jf_removeInputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1];
        JR.c('org::allbinary::game::input::GameInputProcessorUtil').init_1($!jf_inputProcessorArray);
        JR.c('org::allbinary::game::input::GameInputProcessorUtil').init_1($!jf_removeInputProcessorArray);
    }
    method processInput_1($layerManager is copy) {
        {
            self.processMotionInput_1($layerManager);
            my $size = $!jf_inputList.size_0();
            my $key = 0;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $gameKeyEvent = $!jf_inputList.get_1($index);
                $key = $gameKeyEvent.getKey_0();
                self.getScrollPlayerGameInput_0().processInputKey_1($key);
                self.getSelectedBuildingPlayerGameInput_0().processInputKey_1($key);
                $!jf_inputProcessorArray[$key].processEvent_2($layerManager, $gameKeyEvent);
                $!jf_removeInputProcessorArray[$key].processEvent_2($layerManager, $gameKeyEvent);
            }
            }
            if (self.isIsSingleKeyProcessing_0()) {
                self.clear_0();
            } else {
                self.update_0();
            }
            CATCH { default {
                my $jcaughtN97605 = JR.caught($_);
                if (JR.instanceOf($jcaughtN97605, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN97605;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_gameInputStrings.jf_PROCESS_INPUT, $e);
                } else {
                    JR.throw($jcaughtN97605);
                }
            } }
        }
    }
    method processMotionInput_1($layerManager is copy) {
    }
    method select_1($motionGestureEvent is copy) {
        my $point = $motionGestureEvent.getCurrentPoint_0();
        my $geographicMapCompositeInterface = $!jf_gameCanvas.getLayerManager_0();
        my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        my $allBinaryTiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0();
        my $x = JR.i32($point.getX_0() + $allBinaryTiledLayer.getXP_0());
        my $y = JR.i32($point.getY_0() + $allBinaryTiledLayer.getYP_0());
        my $geographicMapCellPosition = $geographicMapInterface.getCellPositionAtXYNoThrow_2($x, $y);
        if ((!JR.same($geographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            JR.c('org::allbinary::media::audio::SecondaryPlayerQueueFactory').getInstance_0().add_1(JR.c('org::allbinary::media::audio::SelectSound').getInstance_0());
            my $layer = $!jf_layerPositionFinderInterface.getLayerInterface_1($geographicMapCellPosition);
            if ((JR.same($layer, JR.c('org::allbinary::layer::AllBinaryLayer').jsget_NULL_ALLBINARY_LAYER))) {
                $layer = JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0();
            } else {
                $geographicMapCellPosition = $geographicMapInterface.getCellPositionAtXY_2($layer.getXP_0(), $layer.getYP_0());
            }
            my $foundRTSLayer = $layer;
            self.setSelectedRTSLayer_2($foundRTSLayer, $geographicMapCellPosition);
        } else {
            my $commonLabels = JR.c('org::allbinary::string::CommonLabels').getInstance_0();
            self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Off Of Map -').append_1($commonLabels.jf_WIDTH_LABEL).appendint_1($allBinaryTiledLayer.getWidth_0()).append_1($commonLabels.jf_HEIGHT_LABEL).appendint_1($allBinaryTiledLayer.getHeight_0()).toString_0(), self, 'select');
        }
    }
    method setSelectedRTSLayer_2($rtsLayer is copy, $geographicMapCellPosition is copy) {
        self.getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1($rtsLayer);
    }
    method paint_1($graphics is copy) {
        my $geographicMapCellPosition = self.getSelectedRtsFormInput_0().getSelectedGeographicCellPosition_0();
        my $geographicMapCompositeInterface = $!jf_gameCanvas.getLayerManager_0();
        my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        my $allBinaryTiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0();
        $graphics.setColor_1(JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_GREEN.intValue_0());
        my $list = self.getSelectedBuildingPlayerGameInput_0().getPaintSelectedRTSLayersList_0();
        my $width = 0;
        my $height = 0;
        if (($list.size_0() > 0)) {
            {
                my $index = JR.i32($list.size_0() - 1);
                loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
                my $rtsLayer = $list.get_1($index);
                $width = $rtsLayer.getWidth_0();
                $height = $rtsLayer.getHeight_0();
                $graphics.drawRect_4(JR.i32($rtsLayer.getXP_0() - $allBinaryTiledLayer.getXP_0()), JR.i32($rtsLayer.getYP_0() - $allBinaryTiledLayer.getYP_0()), $width, $height);
            }
            }
        } elsif ((!JR.same($geographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            my $point = $geographicMapCellPosition.getPoint_0();
            $width = $allBinaryTiledLayer.getCellWidth_0();
            $height = $allBinaryTiledLayer.getCellHeight_0();
            $graphics.drawRect_4(JR.i32($point.getX_0() - $allBinaryTiledLayer.getXP_0()), JR.i32($point.getY_0() - $allBinaryTiledLayer.getYP_0()), $width, $height);
        }
    }
    method updatePaintable_0() {
    }
    method getSelectedBuildingPlayerGameInput_0() {
        return $!jf_selectedRTSLayerPlayerGameInput;
    }
    method getSelectedRtsFormInput_0() {
        return $!jf_selectedRtsFormInput;
    }
    method setSelectedRtsFormInput_1($selectedRtsFormInput is copy) {
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('RTSFormInput: ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($selectedRtsFormInput)).toString_0(), self, 'setSelectedRtsFormInput');
        $!jf_selectedRtsFormInput = $selectedRtsFormInput;
    }
    method getRtsPlayerLayerInterface_0() {
        return $!jf_rtsPlayerLayerInterface;
    }
    method getRTSLayerInfoPaintable_0() {
        return $!jf_towerInfoPaintable;
    }
    method getMotionGestureInputList_0() {
        return $!jf_motionGestureInputList;
    }
    method getGameCanvas_0() {
        return $!jf_gameCanvas;
    }
    method isIsSingleKeyProcessing_0() {
        return $!jf_isSingleKeyProcessing;
    }
    method getScrollPlayerGameInput_0() {
        return $!jf_scrollPlayerGameInput;
    }
}


JR.register('org::allbinary::game::input::RTSPlayerGameInput', org::allbinary::game::input::RTSPlayerGameInput);

