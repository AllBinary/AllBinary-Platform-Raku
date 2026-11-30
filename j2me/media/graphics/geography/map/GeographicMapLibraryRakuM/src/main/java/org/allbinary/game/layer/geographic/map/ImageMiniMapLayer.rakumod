# Generated Code Do Not Modify
# package org.allbinary.game.layer.geographic.map
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::geographic::map::MiniMapLayer;
my $jci_ImageMiniMapLayer;

class org::allbinary::game::layer::geographic::map::ImageMiniMapLayer is org::allbinary::game::layer::geographic::map::MiniMapLayer {
    has $.jf_image is rw = Any;
    has $.jf_anchor is rw = 0;

    submethod TWEAK() { $jci_ImageMiniMapLayer or org::allbinary::game::layer::geographic::map::ImageMiniMapLayer.jclinit; }

    method jclinit() {
        return if $jci_ImageMiniMapLayer;
        $jci_ImageMiniMapLayer = True;
        org::allbinary::game::layer::geographic::map::MiniMapLayer.jclinit;
    }

    method initFields_ImageMiniMapLayer() {
        $!jf_image = JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE;
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        self;
    }
    method jinit_ImageMiniMapLayer_2($geographicMapInterface is copy, $viewPosition is copy) {
        self.jinit_MiniMapLayer_2($geographicMapInterface, $viewPosition);
        self.initFields_ImageMiniMapLayer();
        self;
    }
    method init_0() {
        my $aWidth = self.jf_allBinaryTiledLayer.getWidth_0();
        my $aHeight = self.jf_allBinaryTiledLayer.getHeight_0();
        $!jf_image = JR.c('org::allbinary::image::PaintableToImageUtil').getImage_3(self.jf_allBinaryTiledLayer, $aWidth, $aHeight);
    }
    method paint_1($graphics is copy) {
        $graphics.drawImage_4($!jf_image, self.jf_x, self.jf_y, $!jf_anchor);
        self.paintDots_1($graphics);
    }
}


JR.register('org::allbinary::game::layer::geographic::map::ImageMiniMapLayer', org::allbinary::game::layer::geographic::map::ImageMiniMapLayer);

