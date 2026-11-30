# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::RTSLayerCompositePaintable;
my $jci_UpgradableWideRTSLayerPaintable;

class org::allbinary::game::layer::UpgradableWideRTSLayerPaintable is org::allbinary::game::layer::RTSLayerCompositePaintable {
    has $.jf_cost is rw = Any;

    submethod TWEAK() { $jci_UpgradableWideRTSLayerPaintable or org::allbinary::game::layer::UpgradableWideRTSLayerPaintable.jclinit; }

    method jclinit() {
        return if $jci_UpgradableWideRTSLayerPaintable;
        $jci_UpgradableWideRTSLayerPaintable = True;
        org::allbinary::game::layer::RTSLayerCompositePaintable.jclinit;
    }

    method initFields_UpgradableWideRTSLayerPaintable() {
        $!jf_cost = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        self;
    }
    method jinit_UpgradableWideRTSLayerPaintable_1($upgradableRTSLayerHudPaintable is copy) {
        self.jinit_RTSLayerCompositePaintable_1($upgradableRTSLayerHudPaintable);
        self.initFields_UpgradableWideRTSLayerPaintable();
        self;
    }
    method update_1($rtsLayer is copy) {
        self.org::allbinary::game::layer::RTSLayerCompositePaintable::update_1($rtsLayer);
        self.setCost_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.getUpgradeCost_0()).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1(self.getDownGradeCost_0()).toString_0());
    }
    method paint_1($graphics is copy) {
        $graphics.drawString_4(self.getCost_0(), self.jf_upgradableRTSLayerHudPaintable.jf_textX, self.jf_upgradableRTSLayerHudPaintable.jf_costY, 0);
    }
    method setCost_1($cost is copy) {
        $!jf_cost = $cost;
    }
    method getCost_0() {
        return $!jf_cost;
    }
}


JR.register('org::allbinary::game::layer::UpgradableWideRTSLayerPaintable', org::allbinary::game::layer::UpgradableWideRTSLayerPaintable);

