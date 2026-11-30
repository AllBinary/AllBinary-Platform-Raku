# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::InitUpdatePaintable;
my $jci_RTSLayerInfoPaintable;

class org::allbinary::game::layer::RTSLayerInfoPaintable is org::allbinary::graphics::paint::InitUpdatePaintable {
    has $.jf_initUpdatePaintable is rw = Any;

    submethod TWEAK() { $jci_RTSLayerInfoPaintable or org::allbinary::game::layer::RTSLayerInfoPaintable.jclinit; }

    method jclinit() {
        return if $jci_RTSLayerInfoPaintable;
        $jci_RTSLayerInfoPaintable = True;
        org::allbinary::graphics::paint::InitUpdatePaintable.jclinit;
    }

    method initFields_RTSLayerInfoPaintable() {
        $!jf_initUpdatePaintable = JR.c('org::allbinary::graphics::paint::NullInitUpdatePaintable').getInstance_0();
        self;
    }
    method jinit_RTSLayerInfoPaintable_0() {
        self.jinit_InitUpdatePaintable_0();
        self.initFields_RTSLayerInfoPaintable();
        self;
    }
    method update_0() {
        $!jf_initUpdatePaintable.update_0();
    }
    method paint_1($graphics is copy) {
        $!jf_initUpdatePaintable.paint_1($graphics);
    }
    method updateRTSLayerInfoInit_1($hudPaintable is copy) {
        $!jf_initUpdatePaintable = $hudPaintable;
    }
    method updateRTSLayerInfoSelection_1($hudPaintable is copy) {
        $hudPaintable.updateSelectionInfo_0();
        $!jf_initUpdatePaintable = $hudPaintable;
    }
}


JR.register('org::allbinary::game::layer::RTSLayerInfoPaintable', org::allbinary::game::layer::RTSLayerInfoPaintable);

