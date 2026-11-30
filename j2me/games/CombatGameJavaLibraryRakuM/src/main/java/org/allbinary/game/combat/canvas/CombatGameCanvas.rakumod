# Generated Code Do Not Modify
# package org.allbinary.game.combat.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::AllBinaryGameCanvas;
my $jci_CombatGameCanvas;
my $jsf_CombatGameCanvas__basicLayerProcessor = Any;

class org::allbinary::game::combat::canvas::CombatGameCanvas is org::allbinary::game::displayable::canvas::AllBinaryGameCanvas {

    submethod TWEAK() { $jci_CombatGameCanvas or org::allbinary::game::combat::canvas::CombatGameCanvas.jclinit; }

    method jclinit() {
        return if $jci_CombatGameCanvas;
        $jci_CombatGameCanvas = True;
        org::allbinary::game::displayable::canvas::AllBinaryGameCanvas.jclinit;
        $jsf_CombatGameCanvas__basicLayerProcessor = JR.newArray(0, Any);
    }
    method jsget_basicLayerProcessor() is rw { $jci_CombatGameCanvas or org::allbinary::game::combat::canvas::CombatGameCanvas.jclinit; $jsf_CombatGameCanvas__basicLayerProcessor }

    method initFields_CombatGameCanvas() {
        self;
    }
    method jinit_CombatGameCanvas_5($cmdListener is copy, $gameLayerManager is copy, $highScoresFactoryInterface is copy, $gameInitializationInterfaceFactoryInterface is copy, $buffered is copy) {
        self.jinit_AllBinaryGameCanvas_5($cmdListener, $gameLayerManager, $highScoresFactoryInterface, $gameInitializationInterfaceFactoryInterface, $buffered);
        self.initFields_CombatGameCanvas();
        self;
    }
    method CombatGameCanvas_init_0() {
        JR.c('org::allbinary::game::combat::destroy::event::DestroyEventCircularStaticPool').getInstance_0().init_1(self);
        JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0().addNormalPortion_2(50, 'Destroy Events');
    }
    method initApp_1($abeClientInformation is copy) {
        self.CombatGameCanvas_init_0();
        self.org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::initApp_1($abeClientInformation);
    }
    method initConfigurablePortion_1($portion is copy) {
        JR.c('org::allbinary::game::combat::destroy::DestroyedLayerProcessor').init_0();
        JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0().addNormalPortion_2($portion, 'Basic Processors');
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        my $gameFeatureFactory = JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').getInstance_0();
        if (($features.isFeature_1($gameFeatureFactory.jf_DROPPED_ITEMS) && $features.isFeature_1($gameFeatureFactory.jf_DROPPED_ITEMS_FROM_DEATH))) {
            $jsf_CombatGameCanvas__basicLayerProcessor = JR.newArray(2, Any);
            $jsf_CombatGameCanvas__basicLayerProcessor[0] = JR.c('org::allbinary::game::combat::destroy::DestroyedLayerProcessor').getInstance_0();
            $jsf_CombatGameCanvas__basicLayerProcessor[1] = JR.c('org::allbinary::game::layer::drop::DropLayerProcessor').getInstance_0();
        } else {
            $jsf_CombatGameCanvas__basicLayerProcessor = JR.newArray(1, Any);
            $jsf_CombatGameCanvas__basicLayerProcessor[0] = JR.c('org::allbinary::game::combat::destroy::DestroyedLayerProcessor').getInstance_0();
        }
    }
    method processPlayingGame_0() {
        self.org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::processPlayingGame_0();
        {
            my $index = $jsf_CombatGameCanvas__basicLayerProcessor.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $jsf_CombatGameCanvas__basicLayerProcessor[$index].process_1(self.jf_gameLayerManager);
        }
        }
    }
    method cleanupGame_0() {
        self.org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::cleanupGame_0();
        {
            my $index = $jsf_CombatGameCanvas__basicLayerProcessor.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $jsf_CombatGameCanvas__basicLayerProcessor[$index].getList_0().clear_0();
        }
        }
        JR.c('org::allbinary::game::layer::identification::GroupLayerManagerListener').getInstance_0().clear_0();
        JR.c('org::allbinary::game::layer::identification::GroupLayerManagerListener').getInstance_0().log_0();
        JR.c('org::allbinary::game::combat::destroy::event::DestroyedEventHandler').getInstance_0().removeAllListeners_0();
        self.cleanupManager_0();
    }
    method cleanupManager_0() {
        self.jf_gameLayerManager.cleanup_0();
    }
}


JR.register('org::allbinary::game::combat::canvas::CombatGameCanvas', org::allbinary::game::combat::canvas::CombatGameCanvas);

