# Generated Code Do Not Modify
# package org.allbinary.emulator.device
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::emulator::device::TrueTypeFontUtilBase;
my $jci_TrueTypeFontUtil;
my $jsf_TrueTypeFontUtil__instance = Any;

class org::allbinary::emulator::device::TrueTypeFontUtil is org::allbinary::emulator::device::TrueTypeFontUtilBase {
    has $.jf_logUtil is rw = Any;
    has $.jf_preResourceImageUtil is rw = Any;
    has $.jf_realFontSize is rw = 0;
    has $.jf_fontImage is rw = Any;

    submethod TWEAK() { $jci_TrueTypeFontUtil or org::allbinary::emulator::device::TrueTypeFontUtil.jclinit; }

    method jclinit() {
        return if $jci_TrueTypeFontUtil;
        $jci_TrueTypeFontUtil = True;
        org::allbinary::emulator::device::TrueTypeFontUtilBase.jclinit;
        $jsf_TrueTypeFontUtil__instance = JR.c('org::allbinary::emulator::device::TrueTypeFontUtil').new.jinit_TrueTypeFontUtil_0();
    }
    method jsget_instance() is rw { $jci_TrueTypeFontUtil or org::allbinary::emulator::device::TrueTypeFontUtil.jclinit; $jsf_TrueTypeFontUtil__instance }

    method initFields_TrueTypeFontUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_preResourceImageUtil = JR.c('org::allbinary::image::PreResourceImageUtil').getInstance_0();
        $!jf_realFontSize = 18;
        $!jf_fontImage = JR.c('org::allbinary::image::opengles::OpenGLESImage').jsget_NULL_OPENGL_IMAGE;
        self;
    }
    method getInstance_0() {
        $jci_TrueTypeFontUtil or org::allbinary::emulator::device::TrueTypeFontUtil.jclinit;
        return $jsf_TrueTypeFontUtil__instance;
    }
    method jinit_TrueTypeFontUtil_0() {
        self.jinit_TrueTypeFontUtilBase_1(1);
        self.initFields_TrueTypeFontUtil();
        self;
    }
    method saveFontAtlasAsFile_0() {
        {
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            my $file = JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0().getContext_0().getFilesDir_0();
            my $path = (JR.str($file.getAbsolutePath_0()) ~ JR.s(JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0().jf_FONT_ATLAS));
            $!jf_logUtil.putF_3($path, self, $commonStrings.jf_CONSTRUCTOR);
            my $fos = JR.c('java::io::FileOutputStream').new.jinit_FileOutputStream_1($path);
            my $bitmap = ($!jf_fontImage.jf_openGLBitmap.getImage_0()).getBitmap_0();
            $bitmap.compress_3(JR.c('android::graphics::Bitmap').jsget_CompressFormat.jf_PNG, 100, $fos);
            CATCH { default {
                my $jcaughtN82866 = JR.caught($_);
                if (JR.instanceOf($jcaughtN82866, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN82866;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_EXCEPTION, $e);
                } else {
                    JR.throw($jcaughtN82866);
                }
            } }
        }
    }
    method getFontBitmapGL_4($gl is copy, $filename is copy, $cellSize is copy, $basicColor is copy) {
        if ((JR.same($!jf_fontImage, JR.c('org::allbinary::image::opengles::OpenGLESImage').jsget_NULL_OPENGL_IMAGE))) {
            my $cellsPerRow2 = JR.arith('MULTIPLY', self.jf_CELLS_PER_ROW, 2);
            my $cellsPerRow3 = JR.arith('MULTIPLY', self.jf_CELLS_PER_ROW, 3);
            my $cellsPerRow4 = JR.arith('MULTIPLY', self.jf_CELLS_PER_ROW, 4);
            my $cellsPerRow5 = JR.arith('MULTIPLY', self.jf_CELLS_PER_ROW, 5);
            my $cellsPerRow6 = JR.arith('MULTIPLY', self.jf_CELLS_PER_ROW, 6);
            my $cellsPerRow7 = JR.arith('MULTIPLY', self.jf_CELLS_PER_ROW, 7);
            my $typeface = JR.c('android::graphics::Typeface').jsget_DEFAULT;
            my $textureSize = self.getAsTextureSize_1(JR.arith('MULTIPLY', self.jf_CELLS_PER_ROW, $cellSize));
            my $bitmap = JR.c('android::graphics::Bitmap').createBitmap_3($textureSize, $textureSize, JR.c('android::graphics::Bitmap').jsget_Config.jf_ARGB_8888);
            my $canvas = JR.c('android::graphics::Canvas').new.jinit_Canvas_1($bitmap);
            my $paint = JR.c('android::graphics::Paint').new.jinit_Paint_0();
            $paint.setTypeface_1($typeface);
            $paint.setTextSize_1(JR.f32($!jf_realFontSize));
            $paint.setAlpha_1($basicColor.jf_alpha);
            $paint.setColor_1($basicColor.intValue_0());
            my $biggestHeight = 0;
            my $bounds = JR.c('android::graphics::Rect').new.jinit_Rect_0();
            my $x = 0;
            my $y = 0;
            {
                my $index = 0;
                loop (; ($index < self.jf_size); JR.inc('INT', $index, 1)) {
                self.jf_characterArray[0] = self.jf_pattern.charAt_1($index);
                $paint.getTextBounds_4(self.jf_characterArray, 0, 1, $bounds);
                self.jf__characterWidth[$index] = $bounds.jf_right;
                if ((JR.arith('MINUS', $bounds.jf_bottom, $bounds.jf_top) > $biggestHeight)) {
                    $biggestHeight = JR.arith('MINUS', $bounds.jf_bottom, $bounds.jf_top);
                }
                $x = JR.arith('MULTIPLY', (JR.rem($index, self.jf_CELLS_PER_ROW)), $cellSize);
                $x = JR.i32($x + (JR.shr($cellSize, 1)));
                $x = JR.i32($x - (JR.shr(self.jf__characterWidth[$index], 1)));
                $y = 0;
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
                $canvas.drawText_6(self.jf_characterArray, 0, 1, JR.f32(JR.f32($x) - 3.0e0), JR.f32(JR.f32($y) - 6.0e0), $paint);
            }
            }
            $canvas.save_0();
            my $image = JR.c('org::microemu::android::device::AndroidImmutableImage').create_1($bitmap);
            $!jf_fontImage = $!jf_preResourceImageUtil.encapsulate_1($image);
            return $!jf_fontImage;
        } else {
            return $!jf_fontImage;
        }
    }
    method getFontWidths_2($filename is copy, $fontSize is copy) {
        my $typeface = JR.c('android::graphics::Typeface').jsget_DEFAULT;
        my $paint = JR.c('android::graphics::Paint').new.jinit_Paint_0();
        $paint.setTypeface_1($typeface);
        $paint.setTextSize_1(JR.f32($fontSize));
        $paint.setARGB_4(255, 255, 255, 255);
        my $bounds = JR.c('android::graphics::Rect').new.jinit_Rect_0();
        {
            my $index = 0;
            loop (; ($index < self.jf_size); JR.inc('INT', $index, 1)) {
            self.jf_characterArray[0] = self.jf_pattern.charAt_1($index);
            $paint.getTextBounds_4(self.jf_characterArray, 0, 1, $bounds);
            if (($index < self.jf_lastCapIndex)) {
                if ((JR.same(self.jf_characterArray[0], 49))) {
                    self.jf__characterWidth[$index] = JR.arith('PLUS', $bounds.jf_right, 3);
                } elsif ((((((((JR.same(self.jf_characterArray[0], 74)) || (JR.same(self.jf_characterArray[0], 86))) || (JR.same(self.jf_characterArray[0], 50))) || (JR.same(self.jf_characterArray[0], 57))) || (JR.same(self.jf_characterArray[0], 73))) || (JR.same(self.jf_characterArray[0], 78))) || (JR.same(self.jf_characterArray[0], 85)))) {
                    self.jf__characterWidth[$index] = JR.arith('PLUS', $bounds.jf_right, 1);
                } elsif (((((JR.same(self.jf_characterArray[0], 52)) || (JR.same(self.jf_characterArray[0], 67))) || (JR.same(self.jf_characterArray[0], 69))) || (JR.same(self.jf_characterArray[0], 79)))) {
                    self.jf__characterWidth[$index] = JR.arith('MINUS', $bounds.jf_right, 2);
                } elsif (((((((JR.same(self.jf_characterArray[0], 66)) || (JR.same(self.jf_characterArray[0], 68))) || (JR.same(self.jf_characterArray[0], 71))) || (JR.same(self.jf_characterArray[0], 72))) || (JR.same(self.jf_characterArray[0], 84))) || (JR.same(self.jf_characterArray[0], 87)))) {
                    self.jf__characterWidth[$index] = JR.arith('MINUS', $bounds.jf_right, 3);
                } elsif ((((JR.same(self.jf_characterArray[0], 65)) || (JR.same(self.jf_characterArray[0], 81))) || (JR.same(self.jf_characterArray[0], 82)))) {
                    self.jf__characterWidth[$index] = JR.arith('MINUS', $bounds.jf_right, 5);
                } elsif ((JR.same(self.jf_characterArray[0], 77))) {
                    self.jf__characterWidth[$index] = JR.arith('MINUS', $bounds.jf_right, 6);
                } elsif ((JR.same(self.jf_characterArray[0], 109))) {
                    self.jf__characterWidth[$index] = JR.arith('MINUS', $bounds.jf_right, 8);
                } else {
                    self.jf__characterWidth[$index] = $bounds.jf_right;
                }
            } else {
                if ((JR.same(self.jf_characterArray[0], 32))) {
                    self.jf__characterWidth[$index] = JR.arith('PLUS', $bounds.jf_right, 10);
                } elsif (((((((JR.same(self.jf_characterArray[0], 108)) || (JR.same(self.jf_characterArray[0], 105))) || (JR.same(self.jf_characterArray[0], 106))) || (JR.same(self.jf_characterArray[0], 46))) || (JR.same(self.jf_characterArray[0], 33))) || (JR.same(self.jf_characterArray[0], 124)))) {
                    self.jf__characterWidth[$index] = JR.arith('PLUS', $bounds.jf_right, 6);
                } elsif (((((JR.same(self.jf_characterArray[0], 102)) || (JR.same(self.jf_characterArray[0], 116))) || (JR.same(self.jf_characterArray[0], 117))) || (JR.same(self.jf_characterArray[0], 118)))) {
                    self.jf__characterWidth[$index] = JR.arith('PLUS', $bounds.jf_right, 1);
                } elsif ((JR.same(self.jf_characterArray[0], 114))) {
                    self.jf__characterWidth[$index] = JR.arith('PLUS', $bounds.jf_right, 2);
                } elsif (((((JR.same(self.jf_characterArray[0], 97)) || (JR.same(self.jf_characterArray[0], 98))) || (JR.same(self.jf_characterArray[0], 103))) || (JR.same(self.jf_characterArray[0], 117)))) {
                    self.jf__characterWidth[$index] = JR.arith('MINUS', $bounds.jf_right, 1);
                } elsif (((JR.same(self.jf_characterArray[0], 111)) || (JR.same(self.jf_characterArray[0], 101)))) {
                    self.jf__characterWidth[$index] = JR.arith('MINUS', $bounds.jf_right, 2);
                } elsif ((JR.same(self.jf_characterArray[0], 109))) {
                    self.jf__characterWidth[$index] = JR.arith('MINUS', $bounds.jf_right, 7);
                } else {
                    self.jf__characterWidth[$index] = $bounds.jf_right;
                }
            }
        }
        }
        self.jf__characterWidth[0] = JR.i32((JR.shr($fontSize, 1)) - 2);
        return self.jf__characterWidth;
    }
}


JR.register('org::allbinary::emulator::device::TrueTypeFontUtil', org::allbinary::emulator::device::TrueTypeFontUtil);

