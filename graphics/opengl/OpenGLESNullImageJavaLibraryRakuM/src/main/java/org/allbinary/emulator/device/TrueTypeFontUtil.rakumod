# Generated Code Do Not Modify
# package org.allbinary.emulator.device
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::emulator::device::TrueTypeFontUtilBase;
my $jci_TrueTypeFontUtil;
my $jsf_TrueTypeFontUtil__instance = Any;

class org::allbinary::emulator::device::TrueTypeFontUtil is org::allbinary::emulator::device::TrueTypeFontUtilBase {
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
    method getAsTextureSize_1($textureSize is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getCellSize_1($cellSize is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getFontBitmap_4($filename is copy, $fontSize is copy, $cellSize is copy, $basicColor is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method saveFontAtlasAsFile_0() {
    }
    method getFontBitmapGL_4($gl is copy, $filename is copy, $cellSize is copy, $basicColor is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getFontWidths_2($filename is copy, $fontSize is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::emulator::device::TrueTypeFontUtil', org::allbinary::emulator::device::TrueTypeFontUtil);

