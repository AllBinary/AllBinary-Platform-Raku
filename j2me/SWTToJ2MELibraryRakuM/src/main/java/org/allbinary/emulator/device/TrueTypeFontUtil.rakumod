# Generated Code Do Not Modify
# package org.allbinary.emulator.device
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::emulator::device::TrueTypeFontUtilBase;
my $jci_TrueTypeFontUtil;
my $jsf_TrueTypeFontUtil__instance = Any;

class org::allbinary::emulator::device::TrueTypeFontUtil is org::allbinary::emulator::device::TrueTypeFontUtilBase {
    has $.jf_preResourceImageUtil is rw = Any;
    has $.jf_widthFloatArray is rw = Any;
    has $.jf_fontImage is rw = Any;
    has $.jf_widthScale is rw = 0e0;

    submethod TWEAK() { $jci_TrueTypeFontUtil or org::allbinary::emulator::device::TrueTypeFontUtil.jclinit; }

    method jclinit() {
        return if $jci_TrueTypeFontUtil;
        $jci_TrueTypeFontUtil = True;
        org::allbinary::emulator::device::TrueTypeFontUtilBase.jclinit;
        $jsf_TrueTypeFontUtil__instance = JR.c('org::allbinary::emulator::device::TrueTypeFontUtil').new.jinit_TrueTypeFontUtil_0();
    }
    method jsget_instance() is rw { $jci_TrueTypeFontUtil or org::allbinary::emulator::device::TrueTypeFontUtil.jclinit; $jsf_TrueTypeFontUtil__instance }

    method initFields_TrueTypeFontUtil() {
        $!jf_preResourceImageUtil = JR.c('org::allbinary::image::PreResourceImageUtil').getInstance_0();
        $!jf_fontImage = JR.c('org::allbinary::image::opengles::OpenGLESImage').jsget_NULL_OPENGL_IMAGE;
        self;
    }
    method getInstance_0() {
        $jci_TrueTypeFontUtil or org::allbinary::emulator::device::TrueTypeFontUtil.jclinit;
        return $jsf_TrueTypeFontUtil__instance;
    }
    method jinit_TrueTypeFontUtil_0() {
        self.jinit_TrueTypeFontUtilBase_1(2);
        self.initFields_TrueTypeFontUtil();
        if (JR.c('org::allbinary::AvianUtil').isAvian_0()) {
            $!jf_widthFloatArray = [JR.f32(1504.0e0), JR.f32(967.0e0), JR.f32(527.0e0), JR.f32(961.0e0), JR.f32(957.0e0), JR.f32(1087.0e0), JR.f32(920.0e0), JR.f32(954.0e0), JR.f32(973.0e0), JR.f32(961.0e0), JR.f32(955.0e0), JR.f32(1296.0e0), JR.f32(1013.0e0), JR.f32(1106.0e0), JR.f32(1167.0e0), JR.f32(815.0e0), JR.f32(815.0e0), JR.f32(1216.0e0), JR.f32(1110.0e0), JR.f32(170.0e0), JR.f32(520.0e0), JR.f32(1056.0e0), JR.f32(815.0e0), JR.f32(1448.0e0), JR.f32(1142.0e0), JR.f32(1345.0e0), JR.f32(927.0e0), JR.f32(1345.0e0), JR.f32(1030.0e0), JR.f32(920.0e0), JR.f32(1096.0e0), JR.f32(1119.0e0), JR.f32(1219.0e0), JR.f32(1841.0e0), JR.f32(1166.0e0), JR.f32(1147.0e0), JR.f32(1005.0e0), JR.f32(879.0e0), JR.f32(965.0e0), JR.f32(792.0e0), JR.f32(964.0e0), JR.f32(927.0e0), JR.f32(753.0e0), JR.f32(1034.0e0), JR.f32(916.0e0), JR.f32(196.0e0), JR.f32(469.0e0), JR.f32(877.0e0), JR.f32(166.0e0), JR.f32(1563.0e0), JR.f32(916.0e0), JR.f32(1007.0e0), JR.f32(965.0e0), JR.f32(964.0e0), JR.f32(631.0e0), JR.f32(777.0e0), JR.f32(649.0e0), JR.f32(917.0e0), JR.f32(1026.0e0), JR.f32(1548.0e0), JR.f32(993.0e0), JR.f32(1028.0e0), JR.f32(795.0e0), JR.f32(241.0e0), JR.f32(798.0e0), JR.f32(241.0e0), JR.f32(905.0e0), JR.f32(1477.0e0), JR.f32(393.0e0), JR.f32(961.0e0), JR.f32(961.0e0), JR.f32(961.0e0), JR.f32(961.0e0), JR.f32(555.0e0), JR.f32(1029.0e0), JR.f32(1010.0e0), JR.f32(1378.0e0), JR.f32(952.0e0), JR.f32(952.0e0), JR.f32(952.0e0), JR.f32(952.0e0), JR.f32(463.0e0), JR.f32(463.0e0), JR.f32(926.0e0), JR.f32(961.0e0), JR.f32(491.0e0), JR.f32(930.0e0), JR.f32(457.0e0), JR.f32(457.0e0), JR.f32(644.0e0), JR.f32(643.0e0), JR.f32(326.0e0), JR.f32(186.0e0), JR.f32(1219.0e0), JR.f32(241.0e0), JR.f32(1599.0e0), JR.f32(961.0e0), JR.f32(302.0e0), JR.f32(711.0e0), JR.f32(961.0e0), JR.f32(961.0e0), JR.f32(710.0e0), JR.f32(141.0e0), JR.f32(1504.0e0), JR.f32(1504.0e0), JR.f32(1504.0e0), JR.f32(1504.0e0), JR.f32(1504.0e0), JR.f32(1504.0e0), JR.f32(1504.0e0), JR.f32(1504.0e0),];
        } else {
            $!jf_widthFloatArray = [JR.f32(1504.0e0), JR.f32(967.0e0), JR.f32(527.0e0), JR.f32(961.0e0), JR.f32(957.0e0), JR.f32(1087.0e0), JR.f32(920.0e0), JR.f32(954.0e0), JR.f32(973.0e0), JR.f32(961.0e0), JR.f32(955.0e0), JR.f32(1296.0e0), JR.f32(1013.0e0), JR.f32(1106.0e0), JR.f32(1167.0e0), JR.f32(815.0e0), JR.f32(815.0e0), JR.f32(1216.0e0), JR.f32(1110.0e0), JR.f32(170.0e0), JR.f32(520.0e0), JR.f32(1056.0e0), JR.f32(815.0e0), JR.f32(1448.0e0), JR.f32(1142.0e0), JR.f32(1345.0e0), JR.f32(927.0e0), JR.f32(1345.0e0), JR.f32(1030.0e0), JR.f32(920.0e0), JR.f32(1096.0e0), JR.f32(1119.0e0), JR.f32(1219.0e0), JR.f32(1841.0e0), JR.f32(1166.0e0), JR.f32(1147.0e0), JR.f32(1005.0e0), JR.f32(879.0e0), JR.f32(965.0e0), JR.f32(792.0e0), JR.f32(964.0e0), JR.f32(927.0e0), JR.f32(753.0e0), JR.f32(1034.0e0), JR.f32(916.0e0), JR.f32(196.0e0), JR.f32(469.0e0), JR.f32(877.0e0), JR.f32(166.0e0), JR.f32(1563.0e0), JR.f32(916.0e0), JR.f32(1007.0e0), JR.f32(965.0e0), JR.f32(964.0e0), JR.f32(631.0e0), JR.f32(777.0e0), JR.f32(649.0e0), JR.f32(917.0e0), JR.f32(1026.0e0), JR.f32(1548.0e0), JR.f32(993.0e0), JR.f32(1028.0e0), JR.f32(795.0e0), JR.f32(241.0e0), JR.f32(798.0e0), JR.f32(241.0e0), JR.f32(905.0e0), JR.f32(1477.0e0), JR.f32(393.0e0), JR.f32(961.0e0), JR.f32(555.0e0), JR.f32(1029.0e0), JR.f32(1010.0e0), JR.f32(1378.0e0), JR.f32(952.0e0), JR.f32(463.0e0), JR.f32(463.0e0), JR.f32(926.0e0), JR.f32(961.0e0), JR.f32(491.0e0), JR.f32(930.0e0), JR.f32(457.0e0), JR.f32(457.0e0), JR.f32(644.0e0), JR.f32(643.0e0), JR.f32(326.0e0), JR.f32(186.0e0), JR.f32(1219.0e0), JR.f32(241.0e0), JR.f32(1599.0e0), JR.f32(961.0e0), JR.f32(302.0e0), JR.f32(711.0e0), JR.f32(961.0e0), JR.f32(961.0e0), JR.f32(710.0e0), JR.f32(141.0e0), JR.f32(1504.0e0), JR.f32(1504.0e0),];
        }
        $!jf_widthScale = (((JR.same(self.jf_scale, 2))) ?? JR.f32(1.2e0) !! JR.f32(1.0e0));
        self;
    }
    method getFontBitmapGL_4($gl is copy, $filename is copy, $cellSize is copy, $basicColor is copy) {
        {
            if ((JR.same($!jf_fontImage, JR.c('org::allbinary::image::opengles::OpenGLESImage').jsget_NULL_OPENGL_IMAGE))) {
                my $canvasStrings = JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0();
                my $openGLCapabilities = JR.c('org::allbinary::graphics::opengles::OpenGLCapabilities').getInstance_0();
                if (($openGLCapabilities.isTextureSizeValid_1(1024) && (JR.same(self.jf_scale, 2)))) {
                    my $FONT_ATLAS_1024 = '/font_1024.png';
                    my $image = JR.c('javax::microedition::lcdui::Image').createImageFromInputStream_1(JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0().getResourceAsStream_1($FONT_ATLAS_1024));
                    $image.setName_1($canvasStrings.jf_FONT_ATLAS);
                    $!jf_fontImage = $!jf_preResourceImageUtil.encapsulate_1($image);
                } elsif ($openGLCapabilities.isTextureSizeValid_1(512)) {
                    my $FONT_ATLAS_512 = '/font_512.png';
                    my $image = JR.c('javax::microedition::lcdui::Image').createImageFromInputStream_1(JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0().getResourceAsStream_1($FONT_ATLAS_512));
                    $image.setName_1($canvasStrings.jf_FONT_ATLAS);
                    $!jf_fontImage = $!jf_preResourceImageUtil.encapsulate_1($image);
                } else {
                    my $FONT_ATLAS_512 = '/font_512.png';
                    my $image = JR.c('javax::microedition::lcdui::Image').createImageFromInputStream_1(JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0().getResourceAsStream_1($FONT_ATLAS_512));
                    $image.setName_1($canvasStrings.jf_FONT_ATLAS);
                    $!jf_fontImage = $!jf_preResourceImageUtil.encapsulate_1($image);
                }
                return $!jf_fontImage;
            } else {
                return $!jf_fontImage;
            }
            CATCH { default {
                my $jcaughtN80065 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80065, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80065;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_EXCEPTION, $e);
            JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
                } else {
                    JR.throw($jcaughtN80065);
                }
            } }
        }
    }
    method saveFontAtlasAsFile_0() {
        my $image = self.getFontBitmap_3(Any, self.jf_cellSize, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE);
        my $imageLoader = JR.c('org::eclipse::swt::graphics::ImageLoader').new.jinit_ImageLoader_0();
        my $width = $image.getWidth_0();
        my $height = $image.getHeight_0();
        my $pixels = JR.newArray(JR.i32($width * $height), 0);
        $image.getRGB_7($pixels, 0, $width, 0, 0, $width, $height);
        my $imageData = JR.c('org::eclipse::swt::graphics::ImageData').new.jinit_ImageData_4($width, $height, 32, JR.c('org::eclipse::swt::graphics::PaletteData').new.jinit_PaletteData_3(JR.i32(0xFF0000), JR.i32(0xFF00), JR.i32(0xFF)));
        {
            my $index = 0;
            loop (; ($index < $pixels.elems); JR.inc('INT', $index, 1)) {
            $pixels[$index] = ($pixels[$index] +& JR.i32(0xFFFFFF));
        }
        }
        {
            my $row = 0;
            loop (; ($row < $height); JR.inc('INT', $row, 1)) {
            $imageData.setPixels_5(0, $row, $width, $pixels, JR.i32($row * $width));
        }
        }
        $imageData.jf_transparentPixel = $imageData.getPixel_2(0, 0);
        $imageLoader.jf_data = [$imageData,];
        $imageLoader.save_2((JR.s(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_PERIOD) ~ JR.s(JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0().jf_FONT_ATLAS)), JR.c('org::eclipse::swt::SWT').jsget_IMAGE_PNG);
    }
    method getFontBitmap_3($filename is copy, $cellSize is copy, $basicColor is copy) {
        my $cellsPerRow2 = JR.arith('MULTIPLY', self.jf_CELLS_PER_ROW, 2);
        my $cellsPerRow3 = JR.arith('MULTIPLY', self.jf_CELLS_PER_ROW, 3);
        my $cellsPerRow4 = JR.arith('MULTIPLY', self.jf_CELLS_PER_ROW, 4);
        my $cellsPerRow5 = JR.arith('MULTIPLY', self.jf_CELLS_PER_ROW, 5);
        my $cellsPerRow6 = JR.arith('MULTIPLY', self.jf_CELLS_PER_ROW, 6);
        my $cellsPerRow7 = JR.arith('MULTIPLY', self.jf_CELLS_PER_ROW, 7);
        my $image = JR.c('javax::microedition::lcdui::Image').createImageWH_2(self.jf_textureSize, self.jf_textureSize);
        my $graphics = $image.getGraphics_0();
        $graphics.setColor_1($basicColor.intValue_0());
        my $biggestHeight = 0;
        my $bounds = JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3(JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2(0, 0), $cellSize, $cellSize);
        my $x = 0;
        my $y = 0;
        {
            my $index = 0;
            loop (; ($index < self.jf_size); JR.inc('INT', $index, 1)) {
            self.jf_characterArray[0] = self.jf_pattern.charAt_1($index);
            self.jf__characterWidth[$index] = $bounds.getMaxX_0();
            if ((JR.i32($bounds.getMaxY_0() - $bounds.getPoint_0().getX_0()) > $biggestHeight)) {
                $biggestHeight = JR.i32($bounds.getMaxY_0() - $bounds.getPoint_0().getX_0());
            }
            $x = JR.arith('MULTIPLY', (JR.rem($index, self.jf_CELLS_PER_ROW)), $cellSize);
            $x = JR.i32($x + (JR.shr($cellSize, 1)));
            $x = JR.i32($x - (JR.shr(self.jf__characterWidth[$index], 1)));
            $y = JR.i32(-(JR.shr($cellSize, 1)));
            if (($index >= self.jf_CELLS_PER_ROW)) {
                $y = JR.i32($y + $cellSize);
            }
            if (($index >= $cellsPerRow2)) {
                $y = JR.i32($y + $cellSize);
            }
            if (($index >= $cellsPerRow3)) {
                $y = JR.i32($y + $cellSize);
            }
            if (($index >= $cellsPerRow4)) {
                $y = JR.i32($y + $cellSize);
            }
            if (($index >= $cellsPerRow5)) {
                $y = JR.i32($y + $cellSize);
            }
            if (($index >= $cellsPerRow6)) {
                $y = JR.i32($y + $cellSize);
            }
            if (($index >= $cellsPerRow7)) {
                $y = JR.i32($y + $cellSize);
            }
            $y = JR.i32($y + $cellSize);
            $y = JR.i32($y - (JR.shr($cellSize, 2)));
            $graphics.drawChar_4(self.jf_characterArray[0], $x, $y, 0);
        }
        }
        return $image;
    }
    method getFontWidths_2($filename is copy, $fontSize is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        {
            my $index = 0;
            loop (; ($index < self.jf_size); JR.inc('INT', $index, 1)) {
            self.jf_characterArray[0] = self.jf_pattern.charAt_1($index);
            if ((JR.same(self.jf_characterArray[0], 32))) {
                self.jf__characterWidth[$index] = (JR.idiv($fontSize, 4));
            } else {
                my $shortPatternIndex = self.jf_shortPattern.indexOf_1(self.jf_characterArray[0]);
                my $w = JR.i32(JR.d2i((JR.f32(JR.ddiv($!jf_widthFloatArray[$shortPatternIndex], 75.0e0)))) + 19);
                self.jf__characterWidth[$index] = $w;
                if (((JR.same(self.jf_characterArray[0], 46)) || (JR.same(self.jf_characterArray[0], 49)))) {
                    self.jf__characterWidth[$index] = JR.arith('PLUS', self.jf__characterWidth[$index], 4);
                }
                if (((self.jf_characterArray[0] >= 97) && (self.jf_characterArray[0] < 107))) {
                    self.jf__characterWidth[$index] = JR.arith('MINUS', self.jf__characterWidth[$index], 2);
                }
                if (((self.jf_characterArray[0] >= 107) && (self.jf_characterArray[0] < 118))) {
                    self.jf__characterWidth[$index] = JR.arith('MINUS', self.jf__characterWidth[$index], 4);
                }
                if (((self.jf_characterArray[0] >= 118) && (self.jf_characterArray[0] < 122))) {
                    self.jf__characterWidth[$index] = JR.arith('MINUS', self.jf__characterWidth[$index], 8);
                }
                if ((JR.same(self.jf_characterArray[0], 68))) {
                    self.jf__characterWidth[$index] = JR.arith('MINUS', self.jf__characterWidth[$index], 4);
                }
                if (((self.jf_characterArray[0] >= 65) && (self.jf_characterArray[0] <= 90))) {
                    self.jf__characterWidth[$index] = JR.arith('MINUS', self.jf__characterWidth[$index], 2);
                }
            }
            self.jf__characterWidth[$index] = JR.d2i(((self.jf__characterWidth[$index] * $!jf_widthScale)));
        }
        }
        return self.jf__characterWidth;
    }
}


JR.register('org::allbinary::emulator::device::TrueTypeFontUtil', org::allbinary::emulator::device::TrueTypeFontUtil);

