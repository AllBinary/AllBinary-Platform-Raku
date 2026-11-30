# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::SelectionHudPaintable;
my $jci_UpgradableRTSLayerHudPaintable;
my $jsf_UpgradableRTSLayerHudPaintable__instance = Any;

class org::allbinary::game::layer::UpgradableRTSLayerHudPaintable is org::allbinary::game::layer::SelectionHudPaintable {
    has $.jf_PERCENT is rw = Any;
    has $.jf_rtsLayer is rw = Any;
    has $.jf_costY is rw = 0;
    has $.jf_costY1 is rw = 0;
    has $.jf_percentCompleteX2 is rw = 0;
    has $.jf_rtsLayerCompositePaintableLateInit is rw = Any;
    has $.jf_charHeight is rw = 0;
    has $.jf_charWidth is rw = 0;
    has $.jf_percentComplete is rw = 0;
    has $.jf_percentCompleteX is rw = 0;
    has $.jf_percentCompleteArray is rw = Any;
    has $.jf_currentTotalDigits is rw = 0;

    submethod TWEAK() { $jci_UpgradableRTSLayerHudPaintable or org::allbinary::game::layer::UpgradableRTSLayerHudPaintable.jclinit; }

    method jclinit() {
        return if $jci_UpgradableRTSLayerHudPaintable;
        $jci_UpgradableRTSLayerHudPaintable = True;
        org::allbinary::game::layer::SelectionHudPaintable.jclinit;
        $jsf_UpgradableRTSLayerHudPaintable__instance = JR.c('org::allbinary::game::layer::UpgradableRTSLayerHudPaintable').new.jinit_UpgradableRTSLayerHudPaintable_0();
    }
    method jsget_instance() is rw { $jci_UpgradableRTSLayerHudPaintable or org::allbinary::game::layer::UpgradableRTSLayerHudPaintable.jclinit; $jsf_UpgradableRTSLayerHudPaintable__instance }

    method initFields_UpgradableRTSLayerHudPaintable() {
        $!jf_PERCENT = '%';
        $!jf_rtsLayer = JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0();
        $!jf_percentCompleteArray = JR.c('org::allbinary::logic::java::character::CharArrayFactory').getInstance_0().getZeroCharArray_0();
        self;
    }
    method getInstance_0() {
        $jci_UpgradableRTSLayerHudPaintable or org::allbinary::game::layer::UpgradableRTSLayerHudPaintable.jclinit;
        return $jsf_UpgradableRTSLayerHudPaintable__instance;
    }
    method jinit_UpgradableRTSLayerHudPaintable_0() {
        self.jinit_SelectionHudPaintable_0();
        self.initFields_UpgradableRTSLayerHudPaintable();
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        self.org::allbinary::game::layer::SelectionHudPaintable::updateMeasurement_1($graphics);
        my $font = $graphics.getFont_0();
        $!jf_charHeight = $font.getHeight_0();
        $!jf_charWidth = JR.c('org::allbinary::graphics::font::MyFontProcessor').defaultCharWidth_1($font);
    }
    method update_0() {
        self.org::allbinary::game::layer::SelectionHudPaintable::update_0();
        my $commonButtons = JR.c('org::allbinary::input::motion::button::CommonButtons').getInstance_0();
        $!jf_costY = (JR.arith('PLUS', self.jf_y, $commonButtons.jf_STANDARD_BUTTON_SIZE));
        $!jf_costY1 = (JR.arith('MINUS', JR.arith('PLUS', self.jf_y, $commonButtons.jf_STANDARD_BUTTON_SIZE), $!jf_charHeight));
        $!jf_percentCompleteX2 = JR.arith('MINUS', JR.arith('PLUS', self.jf_imageX, $commonButtons.jf_STANDARD_BUTTON_SIZE), $!jf_charWidth);
        my $displayInfoSingleton = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        if (($displayInfoSingleton.getLastWidth_0() > 320)) {
            $!jf_rtsLayerCompositePaintableLateInit = JR.c('org::allbinary::game::layer::UpgradableWideRTSLayerPaintable').new.jinit_UpgradableWideRTSLayerPaintable_1(self);
        } else {
            $!jf_rtsLayerCompositePaintableLateInit = JR.c('org::allbinary::game::layer::RTSLayerCompositePaintable').new.jinit_RTSLayerCompositePaintable_1(self);
        }
    }
    method updateSelectionInfo_0() {
        my $rtsLayer = self.getRtsLayer_0();
        $!jf_rtsLayerCompositePaintableLateInit.update_1($rtsLayer);
        self.setAnimationInterface_1($rtsLayer.getVerticleBuildAnimationInterface_0());
        self.setName_1($rtsLayer.getName_0());
    }
    method updateInfo_0() {
        my $rtsLayer = self.getRtsLayer_0();
        $!jf_percentComplete = $rtsLayer.getPercentComplete_0();
        if (($!jf_percentComplete < 10)) {
            $!jf_percentCompleteX = 32;
        } elsif (($!jf_percentComplete < 100)) {
            $!jf_percentCompleteX = 24;
        } else {
            $!jf_percentCompleteX = 16;
        }
        $!jf_percentCompleteArray = self.getPrimitiveLongUtil_0().getCharArray_1($!jf_percentComplete);
        $!jf_currentTotalDigits = self.getPrimitiveLongUtil_0().getCurrentTotalDigits_0();
    }
    method paint_1($graphics is copy) {
        self.org::allbinary::game::layer::SelectionHudPaintable::paint_1($graphics);
        $!jf_rtsLayerCompositePaintableLateInit.paint_1($graphics);
        $graphics.drawChars_6($!jf_percentCompleteArray, 0, $!jf_currentTotalDigits, JR.arith('PLUS', self.jf_imageX, $!jf_percentCompleteX), $!jf_costY, 0);
        $graphics.drawString_4($!jf_PERCENT, $!jf_percentCompleteX2, $!jf_costY, 0);
        self.getAnimationInterface_0().paintXY_3($graphics, self.jf_imageX, self.jf_y);
    }
    method setRtsLayer_1($rtsLayer is copy) {
        $!jf_rtsLayer = $rtsLayer;
    }
    method getRtsLayer_0() {
        return $!jf_rtsLayer;
    }
}


JR.register('org::allbinary::game::layer::UpgradableRTSLayerHudPaintable', org::allbinary::game::layer::UpgradableRTSLayerHudPaintable);

