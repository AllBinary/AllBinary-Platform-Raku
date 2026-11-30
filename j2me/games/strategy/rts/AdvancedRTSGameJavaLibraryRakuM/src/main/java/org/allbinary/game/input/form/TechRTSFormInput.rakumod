# Generated Code Do Not Modify
# package org.allbinary.game.input.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::form::RTSFormInput;
my $jci_TechRTSFormInput;

class org::allbinary::game::input::form::TechRTSFormInput is org::allbinary::game::input::form::RTSFormInput {
    has $.jf_EVENT is rw = Any;
    has $.jf_noMoneyGameNotificationEvent is rw = Any;

    submethod TWEAK() { $jci_TechRTSFormInput or org::allbinary::game::input::form::TechRTSFormInput.jclinit; }

    method jclinit() {
        return if $jci_TechRTSFormInput;
        $jci_TechRTSFormInput = True;
        org::allbinary::game::input::form::RTSFormInput.jclinit;
    }

    method initFields_TechRTSFormInput() {
        $!jf_EVENT = JR.c('org::allbinary::logic::util::event::AllBinaryEventObject').new.jinit_AllBinaryEventObject_1(self);
        self;
    }
    method jinit_TechRTSFormInput_1($groupInterface is copy) {
        self.jinit_RTSFormInput_1($groupInterface);
        self.initFields_TechRTSFormInput();
        my $basicColorFactory = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0();
        $!jf_noMoneyGameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_NO_MONEY, JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(2), $basicColorFactory.jf_WHITE, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        self;
    }
    method setAllBinaryGameLayerManager_1($allBinaryGameLayerManager is copy) {
        self.org::allbinary::game::input::form::RTSFormInput::setAllBinaryGameLayerManager_1($allBinaryGameLayerManager);
        my $geographicMapCompositeInterface = $allBinaryGameLayerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        $!jf_noMoneyGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0());
    }
    method processGameSpecific_5($associatedRtsLayer is copy, $rtsPlayerLayerInterface is copy, $layerManager is copy, $item is copy, $itemIndex is copy) {
        self.org::allbinary::game::input::form::RTSFormInput::process_1($layerManager);
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $technologyRTSInterfaceImageItem = $item;
        my $rtsInterface = $technologyRTSInterfaceImageItem.getRtsInterface_0();
        self.jf_logUtil.putF_3($stringMaker.append_1('isUpgradeable: ').appendboolean_1($rtsInterface.isUpgradeable_0()).toString_0(), self, $commonStrings.jf_PROCESS);
        if ($rtsInterface.isUpgradeable_0()) {
            my $cost = $rtsInterface.getUpgradeCost_0();
            my $capital = $rtsPlayerLayerInterface.getCapital_0();
            $stringMaker.delete_2(0, $stringMaker.length_0());
            self.jf_logUtil.putF_3($stringMaker.appendint_1($cost).append_1('<=').appendint_1($capital.getTotalMoney_0()).toString_0(), self, $commonStrings.jf_PROCESS);
            if (($cost <= $capital.getTotalMoney_0())) {
                $rtsPlayerLayerInterface.add_1(JR.c('org::allbinary::media::audio::BuildingSound').getInstance_0());
                $capital.removeMoney_1($cost);
                $rtsInterface.upgrade_0();
                $technologyRTSInterfaceImageItem.update_0();
                JR.c('org::allbinary::game::rts::technology::event::TechEventHandler').getInstance_0().fireEvent_1($!jf_EVENT);
            } else {
                $rtsPlayerLayerInterface.add_1(JR.c('org::allbinary::media::audio::ErrorSound').getInstance_0());
                if ((!$rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                    JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_noMoneyGameNotificationEvent);
                }
            }
        }
    }
}


JR.register('org::allbinary::game::input::form::TechRTSFormInput', org::allbinary::game::input::form::TechRTSFormInput);

