# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::Layer;
need org::allbinary::layer::NamedInterface;
need org::allbinary::graphics::paint::PaintableInterface;
my $jci_AllBinaryTiledLayer;

class org::allbinary::game::layer::AllBinaryTiledLayer is org::allbinary::layer::Layer does org::allbinary::layer::NamedInterface does org::allbinary::graphics::paint::PaintableInterface {
    has $.jf_cellWidth is rw = 0;
    has $.jf_cellHeight is rw = 0;
    has $.jf_halfWidth is rw = 0;
    has $.jf_halfHeight is rw = 0;
    has $.jf_halfCellWidth is rw = 0;
    has $.jf_halfCellHeight is rw = 0;
    has $.jf_dataId is rw = Any;

    submethod TWEAK() { $jci_AllBinaryTiledLayer or org::allbinary::game::layer::AllBinaryTiledLayer.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryTiledLayer;
        $jci_AllBinaryTiledLayer = True;
        org::allbinary::layer::Layer.jclinit;
    }

    method initFields_AllBinaryTiledLayer() {
        self;
    }
    method jinit_AllBinaryTiledLayer_5($dataId is copy, $width is copy, $height is copy, $cellWidth is copy, $cellHeight is copy) {
        self.jinit_Layer_2(0, 0);
        self.initFields_AllBinaryTiledLayer();
        $!jf_dataId = $dataId;
        self.setLayerWidth_1($width);
        self.setLayerHeight_1($height);
        self.org::allbinary::layer::Layer::setPosition_3(0, 0, 0);
        $!jf_cellWidth = $cellWidth;
        $!jf_cellHeight = $cellHeight;
        $!jf_halfWidth = (JR.shr(self.getWidth_0(), 1));
        $!jf_halfHeight = (JR.shr(self.getHeight_0(), 1));
        $!jf_halfCellWidth = (JR.shr($cellWidth, 1));
        $!jf_halfCellHeight = (JR.shr($cellHeight, 1));
        self;
    }
    method setCells_1($mapTwoDArray is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('Start: r: ');
        $stringBuffer.appendint_1($mapTwoDArray.elems);
        $stringBuffer.append_1(' c: ');
        $stringBuffer.appendint_1($mapTwoDArray[0].elems);
        $stringBuffer.append_1(' rows: ');
        $stringBuffer.appendint_1(self.getRows_0());
        $stringBuffer.append_1(' columns: ');
        $stringBuffer.appendint_1(self.getColumns_0());
        self.jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'setCells');
        my $rows = self.getRows_0();
        my $columns = self.getColumns_0();
        {
            my $col = 0;
            loop (; ($col < $columns); JR.inc('INT', $col, 1)) {
            {
                my $row = 0;
                loop (; ($row < $rows); JR.inc('INT', $row, 1)) {
                self.setCell_3($col, $row, $mapTwoDArray[$row][$col]);
            }
            }
        }
        }
    }
    method updateCells_3($mapTwoDArray is copy, $fromTileId is copy, $toTileId is copy) {
        my $rows = self.getRows_0();
        my $columns = self.getColumns_0();
        {
            my $col = 0;
            loop (; ($col < $columns); JR.inc('INT', $col, 1)) {
            {
                my $row = 0;
                loop (; ($row < $rows); JR.inc('INT', $row, 1)) {
                if ((JR.same($fromTileId, $mapTwoDArray[$row][$col]))) {
                    $mapTwoDArray[$row][$col] = $toTileId;
                    self.setCell_3($col, $row, $mapTwoDArray[$row][$col]);
                }
            }
            }
        }
        }
    }
    method getName_0() {
        return JR.getClass(self).getName_0();
    }
    method paint_1($graphics is copy) {
    }
    method paintThreed_1($graphics is copy) {
    }
    method getX2_0() {
        return JR.arith('PLUS', self.jf_x, self.getWidth_0());
    }
    method getY2_0() {
        return JR.arith('PLUS', self.jf_y, self.getHeight_0());
    }
    method getZ2_0() {
        return JR.d2i((JR.arith('PLUS', self.jf_z, self.getDepth_0())));
    }
    method getCellWidth_0() {
        return $!jf_cellWidth;
    }
    method getCellHeight_0() {
        return $!jf_cellHeight;
    }
    method getCell_2($col is copy, $row is copy) {
        return JR.i32(-1);
    }
    method getColumns_0() {
        return JR.i32(-1);
    }
    method getRows_0() {
        return JR.i32(-1);
    }
    method setCell_3($col is copy, $row is copy, $tileIndex is copy) {
    }
    method getHalfWidth_0() {
        return $!jf_halfWidth;
    }
    method getHalfHeight_0() {
        return $!jf_halfHeight;
    }
    method getDataId_0() {
        return $!jf_dataId;
    }
    method getHalfCellWidth_0() {
        return $!jf_halfCellWidth;
    }
    method getHalfCellHeight_0() {
        return $!jf_halfCellHeight;
    }
    method isOnTileLayer_2($column is copy, $row is copy) {
        if (((((self.getColumns_0() > $column) && (self.getRows_0() > $row)) && ($row >= 0)) && ($column >= 0))) {
            return True;
        } else {
            return False;
        }
    }
    method getAnimatedTile_1($animationTileIndex is copy) {
        return $animationTileIndex;
    }
}


JR.register('org::allbinary::game::layer::AllBinaryTiledLayer', org::allbinary::game::layer::AllBinaryTiledLayer);

