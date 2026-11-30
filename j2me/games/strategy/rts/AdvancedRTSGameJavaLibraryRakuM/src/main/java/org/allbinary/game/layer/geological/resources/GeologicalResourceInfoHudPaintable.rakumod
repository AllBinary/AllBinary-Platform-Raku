# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::waypoint::WaypointInfoHudPaintable;
my $jci_GeologicalResourceInfoHudPaintable;
my $jsf_GeologicalResourceInfoHudPaintable__RESOURCES = 'Resources: ';

class org::allbinary::game::layer::geological::resources::GeologicalResourceInfoHudPaintable is org::allbinary::game::layer::waypoint::WaypointInfoHudPaintable {
    has $.jf_keyvalueDrawString is rw = Any;
    has $.jf_fontHeight is rw = 0;

    submethod TWEAK() { $jci_GeologicalResourceInfoHudPaintable or org::allbinary::game::layer::geological::resources::GeologicalResourceInfoHudPaintable.jclinit; }

    method jclinit() {
        return if $jci_GeologicalResourceInfoHudPaintable;
        $jci_GeologicalResourceInfoHudPaintable = True;
        org::allbinary::game::layer::waypoint::WaypointInfoHudPaintable.jclinit;
    }
    method jsget_RESOURCES() is rw { $jci_GeologicalResourceInfoHudPaintable or org::allbinary::game::layer::geological::resources::GeologicalResourceInfoHudPaintable.jclinit; $jsf_GeologicalResourceInfoHudPaintable__RESOURCES }

    method initFields_GeologicalResourceInfoHudPaintable() {
        $!jf_fontHeight = 0;
        self;
    }
    method jinit_GeologicalResourceInfoHudPaintable_0() {
        self.jinit_WaypointInfoHudPaintable_0();
        self.initFields_GeologicalResourceInfoHudPaintable();
        $!jf_keyvalueDrawString = JR.c('org::allbinary::graphics::draw::KeyValueDrawCharArray').new.jinit_KeyValueDrawCharArray_2($jsf_GeologicalResourceInfoHudPaintable__RESOURCES, self.jf_textX);
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        self.org::allbinary::game::layer::waypoint::WaypointInfoHudPaintable::updateMeasurement_1($graphics);
        my $font = $graphics.getFont_0();
        $!jf_fontHeight = (JR.i32(2 * $font.getHeight_0()));
    }
    method updateSelectionInfo_0() {
        self.org::allbinary::game::layer::waypoint::WaypointInfoHudPaintable::updateSelectionInfo_0();
        my $rtsLayer = self.jf_rtsLayerP;
        my $list = $rtsLayer.jf_geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0();
        my $total = 0;
        {
            my $index = $list.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            my $geographicMapCellPosition = $list.get_1($index);
            $total = JR.i32($total + $geographicMapCellPosition.getGeologicalResource_0().getTotal_0());
        }
        }
        $!jf_keyvalueDrawString.update_2(self.getPrimitiveLongUtil_0().getCharArray_1($total), self.getPrimitiveLongUtil_0().getCurrentTotalDigits_0());
    }
    method paint_1($graphics is copy) {
        self.org::allbinary::game::layer::waypoint::WaypointInfoHudPaintable::paint_1($graphics);
        $!jf_keyvalueDrawString.paint_2($graphics, (JR.arith('PLUS', self.jf_y, $!jf_fontHeight)));
    }
}


JR.register('org::allbinary::game::layer::geological::resources::GeologicalResourceInfoHudPaintable', org::allbinary::game::layer::geological::resources::GeologicalResourceInfoHudPaintable);

