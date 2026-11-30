# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
my $jci_RTSLayerCompositePaintable;

class org::allbinary::game::layer::RTSLayerCompositePaintable is org::allbinary::graphics::paint::Paintable {
    has $.jf_upgradeCost is rw = Any;
    has $.jf_downGradeCost is rw = Any;
    has $.jf_UPGRADE is rw = Any;
    has $.jf_DOWNGRADE is rw = Any;
    has $.jf_upgradableRTSLayerHudPaintable is rw = Any;

    submethod TWEAK() { $jci_RTSLayerCompositePaintable or org::allbinary::game::layer::RTSLayerCompositePaintable.jclinit; }

    method jclinit() {
        return if $jci_RTSLayerCompositePaintable;
        $jci_RTSLayerCompositePaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_RTSLayerCompositePaintable() {
        $!jf_upgradeCost = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_downGradeCost = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_UPGRADE = 'Up: $';
        $!jf_DOWNGRADE = 'Down: $-';
        self;
    }
    method jinit_RTSLayerCompositePaintable_1($upgradableRTSLayerHudPaintable is copy) {
        self.jinit_Paintable_0();
        self.initFields_RTSLayerCompositePaintable();
        $!jf_upgradableRTSLayerHudPaintable = $upgradableRTSLayerHudPaintable;
        self;
    }
    method update_1($rtsLayer is copy) {
        if ($rtsLayer.isUpgradeable_0()) {
            self.setUpgradeCost_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_UPGRADE).appendint_1(JR.d2i($rtsLayer.getUpgradeCost_0())).toString_0());
        } else {
            self.setUpgradeCost_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        }
        if ($rtsLayer.isDowngradeable_0()) {
            self.setDownGradeCost_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_DOWNGRADE).appendint_1($rtsLayer.getDowngradeCost_0()).toString_0());
        } else {
            self.setDownGradeCost_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        }
    }
    method paint_1($graphics is copy) {
        $graphics.drawString_4(self.getDownGradeCost_0(), $!jf_upgradableRTSLayerHudPaintable.jf_textX, $!jf_upgradableRTSLayerHudPaintable.jf_costY1, 0);
        $graphics.drawString_4(self.getUpgradeCost_0(), $!jf_upgradableRTSLayerHudPaintable.jf_textX, $!jf_upgradableRTSLayerHudPaintable.jf_costY, 0);
    }
    method setUpgradeCost_1($upgradeCost is copy) {
        $!jf_upgradeCost = $upgradeCost;
    }
    method getUpgradeCost_0() {
        return $!jf_upgradeCost;
    }
    method setDownGradeCost_1($downGradeCost is copy) {
        $!jf_downGradeCost = $downGradeCost;
    }
    method getDownGradeCost_0() {
        return $!jf_downGradeCost;
    }
}


JR.register('org::allbinary::game::layer::RTSLayerCompositePaintable', org::allbinary::game::layer::RTSLayerCompositePaintable);

