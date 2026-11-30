# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::PlayerGameInput;
my $jci_SelectedRTSLayersPlayerGameInput;

class org::allbinary::game::input::SelectedRTSLayersPlayerGameInput is org::allbinary::game::input::PlayerGameInput {
    has $.jf_inputProcessorArray is rw = Any;
    has $.jf_list is rw = Any;
    has $.jf_isSingleKeyProcessing is rw = False;
    has $.jf_selectedRTSLayersList is rw = Any;
    has $.jf_preSelectedRTSLayersList is rw = Any;
    has $.jf_paintSelectedRTSLayersList is rw = Any;
    has $.jf_rtsPlayerLayerInterface is rw = Any;
    has $.jf_selectRTSLayerVisitorInterface is rw = Any;
    has $.jf_upgradeGameNotificationEvent is rw = Any;
    has $.jf_noMoneyGameNotificationEvent is rw = Any;
    has $.jf_downgradeGameNotificationEvent is rw = Any;

    submethod TWEAK() { $jci_SelectedRTSLayersPlayerGameInput or org::allbinary::game::input::SelectedRTSLayersPlayerGameInput.jclinit; }

    method jclinit() {
        return if $jci_SelectedRTSLayersPlayerGameInput;
        $jci_SelectedRTSLayersPlayerGameInput = True;
        org::allbinary::game::input::PlayerGameInput.jclinit;
    }

    method initFields_SelectedRTSLayersPlayerGameInput() {
        $!jf_inputProcessorArray = JR.newArray(JR.c('org::allbinary::game::input::InputFactory').getInstance_0().jf_MAX, Any);
        $!jf_isSingleKeyProcessing = (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::InputFeatureFactory').getInstance_0().jf_SINGLE_KEY_REPEAT_PRESS) || JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::InputFeatureFactory').getInstance_0().jf_SINGLE_KEY_PRESS));
        $!jf_selectedRTSLayersList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_preSelectedRTSLayersList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_paintSelectedRTSLayersList = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
        self;
    }
    method jinit_SelectedRTSLayersPlayerGameInput_5($towerInfoPaintable is copy, $rtsPlayerLayerInterface is copy, $list is copy, $playerInputId is copy, $selectRTSLayerVisitorFactoryInterface is copy) {
        self.jinit_PlayerGameInput_3($list, JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0(), $playerInputId);
        self.initFields_SelectedRTSLayersPlayerGameInput();
        self.initInputProcessors_0();
        $!jf_rtsPlayerLayerInterface = $rtsPlayerLayerInterface;
        $!jf_list = $list;
        $!jf_selectRTSLayerVisitorInterface = $selectRTSLayerVisitorFactoryInterface.create_1(self);
        my $smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
        my $basicColorFactory = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0();
        $!jf_upgradeGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_UPGRADE, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.jf_PINK, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        $!jf_noMoneyGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_NO_MONEY, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.jf_PINK, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        $!jf_downgradeGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_DOWNGRADE, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.jf_PINK, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        self;
    }
    method setAllBinaryGameLayerManager_1($allBinaryGameLayerManager is copy) {
        my $geographicMapCompositeInterface = $allBinaryGameLayerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        $!jf_upgradeGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
        $!jf_noMoneyGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
        $!jf_downgradeGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
    }
    method isSelected_1($rtsLayer is copy) {
        if ($!jf_selectedRTSLayersList.contains_1($rtsLayer)) {
            return True;
        } else {
            return False;
        }
    }
    method upgrade_0() {
        my $anyChanged = False;
        {
            my $index = JR.i32($!jf_selectedRTSLayersList.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $rtsLayer = $!jf_selectedRTSLayersList.get_1($index);
            if ($rtsLayer.isUpgradeable_0()) {
                my $capital = $!jf_rtsPlayerLayerInterface.getCapital_0();
                my $upgradeCost = $rtsLayer.getUpgradeCost_0();
                if (($upgradeCost <= $capital.getTotalMoney_0())) {
                    $anyChanged = True;
                    $!jf_rtsPlayerLayerInterface.add_1(JR.c('org::allbinary::media::audio::UpgradeSound').getInstance_0());
                    $rtsLayer.upgrade_0();
                    $capital.removeMoney_1($upgradeCost);
                    if ((!$!jf_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                        JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_upgradeGameNotificationEvent);
                    }
                } else {
                    $!jf_rtsPlayerLayerInterface.add_1(JR.c('org::allbinary::media::audio::ErrorSound').getInstance_0());
                    if ((!$!jf_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                        JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_noMoneyGameNotificationEvent);
                    }
                }
            }
        }
        }
        if ($anyChanged) {
            my $rtsPlayerGameInput = ($!jf_rtsPlayerLayerInterface.getPlayerGameInput_0());
            $rtsPlayerGameInput.updatePaintable_0();
        }
    }
    method downgrade_0() {
        my $anyChanged = False;
        {
            my $index = $!jf_selectedRTSLayersList.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            my $rtsLayer = $!jf_selectedRTSLayersList.get_1($index);
            if ($rtsLayer.isDowngradeable_0()) {
                $anyChanged = True;
                $!jf_rtsPlayerLayerInterface.add_1(JR.c('org::allbinary::media::audio::DowngradeSound').getInstance_0());
                my $downgradeCost = $rtsLayer.getDowngradeCost_0();
                $rtsLayer.downgrade_0();
                my $capital = $!jf_rtsPlayerLayerInterface.getCapital_0();
                $capital.addMoney_1($downgradeCost);
                if ((!$!jf_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                    JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_downgradeGameNotificationEvent);
                }
            }
        }
        }
        if ($anyChanged) {
            my $rtsPlayerGameInput = ($!jf_rtsPlayerLayerInterface.getPlayerGameInput_0());
            $rtsPlayerGameInput.updatePaintable_0();
        }
    }
    method initInputProcessors_0() {
        $!jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1] = JR.c('org::allbinary::game::input::SelectedRTSLayersPlayerUpgradeGameInputProcessor').new.jinit_SelectedRTSLayersPlayerUpgradeGameInputProcessor_1(self);
        $!jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM3] = JR.c('org::allbinary::game::input::SelectedRTSLayersPlayerDowngradeGameInputProcessor').new.jinit_SelectedRTSLayersPlayerDowngradeGameInputProcessor_1(self);
        JR.c('org::allbinary::game::input::GameInputProcessorUtil').init_1($!jf_inputProcessorArray);
    }
    method processInputKey_1($key is copy) {
        if ((($!jf_selectedRTSLayersList).defined)) {
            $!jf_inputProcessorArray[$key].processEvent_2(JR.c('org::allbinary::game::layer::AllBinaryGameLayerManager').getNullInstance_0(), JR.c('org::allbinary::game::input::event::GameKeyEvent').jsget_NONE);
        }
    }
    method processInput_1($layerManager is copy) {
        {
            my $size = $!jf_list.size_0();
            my $key = 0;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $gameKeyEvent = $!jf_list.get_1($index);
                $key = $gameKeyEvent.getKey_0();
                self.processInputKey_1($key);
            }
            }
            if ($!jf_isSingleKeyProcessing) {
                self.clear_0();
            } else {
                self.update_0();
            }
            CATCH { default {
                my $jcaughtN92521 = JR.caught($_);
                if (JR.instanceOf($jcaughtN92521, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN92521;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_gameInputStrings.jf_PROCESS_INPUT, $e);
                } else {
                    JR.throw($jcaughtN92521);
                }
            } }
        }
    }
    method getSelectedBasicArrayList_0() {
        return $!jf_selectedRTSLayersList;
    }
    method addSelectedRTSLayer_1($selectedLayer is copy) {
        $!jf_paintSelectedRTSLayersList = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
        if ((JR.same($selectedLayer, JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0()))) {
            self.deselectAll_0();
            $!jf_selectedRTSLayersList.clear_0();
        } else {
            if ((!$!jf_selectedRTSLayersList.contains_1($selectedLayer))) {
                $!jf_selectedRTSLayersList.add_1($selectedLayer);
            }
        }
        $!jf_paintSelectedRTSLayersList = $!jf_selectedRTSLayersList;
    }
    method setSelectedRTSLayer_1($selectedLayer is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('Selected Layer: ');
        if ((($selectedLayer).defined)) {
            $stringBuffer.append_1($selectedLayer.getName_0());
        }
        self.jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'setSelectedRTSLayer');
        $!jf_paintSelectedRTSLayersList = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
        $!jf_selectRTSLayerVisitorInterface.visit_1($selectedLayer);
        self.deselectAll_0();
        if (($!jf_selectedRTSLayersList.size_0() > 0)) {
            self.getPreSelectedRTSLayersList_0().clear_0();
            my $tempList = self.getPreSelectedRTSLayersList_0();
            $!jf_preSelectedRTSLayersList = $!jf_selectedRTSLayersList;
            $!jf_selectedRTSLayersList = $tempList;
            self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Preselected: ').append_1($!jf_preSelectedRTSLayersList.toString_0()).toString_0(), self, 'setSelectedRTSLayer');
        }
        if ((!JR.same($selectedLayer, JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0()))) {
            $!jf_selectedRTSLayersList.add_1($selectedLayer);
        }
        $!jf_paintSelectedRTSLayersList = $!jf_selectedRTSLayersList;
    }
    method getLastSelectedRtsLayer_0() {
        if (self.isAnyRTSLayerSelected_0()) {
            return $!jf_selectedRTSLayersList.get_1(JR.i32($!jf_selectedRTSLayersList.size_0() - 1));
        } else {
            return JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0();
        }
    }
    method selectAllPreselected_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('Select all Preselected: ');
        $stringBuffer.append_1($!jf_preSelectedRTSLayersList.toString_0());
        self.jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selectAllPreselected');
        {
            my $index = JR.i32($!jf_preSelectedRTSLayersList.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $rtsLayer = $!jf_preSelectedRTSLayersList.get_1($index);
            $rtsLayer.select_0();
        }
        }
    }
    method deselectAllPreselected_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('Deselect all Preselected: ');
        $stringBuffer.append_1($!jf_preSelectedRTSLayersList.toString_0());
        self.jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'deselectAllPreselected');
        {
            my $index = JR.i32($!jf_preSelectedRTSLayersList.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $rtsLayer = $!jf_preSelectedRTSLayersList.get_1($index);
            $rtsLayer.deselect_0();
        }
        }
        $!jf_preSelectedRTSLayersList.clear_0();
    }
    method deselectAll_0() {
        {
            my $index = JR.i32($!jf_selectedRTSLayersList.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $rtsLayer = $!jf_selectedRTSLayersList.get_1($index);
            $rtsLayer.deselect_0();
        }
        }
    }
    method isAnyRTSLayerSelected_0() {
        if (($!jf_selectedRTSLayersList.size_0() == 0)) {
            return False;
        }
        return True;
    }
    method getPaintSelectedRTSLayersList_0() {
        return $!jf_paintSelectedRTSLayersList;
    }
    method getPreSelectedRTSLayersList_0() {
        return $!jf_preSelectedRTSLayersList;
    }
}


JR.register('org::allbinary::game::input::SelectedRTSLayersPlayerGameInput', org::allbinary::game::input::SelectedRTSLayersPlayerGameInput);

