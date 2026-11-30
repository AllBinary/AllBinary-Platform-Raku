# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::AllBinaryTiledLayer;
my $jci_AllBinaryJ2METiledLayer;

class org::allbinary::game::layer::AllBinaryJ2METiledLayer is org::allbinary::game::layer::AllBinaryTiledLayer {
    has $.jf_tiledLayerP is rw = Any;
    has $.jf_debugColor is rw = 0;
    has $.jf_font2 is rw = Any;

    submethod TWEAK() { $jci_AllBinaryJ2METiledLayer or org::allbinary::game::layer::AllBinaryJ2METiledLayer.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryJ2METiledLayer;
        $jci_AllBinaryJ2METiledLayer = True;
        org::allbinary::game::layer::AllBinaryTiledLayer.jclinit;
    }

    method initFields_AllBinaryJ2METiledLayer() {
        $!jf_font2 = JR.c('javax::microedition::lcdui::Font').getFont_3(JR.c('javax::microedition::lcdui::Font').jsget_FACE_SYSTEM, JR.c('javax::microedition::lcdui::Font').jsget_STYLE_PLAIN, 4);
        self;
    }
    method jinit_AllBinaryJ2METiledLayer_4($dataId is copy, $tiledLayer is copy, $mapTwoDArray is copy, $debugColor is copy) {
        self.jinit_AllBinaryTiledLayer_5($dataId, $tiledLayer.getWidth_0(), $tiledLayer.getHeight_0(), $tiledLayer.getCellWidth_0(), $tiledLayer.getCellHeight_0());
        self.initFields_AllBinaryJ2METiledLayer();
        $!jf_tiledLayerP = $tiledLayer;
        $!jf_debugColor = $debugColor;
        self.setCells_1($mapTwoDArray);
        self;
    }
    method paint_1($graphics is copy) {
        $!jf_tiledLayerP.paint_1($graphics);
    }
    method paintDebug_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $graphics.setFont_1($!jf_font2);
        $graphics.setColor_1($!jf_debugColor);
        my $x = $!jf_tiledLayerP.getX_0();
        my $y = $!jf_tiledLayerP.getY_0();
        my $firstColumn = 0;
        my $firstRow = 0;
        my $totalColumns = $!jf_tiledLayerP.getColumns_0();
        my $totalRows = $!jf_tiledLayerP.getRows_0();
        my $x0 = $x;
        my $tile = 0;
        my $tileHeight = $!jf_tiledLayerP.getCellHeight_0();
        my $tileWidth = $!jf_tiledLayerP.getCellWidth_0();
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        {
            my $rowIndex = $firstRow;
            loop (; ($rowIndex < $totalRows); JR.inc('INT', $rowIndex, 1), $y = JR.i32($y + $tileHeight)) {
            $x = $x0;
            {
                my $columnIndex = $firstColumn;
                loop (; ($columnIndex < $totalColumns); JR.inc('INT', $columnIndex, 1), $x = JR.i32($x + $tileWidth)) {
                $tile = $!jf_tiledLayerP.getCell_2($columnIndex, $rowIndex);
                if (($tile < 0)) {
                    $tile = $!jf_tiledLayerP.getAnimatedTile_1($tile);
                }
                if (($tile == 0)) {
                    next;
                }
                JR.inc('INT', $tile, -1);
                $stringMaker.delete_2(0, $stringMaker.length_0());
                $graphics.drawString_4($stringMaker.appendint_1($columnIndex).append_1($commonSeps.jf_COMMA).appendint_1($rowIndex).append_1($commonSeps.jf_COLON).appendint_1($tile).toString_0(), JR.i32($x + 5), JR.i32($y + 10), 0);
            }
            }
        }
        }
        $graphics.setFont_1($font);
    }
    method moveDXY_2($dx is copy, $dy is copy) {
        $!jf_tiledLayerP.move_2($dx, $dy);
        self.org::allbinary::game::layer::AllBinaryTiledLayer::moveDXY_2(JR.i32(-$dx), JR.i32(-$dy));
    }
    method setPosition_3($x is copy, $y is copy, $z is copy) {
        $!jf_tiledLayerP.setPosition_2($x, $y);
        self.org::allbinary::game::layer::AllBinaryTiledLayer::setPosition_3(JR.i32(-$x), JR.i32(-$y), $z);
    }
    method getTiledLayer_0() {
        return $!jf_tiledLayerP;
    }
    method getCellWidth_0() {
        return $!jf_tiledLayerP.getCellWidth_0();
    }
    method getCellHeight_0() {
        return $!jf_tiledLayerP.getCellHeight_0();
    }
    method getCell_2($col is copy, $row is copy) {
        return $!jf_tiledLayerP.getCell_2($col, $row);
    }
    method getColumns_0() {
        return $!jf_tiledLayerP.getColumns_0();
    }
    method getRows_0() {
        return $!jf_tiledLayerP.getRows_0();
    }
    method setCell_3($col is copy, $row is copy, $index is copy) {
        $!jf_tiledLayerP.setCell_3($col, $row, $index);
    }
    method getAnimatedTile_1($animationTileIndex is copy) {
        return $!jf_tiledLayerP.getAnimatedTile_1($animationTileIndex);
    }
}


JR.register('org::allbinary::game::layer::AllBinaryJ2METiledLayer', org::allbinary::game::layer::AllBinaryJ2METiledLayer);

