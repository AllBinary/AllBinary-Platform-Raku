# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_TiledLayerUtil;
my $jsf_TiledLayerUtil__instance = Any;

class org::allbinary::game::layer::TiledLayerUtil is java::lang::Object {

    submethod TWEAK() { $jci_TiledLayerUtil or org::allbinary::game::layer::TiledLayerUtil.jclinit; }

    method jclinit() {
        return if $jci_TiledLayerUtil;
        $jci_TiledLayerUtil = True;
        $jsf_TiledLayerUtil__instance = JR.c('org::allbinary::game::layer::TiledLayerUtil').new.jinit_TiledLayerUtil_0();
    }
    method jsget_instance() is rw { $jci_TiledLayerUtil or org::allbinary::game::layer::TiledLayerUtil.jclinit; $jsf_TiledLayerUtil__instance }

    method initFields_TiledLayerUtil() {
        self;
    }

    method jinit_TiledLayerUtil_0() {
        self.jinit_Object_0();
        self.initFields_TiledLayerUtil();
        self;
    }
    method getInstance_0() {
        $jci_TiledLayerUtil or org::allbinary::game::layer::TiledLayerUtil.jclinit;
        return $jsf_TiledLayerUtil__instance;
    }
    method keepOnBorderdMapX_4($terrainTiledLayer is copy, $x is copy, $width is copy, $mapBorderBufferWidth is copy) {
        my $newX = $x;
        my $maxRight = JR.i32(JR.i32($terrainTiledLayer.getWidth_0() - $width) - $mapBorderBufferWidth);
        if ((JR.i32($x + $width) > $maxRight)) {
            $newX = $maxRight;
        }
        if (($x < $mapBorderBufferWidth)) {
            $newX = $mapBorderBufferWidth;
        }
        return $newX;
    }
    method keepOnBorderdMapY_4($terrainTiledLayer is copy, $y is copy, $height is copy, $mapBorderBufferHeight is copy) {
        my $newY = $y;
        my $maxBottom = JR.i32(JR.i32($terrainTiledLayer.getHeight_0() - $height) - $mapBorderBufferHeight);
        if ((JR.i32($y + $height) > $maxBottom)) {
            $newY = $maxBottom;
        }
        if (($y < $mapBorderBufferHeight)) {
            $newY = $mapBorderBufferHeight;
        }
        return $newY;
    }
    method keepOnMapX_3($terrainTiledLayer is copy, $x is copy, $width is copy) {
        my $newX = $x;
        my $maxRight = JR.i32($terrainTiledLayer.getWidth_0() - $width);
        if (($x >= $maxRight)) {
            $newX = $maxRight;
        }
        if (($x < 0)) {
            $newX = 0;
        }
        return $newX;
    }
    method keepOnMapY_3($terrainTiledLayer is copy, $y is copy, $height is copy) {
        my $newY = $y;
        my $maxBottom = JR.i32($terrainTiledLayer.getHeight_0() - $height);
        if (($y >= $maxBottom)) {
            $newY = $maxBottom;
        }
        if (($y < 0)) {
            $newY = 0;
        }
        return $newY;
    }
}


JR.register('org::allbinary::game::layer::TiledLayerUtil', org::allbinary::game::layer::TiledLayerUtil);

