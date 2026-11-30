# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::SelectionHudPaintable;
my $jci_WaypointInfoHudPaintable;

class org::allbinary::game::layer::waypoint::WaypointInfoHudPaintable is org::allbinary::game::layer::SelectionHudPaintable {
    has $.jf_keyvalueDrawString is rw = Any;
    has $.jf_rtsLayerP is rw = Any;
    has $.jf_textLine2Y is rw = 0;

    submethod TWEAK() { $jci_WaypointInfoHudPaintable or org::allbinary::game::layer::waypoint::WaypointInfoHudPaintable.jclinit; }

    method jclinit() {
        return if $jci_WaypointInfoHudPaintable;
        $jci_WaypointInfoHudPaintable = True;
        org::allbinary::game::layer::SelectionHudPaintable.jclinit;
    }

    method initFields_WaypointInfoHudPaintable() {
        $!jf_rtsLayerP = JR.c('org::allbinary::game::layer::NullPathFindingLayer').jsget_NULL_PATH_FINDING_LAYER;
        self;
    }
    method jinit_WaypointInfoHudPaintable_0() {
        self.jinit_SelectionHudPaintable_0();
        self.initFields_WaypointInfoHudPaintable();
        $!jf_keyvalueDrawString = JR.c('org::allbinary::graphics::draw::KeyValueDrawString').new.jinit_KeyValueDrawString_2('Owner: ', self.jf_textX);
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        self.org::allbinary::game::layer::SelectionHudPaintable::updateMeasurement_1($graphics);
        my $font = $graphics.getFont_0();
        $!jf_textLine2Y = (JR.arith('PLUS', self.jf_y, $font.getHeight_0()));
    }
    method updateSelectionInfo_0() {
        my $rtsLayer = $!jf_rtsLayerP;
        self.setName_1($rtsLayer.getName_0());
        self.setAnimationInterface_1($rtsLayer.getVerticleBuildAnimationInterface_0());
        $!jf_keyvalueDrawString.update_1($rtsLayer.getParentLayer_0().getName_0());
    }
    method setRtsLayer_1($rtsLayer is copy) {
        $!jf_rtsLayerP = $rtsLayer;
    }
    method getRtsLayer_0() {
        return $!jf_rtsLayerP;
    }
    method paint_1($graphics is copy) {
        self.org::allbinary::game::layer::SelectionHudPaintable::paint_1($graphics);
        $!jf_keyvalueDrawString.paint_2($graphics, $!jf_textLine2Y);
        self.getAnimationInterface_0().paintXY_3($graphics, self.jf_imageX, self.jf_y);
    }
}


JR.register('org::allbinary::game::layer::waypoint::WaypointInfoHudPaintable', org::allbinary::game::layer::waypoint::WaypointInfoHudPaintable);

