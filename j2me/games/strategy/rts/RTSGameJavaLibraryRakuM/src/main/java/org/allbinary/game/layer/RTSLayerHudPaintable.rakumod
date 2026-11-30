# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::SelectionHudPaintable;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_RTSLayerHudPaintable;
my $jsf_RTSLayerHudPaintable__instance = Any;

class org::allbinary::game::layer::RTSLayerHudPaintable is org::allbinary::game::layer::SelectionHudPaintable does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_weaponProperties is rw = Any;
    has $.jf_rtsLayer is rw = Any;
    has $.jf_costY is rw = 0;
    has $.jf_costY1 is rw = 0;
    has $.jf_fontHeight is rw = 0;

    submethod TWEAK() { $jci_RTSLayerHudPaintable or org::allbinary::game::layer::RTSLayerHudPaintable.jclinit; }

    method jclinit() {
        return if $jci_RTSLayerHudPaintable;
        $jci_RTSLayerHudPaintable = True;
        org::allbinary::game::layer::SelectionHudPaintable.jclinit;
        $jsf_RTSLayerHudPaintable__instance = JR.c('org::allbinary::game::layer::RTSLayerHudPaintable').new.jinit_RTSLayerHudPaintable_0();
    }
    method jsget_instance() is rw { $jci_RTSLayerHudPaintable or org::allbinary::game::layer::RTSLayerHudPaintable.jclinit; $jsf_RTSLayerHudPaintable__instance }

    method initFields_RTSLayerHudPaintable() {
        $!jf_weaponProperties = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().getArrayInstance_0();
        $!jf_rtsLayer = JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_RTSLayerHudPaintable or org::allbinary::game::layer::RTSLayerHudPaintable.jclinit;
        return $jsf_RTSLayerHudPaintable__instance;
    }
    method jinit_RTSLayerHudPaintable_0() {
        self.jinit_SelectionHudPaintable_0();
        self.initFields_RTSLayerHudPaintable();
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        self.org::allbinary::game::layer::SelectionHudPaintable::updateMeasurement_1($graphics);
        my $font = $graphics.getFont_0();
        $!jf_fontHeight = $font.getHeight_0();
        $!jf_costY1 = (JR.arith('PLUS', self.jf_y, (JR.i32((JR.i32($!jf_weaponProperties.elems + 1)) * $!jf_fontHeight))));
        if ((!JR.c('org::allbinary::AndroidUtil').isAndroid_0())) {
            $!jf_costY = $!jf_costY1;
        } else {
            $!jf_costY = (JR.arith('PLUS', self.jf_y, (JR.i32((JR.i32($!jf_weaponProperties.elems + 2)) * $!jf_fontHeight))));
        }
    }
    method updateSelectionInfo_0() {
        self.setName_1(self.getRtsLayer_0().getName_0());
        my $partInterface = self.getRtsLayer_0().getPartInterfaceArray_0()[0];
        $!jf_weaponProperties = $partInterface.getWeaponProperties_0().toStringArray_0();
        self.jf_myFontProcessor = self.jf_updateMyFontProcessor;
    }
    method paint_1($graphics is copy) {
        self.org::allbinary::game::layer::SelectionHudPaintable::paint_1($graphics);
        my $size = $!jf_weaponProperties.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $graphics.drawString_4($!jf_weaponProperties[$index], self.jf_textX, JR.arith('PLUS', self.jf_y, (JR.i32((JR.i32($index + 1)) * $!jf_fontHeight))), 0);
        }
        }
    }
    method setRtsLayer_1($rtsLayer is copy) {
        $!jf_rtsLayer = $rtsLayer;
    }
    method getRtsLayer_0() {
        return $!jf_rtsLayer;
    }
}


JR.register('org::allbinary::game::layer::RTSLayerHudPaintable', org::allbinary::game::layer::RTSLayerHudPaintable);

