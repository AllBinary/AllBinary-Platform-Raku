# Generated Code Do Not Modify
# package org.allbinary.game.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::paint::ColorFillPaintable;
my $jci_OverScanColorFillPaintable;

class org::allbinary::game::paint::OverScanColorFillPaintable is org::allbinary::game::paint::ColorFillPaintable {

    submethod TWEAK() { $jci_OverScanColorFillPaintable or org::allbinary::game::paint::OverScanColorFillPaintable.jclinit; }

    method jclinit() {
        return if $jci_OverScanColorFillPaintable;
        $jci_OverScanColorFillPaintable = True;
        org::allbinary::game::paint::ColorFillPaintable.jclinit;
    }

    method initFields_OverScanColorFillPaintable() {
        self;
    }
    method jinit_OverScanColorFillPaintable_1($basicColor is copy) {
        self.jinit_ColorFillPaintable_1($basicColor);
        self.initFields_OverScanColorFillPaintable();
        self;
    }
    method paint_1($graphics is copy) {
        $graphics.setColor_1(self.jf_colorP);
        $graphics.fillRect_4(JR.i32(-$graphics.getClipX_0()), JR.i32(-$graphics.getClipY_0()), JR.i32(self.jf_displayInfoSingleton.getLastWidth_0() + (JR.i32($graphics.getClipX_0() * 2))), JR.i32(self.jf_displayInfoSingleton.getLastHeight_0() + (JR.i32($graphics.getClipY_0() * 2))));
    }
}


JR.register('org::allbinary::game::paint::OverScanColorFillPaintable', org::allbinary::game::paint::OverScanColorFillPaintable);

