# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::CellPosition;
my $jci_GeographicMapCellPosition;

class org::allbinary::media::graphics::geography::map::GeographicMapCellPosition is org::allbinary::graphics::CellPosition {
    has $.jf_point is rw = Any;
    has $.jf_midPoint is rw = Any;

    submethod TWEAK() { $jci_GeographicMapCellPosition or org::allbinary::media::graphics::geography::map::GeographicMapCellPosition.jclinit; }

    method jclinit() {
        return if $jci_GeographicMapCellPosition;
        $jci_GeographicMapCellPosition = True;
        org::allbinary::graphics::CellPosition.jclinit;
    }

    method initFields_GeographicMapCellPosition() {
        self;
    }
    method jinit_GeographicMapCellPosition_6($column is copy, $row is copy, $columns is copy, $rows is copy, $width is copy, $height is copy) {
        self.jinit_CellPosition_4($column, $row, $columns, $rows);
        self.initFields_GeographicMapCellPosition();
        my $x = JR.i32(self.getColumn_0() * $width);
        my $y = JR.i32(self.getRow_0() * $height);
        my $pointFactory = JR.c('org::allbinary::graphics::PointFactory').getInstance_0();
        $!jf_point = $pointFactory.createXY_2($x, $y);
        $!jf_midPoint = $pointFactory.createXY_2(JR.i32($x + (JR.shr($width, 1))), JR.i32($y + (JR.shr($height, 1))));
        self;
    }
    method getPoint_0() {
        return $!jf_point;
    }
    method getMidPoint_0() {
        return $!jf_midPoint;
    }
    method setMidPoint_1($midPoint is copy) {
        $!jf_midPoint = $midPoint;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::GeographicMapCellPosition', org::allbinary::media::graphics::geography::map::GeographicMapCellPosition);

