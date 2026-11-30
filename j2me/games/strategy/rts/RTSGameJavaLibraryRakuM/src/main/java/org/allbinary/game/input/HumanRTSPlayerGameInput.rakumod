# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::RTSPlayerGameInput;
need org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener;
my $jci_HumanRTSPlayerGameInput;

class org::allbinary::game::input::HumanRTSPlayerGameInput is org::allbinary::game::input::RTSPlayerGameInput does org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener {
    has $.jf_isDragging is rw = False;
    has $.jf_gameStateFactory is rw = Any;
    has $.jf_rectangleCollisionUtil is rw = Any;
    has $.jf_touchMotionGestureFactory is rw = Any;
    has $.jf_PRESSED is rw = Any;
    has $.jf_RELEASED is rw = Any;
    has $.jf_touchButtonsBuilderFactory is rw = Any;
    has $.jf_notYoursGameNotificationEvent is rw = Any;
    has $.jf_selectedRtsLayer is rw = Any;
    has $.jf_startPoint is rw = Any;
    has $.jf_endPoint is rw = Any;
    has $.jf_POSSIBLE is rw = Any;
    has $.jf_AT is rw = Any;
    has $.jf_METHOD is rw = Any;
    has $.jf_ADDING is rw = Any;
    has $.jf_SPACE is rw = Any;
    has $.jf_multiSelectPaintable is rw = Any;

    submethod TWEAK() { $jci_HumanRTSPlayerGameInput or org::allbinary::game::input::HumanRTSPlayerGameInput.jclinit; }

    method jclinit() {
        return if $jci_HumanRTSPlayerGameInput;
        $jci_HumanRTSPlayerGameInput = True;
        org::allbinary::game::input::RTSPlayerGameInput.jclinit;
    }

    method initFields_HumanRTSPlayerGameInput() {
        $!jf_isDragging = False;
        $!jf_gameStateFactory = JR.c('org::allbinary::game::state::GameStateFactory').getInstance_0();
        $!jf_rectangleCollisionUtil = JR.c('org::allbinary::math::RectangleCollisionUtil').getInstance_0();
        $!jf_touchMotionGestureFactory = JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0();
        $!jf_PRESSED = $!jf_touchMotionGestureFactory.jf_PRESSED;
        $!jf_RELEASED = $!jf_touchMotionGestureFactory.jf_RELEASED;
        $!jf_selectedRtsLayer = JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0();
        $!jf_startPoint = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO;
        $!jf_endPoint = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO;
        $!jf_POSSIBLE = 'Possible: ';
        $!jf_AT = 'At: ';
        $!jf_METHOD = 'makeSelection';
        $!jf_ADDING = 'Adding: ';
        $!jf_SPACE = JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE;
        $!jf_multiSelectPaintable = JR.c('org::allbinary::game::layer::MultiSelectPaintable').new.jinit_MultiSelectPaintable_0();
        self;
    }
    method jinit_HumanRTSPlayerGameInput_8($gameCanvas is copy, $inputList is copy, $playerInputId is copy, $towerInfoPaintable is copy, $rtsPlayerLayerInterface is copy, $layerPositionFinderInterface is copy, $selectRTSLayerVisitorFactoryInterface is copy, $touchButtonsBuilderFactory is copy) {
        self.jinit_RTSPlayerGameInput_7($gameCanvas, $inputList, $playerInputId, $towerInfoPaintable, $rtsPlayerLayerInterface, $layerPositionFinderInterface, $selectRTSLayerVisitorFactoryInterface);
        self.initFields_HumanRTSPlayerGameInput();
        $!jf_touchButtonsBuilderFactory = $touchButtonsBuilderFactory;
        my $basicColorFactory = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0();
        $!jf_notYoursGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_NOT_YOURS, JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(2), $basicColorFactory.jf_PINK, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        JR.c('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler').getInstance_0().addListenerInterface_1(self);
        self;
    }
    method setAllBinaryGameLayerManager_1($allBinaryGameLayerManager is copy) {
        my $geographicMapCompositeInterface = $allBinaryGameLayerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        $!jf_notYoursGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
    }
    method processDraggingMotionInput_1($layerManager is copy) {
        my $motionGestureEvent = self.getMotionGestureInputList_0().get_1(JR.i32(self.getMotionGestureInputList_0().size_0() - 1));
        my $motionGestureInput = $motionGestureEvent.getMotionGesture_0();
        my $rtsFormInput = self.getSelectedRtsFormInput_0();
        if ((JR.same($motionGestureInput, $!jf_PRESSED))) {
            my $point = $motionGestureEvent.getCurrentPoint_0();
            if (self.getRtsPlayerLayerInterface_0().getCurrentScrollSelectionForm_0().isInForm_1($point)) {
                $!jf_isDragging = $rtsFormInput.processSticky_4(self.getSelectedRtsLayer_0(), self.getRtsPlayerLayerInterface_0(), $layerManager, $point);
            }
        } elsif ((JR.same($motionGestureInput, $!jf_RELEASED))) {
            my $point = $motionGestureEvent.getCurrentPoint_0();
            if (self.getRtsPlayerLayerInterface_0().getCurrentScrollSelectionForm_0().isInForm_1($point)) {
                $rtsFormInput.processAtPoint_4(self.getSelectedRtsLayer_0(), self.getRtsPlayerLayerInterface_0(), $layerManager, $point);
            } elsif ($rtsFormInput.isStickyItemSelected_0()) {
                my $previousRtsFormInput = $rtsFormInput;
                self.select_1($motionGestureEvent);
                self.getSelectedBuildingPlayerGameInput_0().selectAllPreselected_0();
                $previousRtsFormInput.processAtPoint_4(self.getSelectedRtsLayer_0(), self.getRtsPlayerLayerInterface_0(), $layerManager, $point);
                self.getSelectedBuildingPlayerGameInput_0().deselectAllPreselected_0();
            } else {
                self.select_1($motionGestureEvent);
            }
            $rtsFormInput.setStickyItemSelected_1(False);
            $rtsFormInput.setSelectedStickyItem_1(JR.c('org::allbinary::graphics::form::item::ABCustomItem').getNullInstance_0());
            $rtsFormInput.setSelectedStickyItemIndex_1(JR.i32(-1));
            return True;
        }
        return False;
    }
    method makeSelection_0() {
        my $rtsLayerList = self.getRtsPlayerLayerInterface_0().getPlayerOwnedRTSLayers_0().jf_rtsLayerList;
        my $rectX1 = $!jf_startPoint.getX_0();
        my $rectY1 = $!jf_startPoint.getY_0();
        my $rectX2 = $!jf_endPoint.getX_0();
        my $rectY2 = $!jf_endPoint.getY_0();
        if (($rectX1 > $rectX2)) {
            $rectX2 = $rectX1;
            $rectX1 = $!jf_endPoint.getX_0();
        }
        if (($rectY1 > $rectY2)) {
            $rectY2 = $rectY1;
            $rectY1 = $!jf_endPoint.getY_0();
        }
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($!jf_AT);
        $stringBuffer.appendint_1($rectX1);
        $stringBuffer.append_1($!jf_SPACE);
        $stringBuffer.appendint_1($rectY1);
        $stringBuffer.append_1($!jf_SPACE);
        $stringBuffer.appendint_1($rectX2);
        $stringBuffer.append_1($!jf_SPACE);
        $stringBuffer.appendint_1($rectY2);
        self.jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_METHOD);
        my $rtsLayer = Any;
        {
            my $index = JR.i32($rtsLayerList.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $rtsLayer = $rtsLayerList.get_1($index);
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            my $viewPosition = $rtsLayer.getViewPosition_0();
            $stringBuffer.append_1($!jf_POSSIBLE);
            $stringBuffer.append_1($rtsLayer.getName_0());
            $stringBuffer.append_1($!jf_SPACE);
            $stringBuffer.append_1($!jf_AT);
            $stringBuffer.appendint_1((JR.i32($viewPosition.getX_0() + $rtsLayer.getHalfWidth_0())));
            $stringBuffer.append_1($!jf_SPACE);
            $stringBuffer.appendint_1((JR.i32($viewPosition.getY_0() + $rtsLayer.getHalfHeight_0())));
            self.jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_METHOD);
            if ($!jf_rectangleCollisionUtil.isInside_6($rectX1, $rectY1, $rectX2, $rectY2, JR.i32($viewPosition.getX_0() + $rtsLayer.getHalfWidth_0()), JR.i32($viewPosition.getY_0() + $rtsLayer.getHalfHeight_0()))) {
                self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_ADDING).append_1($rtsLayer.getName_0()).toString_0(), self, $!jf_METHOD);
                $rtsLayer.select_0();
                self.getSelectedBuildingPlayerGameInput_0().addSelectedRTSLayer_1($rtsLayer);
            }
        }
        }
        my $gameLayer = self.getSelectedBuildingPlayerGameInput_0().getLastSelectedRtsLayer_0();
        if ((!JR.same($gameLayer, JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0()))) {
            my $lastRTSLayer = $gameLayer;
            if ((!JR.same($lastRTSLayer.getScrollSelectionForm_0(), JR.c('org::allbinary::graphics::form::ScrollSelectionForm').getNullScrollSelectionForm_0()))) {
                self.updateForm_2($lastRTSLayer.getScrollSelectionForm_0(), $lastRTSLayer.getRTSFormInput_0());
                self.setSelectedRtsLayer_1($lastRTSLayer);
            }
        }
        self.updatePaintable_0();
    }
    method processSelectionBoxMotionInput_1($layerManager is copy) {
        {
            my $index = JR.i32(self.getMotionGestureInputList_0().size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $motionGestureEvent = self.getMotionGestureInputList_0().get_1($index);
            my $motionGestureInput = $motionGestureEvent.getMotionGesture_0();
            my $point = $motionGestureEvent.getCurrentPoint_0();
            if ((JR.same($motionGestureInput, $!jf_touchMotionGestureFactory.jf_PRESSED))) {
                $!jf_startPoint = $point;
                $!jf_endPoint = $point;
            } elsif ((JR.same($motionGestureInput, $!jf_touchMotionGestureFactory.jf_RELEASED))) {
                $!jf_endPoint = $point;
                self.makeSelection_0();
                $!jf_startPoint = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO;
                $!jf_endPoint = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO;
            } else {
                $!jf_endPoint = $point;
            }
        }
        }
    }
    method processMotionInput_1($layerManager is copy) {
        if ((self.getMotionGestureInputList_0().size_0() > 0)) {
            my $endDrag = self.processDraggingMotionInput_1($layerManager);
            if ((!$!jf_isDragging)) {
                self.processSelectionBoxMotionInput_1($layerManager);
            }
            if ($endDrag) {
                $!jf_isDragging = False;
            }
        }
        self.getMotionGestureInputList_0().clear_0();
    }
    method setSelectedRtsFormInput_1($selectedRtsFormInput is copy) {
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($selectedRtsFormInput)).toString_0(), self, 'setSelectedRtsFormInput');
        self.org::allbinary::game::input::RTSPlayerGameInput::setSelectedRtsFormInput_1($selectedRtsFormInput);
        self.setSelectedRtsLayer_1(JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0());
    }
    method updateFormForLayer_1($rtsLayer is copy) {
        my $scrollSelectionForm = $rtsLayer.getScrollSelectionForm_0();
        if (((!JR.same($scrollSelectionForm, JR.c('org::allbinary::graphics::form::ScrollSelectionForm').getNullScrollSelectionForm_0())) && (JR.same(self.getRtsPlayerLayerInterface_0().getGroupInterface_0()[0], $rtsLayer.getGroupInterface_0()[0])))) {
            self.updateForm_2($scrollSelectionForm, $rtsLayer.getRTSFormInput_0());
            self.getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1(JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0());
            self.setSelectedRtsLayer_1($rtsLayer);
        } else {
            self.getRtsPlayerLayerInterface_0().setCurrentScrollSelectionForm_1(self.getRtsPlayerLayerInterface_0().getBuildingScrollSelectionForm_0());
            self.setSelectedRtsFormInput_1(self.getRtsPlayerLayerInterface_0().getRTSFormInput_0());
            self.getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1(JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0());
        }
    }
    method updateForm_2($scrollSelectionForm is copy, $rtfFormInput is copy) {
        self.getRtsPlayerLayerInterface_0().setCurrentScrollSelectionForm_1($scrollSelectionForm);
        self.setSelectedRtsFormInput_1($rtfFormInput);
    }
    method setSelectedRTSLayer_2($rtSLayer is copy, $geographicMapCellPosition is copy) {
        if (((!JR.same($rtSLayer, JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0())) && (!JR.same(self.getRtsPlayerLayerInterface_0().getGroupInterface_0()[0], $rtSLayer.getGroupInterface_0()[0])))) {
            self.getRtsPlayerLayerInterface_0().add_1(JR.c('org::allbinary::media::audio::ErrorSound').getInstance_0());
            JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_notYoursGameNotificationEvent);
            return;
        }
        my $gameCanvas = self.getGameCanvas_0();
        if ((!JR.same($rtSLayer, JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0()))) {
            self.getRtsPlayerLayerInterface_0().add_1(JR.c('org::allbinary::media::audio::SelectBuildingSound').getInstance_0());
            my $rtsLayer = $rtSLayer;
            $rtsLayer.select_0();
            self.updateFormForLayer_1($rtsLayer);
            if ((JR.same($gameCanvas.getGameState_0(), $!jf_gameStateFactory.jf_PLAYING_GAME_STATE))) {
                if ($rtsLayer.isSelfUpgradeable_0()) {
                    $gameCanvas.updateCurrentTouchInputFactory_1(JR.c('org::allbinary::input::motion::button::RTSTouchButtonsBuilder').new.jinit_RTSTouchButtonsBuilder_0());
                } else {
                    $gameCanvas.updateCurrentTouchInputFactory_1(JR.c('org::allbinary::input::motion::button::NoBuildingSelectedTouchButtonsBuilder').new.jinit_NoBuildingSelectedTouchButtonsBuilder_0());
                }
            } else {
                my $endLevelTouchButtonsBuilder = JR.c('org::allbinary::input::motion::button::EndLevelTouchButtonsBuilder').new.jinit_EndLevelTouchButtonsBuilder_0();
                if ((($!jf_touchButtonsBuilderFactory).defined)) {
                    $endLevelTouchButtonsBuilder.add_1($!jf_touchButtonsBuilderFactory.getInstance_0());
                }
                $gameCanvas.updateCurrentTouchInputFactory_1($endLevelTouchButtonsBuilder);
            }
        } else {
            self.jf_logUtil.putF_3('Set Player Default Form', self, 'setSelectedRTSLayer');
            self.getRtsPlayerLayerInterface_0().setCurrentScrollSelectionForm_1(self.getRtsPlayerLayerInterface_0().getBuildingScrollSelectionForm_0());
            self.setSelectedRtsFormInput_1(self.getRtsPlayerLayerInterface_0().getRTSFormInput_0());
            self.getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1(JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0());
            if ((JR.same($gameCanvas.getGameState_0(), $!jf_gameStateFactory.jf_PLAYING_GAME_STATE))) {
                $gameCanvas.updateCurrentTouchInputFactory_1(JR.c('org::allbinary::input::motion::button::NoBuildingSelectedTouchButtonsBuilder').new.jinit_NoBuildingSelectedTouchButtonsBuilder_0());
            } else {
                my $endLevelNoBuildingSelectedTouchButtonsBuilder = JR.c('org::allbinary::input::motion::button::EndLevelNoBuildingSelectedTouchButtonsBuilder').new.jinit_EndLevelNoBuildingSelectedTouchButtonsBuilder_0();
                if ((($!jf_touchButtonsBuilderFactory).defined)) {
                    $endLevelNoBuildingSelectedTouchButtonsBuilder.add_1($!jf_touchButtonsBuilderFactory.getInstance_0());
                }
                $gameCanvas.updateCurrentTouchInputFactory_1($endLevelNoBuildingSelectedTouchButtonsBuilder);
            }
        }
        self.getSelectedRtsFormInput_0().setSelectedGeographicCellPosition_1($geographicMapCellPosition);
        self.getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1($rtSLayer);
        self.updatePaintable_0();
    }
    method updatePaintable_0() {
        my $list = self.getSelectedBuildingPlayerGameInput_0().getSelectedBasicArrayList_0();
        if (($list.size_0() > 1)) {
            my $geographicMapCompositeInterface = self.getGameCanvas_0();
            my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
            $!jf_multiSelectPaintable.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
            $!jf_multiSelectPaintable.update_1($list);
            self.getRTSLayerInfoPaintable_0().updateRTSLayerInfoSelection_1($!jf_multiSelectPaintable);
        } elsif (($list.size_0() == 1)) {
            my $rtsLayer = $list.get_1(0);
            self.getRTSLayerInfoPaintable_0().updateRTSLayerInfoSelection_1($rtsLayer.createHudPaintable_0());
        } else {
            self.getRTSLayerInfoPaintable_0().updateRTSLayerInfoInit_1(JR.c('org::allbinary::graphics::paint::NullInitUpdatePaintable').getInstance_0());
        }
    }
    method paint_1($graphics is copy) {
        self.org::allbinary::game::input::RTSPlayerGameInput::paint_1($graphics);
        if (((!JR.same($!jf_startPoint, JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO)) && (!JR.same($!jf_endPoint, JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO)))) {
            $graphics.setColor_1(JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_RED.intValue_0());
            my $rectX1 = $!jf_startPoint.getX_0();
            my $rectY1 = $!jf_startPoint.getY_0();
            my $rectX2 = $!jf_endPoint.getX_0();
            my $rectY2 = $!jf_endPoint.getY_0();
            if (($rectX1 > $rectX2)) {
                $rectX2 = $rectX1;
                $rectX1 = $!jf_endPoint.getX_0();
            }
            if (($rectY1 > $rectY2)) {
                $rectY2 = $rectY1;
                $rectY1 = $!jf_endPoint.getY_0();
            }
            $graphics.drawRect_4($rectX1, $rectY1, JR.i32($rectX2 - $rectX1), JR.i32($rectY2 - $rectY1));
        }
    }
    method onMotionGestureEvent_1($motionGestureEvent is copy) {
        self.getMotionGestureInputList_0().add_1($motionGestureEvent);
    }
    method onScrolledMotionGestureEvent_1($motionGestureEvent is copy) {
    }
    method getSelectedRtsLayer_0() {
        return $!jf_selectedRtsLayer;
    }
    method setSelectedRtsLayer_1($selectedRtsLayer is copy) {
        $!jf_selectedRtsLayer = $selectedRtsLayer;
    }
}


JR.register('org::allbinary::game::input::HumanRTSPlayerGameInput', org::allbinary::game::input::HumanRTSPlayerGameInput);

