# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable
use v6.d;
need JR;
need java::lang::Object;
my $jci_ScreenRelationalUtil;
my $jsf_ScreenRelationalUtil__instance = Any;

class org::allbinary::graphics::displayable::ScreenRelationalUtil is java::lang::Object {

    submethod TWEAK() { $jci_ScreenRelationalUtil or org::allbinary::graphics::displayable::ScreenRelationalUtil.jclinit; }

    method jclinit() {
        return if $jci_ScreenRelationalUtil;
        $jci_ScreenRelationalUtil = True;
        $jsf_ScreenRelationalUtil__instance = JR.c('org::allbinary::graphics::displayable::ScreenRelationalUtil').new.jinit_ScreenRelationalUtil_0();
    }
    method jsget_instance() is rw { $jci_ScreenRelationalUtil or org::allbinary::graphics::displayable::ScreenRelationalUtil.jclinit; $jsf_ScreenRelationalUtil__instance }

    method initFields_ScreenRelationalUtil() {
        self;
    }

    method jinit_ScreenRelationalUtil_0() {
        self.jinit_Object_0();
        self.initFields_ScreenRelationalUtil();
        self;
    }
    method getInstance_0() {
        $jci_ScreenRelationalUtil or org::allbinary::graphics::displayable::ScreenRelationalUtil.jclinit;
        return $jsf_ScreenRelationalUtil__instance;
    }
    method getScaleImage_1($image is copy) {
        return self.getScaleWH_2($image.getWidth_0(), $image.getHeight_0());
    }
    method getScaleWH_2($aWidth is copy, $aHeight is copy) {
        return self.getScaleWHA_3($aWidth, $aHeight, 20);
    }
    method getScaleWHA_3($aWidth is copy, $aHeight is copy, $add is copy) {
        my $displayInfoSingleton = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        my $last = $displayInfoSingleton.getLast_0();
        my $width = JR.f32($last[$displayInfoSingleton.jf_WIDTH]);
        my $height = JR.f32($last[$displayInfoSingleton.jf_HEIGHT]);
        my $largestSize = $width;
        if (($largestSize < $height)) {
            $largestSize = $height;
        }
        my $scale = JR.f32(JR.ddiv(($largestSize), JR.f32($aWidth)));
        return $scale;
    }
    method getScaledHeight_2($aWidth is copy, $aHeight is copy) {
        return JR.d2i((JR.f32(self.getScaleWH_2($aWidth, $aHeight) * JR.f32($aHeight))));
    }
    method getScaledHeightAdd_3($aWidth is copy, $aHeight is copy, $add is copy) {
        return JR.d2i((JR.f32(self.getScaleWHA_3($aWidth, $aHeight, $add) * JR.f32($aHeight))));
    }
}


JR.register('org::allbinary::graphics::displayable::ScreenRelationalUtil', org::allbinary::graphics::displayable::ScreenRelationalUtil);

