# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable
use v6.d;
need JR;
need java::lang::Object;
my $jci_DisplayInfoSingleton;
my $jsf_DisplayInfoSingleton__SINGLETON = Any;

class org::allbinary::graphics::displayable::DisplayInfoSingleton is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonLabels is rw = Any;
    has $.jf_commonSeps is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_ORIENTATION is rw = Any;
    has $.jf_ADJUSTING_FOR_SCALING_IN_PORTRAIT is rw = Any;
    has $.jf_ADJUSTING_FOR_SCALING_IN_LANDSCAPE is rw = Any;
    has $.jf_last is rw = Any;
    has $.jf_lastHalf is rw = Any;
    has $.jf_full is rw = Any;
    has $.jf_top is rw = 0;
    has $.jf_left is rw = 0;
    has $.jf_xOffset is rw = 0;
    has $.jf_yOffset is rw = 0;
    has $.jf_scaleLargestTo is rw = 0e0;
    has $.jf_WIDTH is rw = 0;
    has $.jf_HEIGHT is rw = 0;
    has $.jf_CUSTOM_WIDTH is rw = 0;
    has $.jf_CUSTOM_HEIGHT is rw = 0;
    has $.jf_scalableListener is rw = Any;
    has $.jf_displayRatio is rw = 0e0;
    has $.jf_ratio is rw = 0e0;
    has $.jf_SET_LAST_SIZE_METHOD_NAME is rw = Any;
    has $.jf_FULL_WIDTH is rw = Any;
    has $.jf_FULL_HEIGHT is rw = Any;
    has $.jf_LAST_WIDTH is rw = Any;
    has $.jf_LAST_HEIGHT is rw = Any;
    has $.jf_PORTRAIT is rw = Any;
    has $.jf_LANDSCAPE is rw = Any;
    has $.jf_displayChangeEvent is rw = Any;
    has $.jf_FIRE_METHOD_NAME is rw = Any;
    has $.jf_REASON is rw = Any;
    has $.jf_UPDATE_FROM_ORIENTATION_CHANGE is rw = Any;
    has $.jf_list is rw = Any;
    has $.jf_DISPLAY_INFO is rw = Any;
    has $.jf_FULL is rw = Any;
    has $.jf_LAST is rw = Any;
    has $.jf_LAST_HALF is rw = Any;

    submethod TWEAK() { $jci_DisplayInfoSingleton or org::allbinary::graphics::displayable::DisplayInfoSingleton.jclinit; }

    method jclinit() {
        return if $jci_DisplayInfoSingleton;
        $jci_DisplayInfoSingleton = True;
        $jsf_DisplayInfoSingleton__SINGLETON = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').new.jinit_DisplayInfoSingleton_0();
    }
    method jsget_SINGLETON() is rw { $jci_DisplayInfoSingleton or org::allbinary::graphics::displayable::DisplayInfoSingleton.jclinit; $jsf_DisplayInfoSingleton__SINGLETON }

    method initFields_DisplayInfoSingleton() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonLabels = JR.c('org::allbinary::string::CommonLabels').getInstance_0();
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_ORIENTATION = 'ORIENTATION';
        $!jf_ADJUSTING_FOR_SCALING_IN_PORTRAIT = 'Adjusting for Scaling in portrait display ratio: ';
        $!jf_ADJUSTING_FOR_SCALING_IN_LANDSCAPE = 'Adjusting for Scaling in landscape display ratio: ';
        $!jf_last = JR.newArray(4, 0);
        $!jf_lastHalf = JR.newArray(4, 0);
        $!jf_full = JR.newArray(4, 0);
        $!jf_WIDTH = 0;
        $!jf_HEIGHT = 1;
        $!jf_CUSTOM_WIDTH = 2;
        $!jf_CUSTOM_HEIGHT = 3;
        $!jf_scalableListener = JR.c('org::allbinary::graphics::displayable::BaseScalable').new.jinit_BaseScalable_0();
        $!jf_ratio = JR.f32(1.0e0);
        $!jf_SET_LAST_SIZE_METHOD_NAME = 'setLastSize';
        $!jf_FULL_WIDTH = ' FullWidth: ';
        $!jf_FULL_HEIGHT = ' FullHeight: ';
        $!jf_LAST_WIDTH = 'LastWidth: ';
        $!jf_LAST_HEIGHT = ' LastHeight: ';
        $!jf_PORTRAIT = 'Portrait';
        $!jf_LANDSCAPE = 'Landscape';
        $!jf_displayChangeEvent = JR.c('org::allbinary::graphics::displayable::event::DisplayChangeEvent').new.jinit_DisplayChangeEvent_1(self);
        $!jf_FIRE_METHOD_NAME = 'fire';
        $!jf_REASON = 'reason: ';
        $!jf_UPDATE_FROM_ORIENTATION_CHANGE = 'Updating from Orientation Change ';
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_DISPLAY_INFO = 'Display Info: ';
        $!jf_FULL = 'full';
        $!jf_LAST = 'last';
        $!jf_LAST_HALF = 'lastHalf';
        self;
    }
    method getInstance_0() {
        $jci_DisplayInfoSingleton or org::allbinary::graphics::displayable::DisplayInfoSingleton.jclinit;
        return $jsf_DisplayInfoSingleton__SINGLETON;
    }
    method jinit_DisplayInfoSingleton_0() {
        self.jinit_Object_0();
        self.initFields_DisplayInfoSingleton();
        my $size = $!jf_last.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $!jf_last[$index] = 0;
            $!jf_lastHalf[$index] = 0;
            $!jf_full[$index] = 0;
        }
        }
        if (JR.c('org::allbinary::AndroidUtil').isAndroid_0()) {
            $!jf_scaleLargestTo = 640.0e0;
        } else {
            $!jf_scaleLargestTo = 1080.0e0;
        }
        self;
    }
    method getLastHalf_0() {
        return $!jf_lastHalf;
    }
    method getLast_0() {
        return $!jf_last;
    }
    method getFull_0() {
        return $!jf_full;
    }
    method getScaleLargestTo_0() {
        return $!jf_scaleLargestTo;
    }
    method setScaleLargestTo_1($scaleLargestTo is copy) {
        $!jf_scaleLargestTo = JR.f32($scaleLargestTo);
    }
    method setLastSize_3($aLastWidth is copy, $aLastHeight is copy, $reason is copy) {
        if ((($!jf_full[$!jf_WIDTH] != $aLastWidth) || ($!jf_full[$!jf_HEIGHT] != $aLastHeight))) {
            self.setLastSizeForce_3($aLastWidth, $aLastHeight, $reason);
        }
    }
    method setLastSizeForce_3($aLastWidth is copy, $aLastHeight is copy, $reason is copy) {
        my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $!jf_logUtil.putF_3($stringMaker.append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START_LABEL).append_1($reason).toString_0(), self, $!jf_SET_LAST_SIZE_METHOD_NAME);
        my $aFullWidth = $aLastWidth;
        my $aFullHeight = $aLastHeight;
        $stringMaker.delete_2(0, $stringMaker.length_0());
        $!jf_logUtil.putF_3($stringMaker.append_1($!jf_FULL_WIDTH).appendint_1($aFullWidth).append_1($!jf_FULL_HEIGHT).appendint_1($aFullHeight).append_1(self.toString_0()).toString_0(), self, $!jf_SET_LAST_SIZE_METHOD_NAME);
        my $operatingSystemInterface = JR.c('org::allbinary::logic::system::os::OperatingSystemFactory').getInstance_0().getOperatingSystemInstance_0();
        if ($operatingSystemInterface.isOverScan_0()) {
            $aLastWidth = JR.idiv(JR.i32($aLastWidth * $operatingSystemInterface.getOverScanXPercent_0()), 100);
            $aLastHeight = JR.idiv(JR.i32($aLastHeight * $operatingSystemInterface.getOverScanYPercent_0()), 100);
        }
        if ($operatingSystemInterface.isScalable_0()) {
            if (self.isPortraitWH_2($aLastWidth, $aLastHeight)) {
                if ((JR.f32($aLastHeight) > $!jf_scaleLargestTo)) {
                    $!jf_displayRatio = JR.f32(JR.ddiv($!jf_scaleLargestTo, JR.f32($aLastHeight)));
                    $!jf_ratio = JR.f32(JR.ddiv(JR.f32($aLastHeight), $!jf_scaleLargestTo));
                    $stringMaker.delete_2(0, $stringMaker.length_0());
                    $!jf_logUtil.putF_3($stringMaker.append_1($!jf_ADJUSTING_FOR_SCALING_IN_PORTRAIT).appendfloat_1($!jf_displayRatio).toString_0(), self, $!jf_SET_LAST_SIZE_METHOD_NAME);
                    $aLastWidth = JR.d2i((JR.f32(JR.f32($aLastWidth) * $!jf_displayRatio)));
                    $aLastHeight = JR.d2i((JR.f32(JR.f32($aLastHeight) * $!jf_displayRatio)));
                    $!jf_scalableListener.scale_1($!jf_ratio);
                } else {
                    $!jf_ratio = JR.f32(1.0e0);
                    $!jf_scalableListener.scale_1($!jf_ratio);
                }
            } else {
                if ((JR.f32($aLastWidth) > $!jf_scaleLargestTo)) {
                    $!jf_displayRatio = JR.f32(JR.ddiv($!jf_scaleLargestTo, JR.f32($aLastWidth)));
                    $!jf_ratio = JR.f32(JR.ddiv(JR.f32($aLastWidth), $!jf_scaleLargestTo));
                    $stringMaker.delete_2(0, $stringMaker.length_0());
                    $!jf_logUtil.putF_3($stringMaker.append_1($!jf_ADJUSTING_FOR_SCALING_IN_LANDSCAPE).appendfloat_1($!jf_displayRatio).toString_0(), self, $!jf_SET_LAST_SIZE_METHOD_NAME);
                    $aLastWidth = JR.d2i((JR.f32(JR.f32($aLastWidth) * $!jf_displayRatio)));
                    $aLastHeight = JR.d2i((JR.f32(JR.f32($aLastHeight) * $!jf_displayRatio)));
                    $!jf_scalableListener.scale_1($!jf_ratio);
                } else {
                    $!jf_ratio = JR.f32(1.0e0);
                    $!jf_scalableListener.scale_1($!jf_ratio);
                }
            }
        }
        $stringMaker.delete_2(0, $stringMaker.length_0());
        $!jf_logUtil.putF_3($stringMaker.append_1($!jf_LAST_WIDTH).appendint_1($aLastWidth).append_1($!jf_LAST_HEIGHT).appendint_1($aLastHeight).toString_0(), self, $!jf_SET_LAST_SIZE_METHOD_NAME);
        $!jf_xOffset = JR.i32($aFullWidth - $aLastWidth);
        $!jf_yOffset = JR.i32($aFullHeight - $aLastHeight);
        $!jf_left = $!jf_scalableListener.getLeft_1($!jf_xOffset);
        $!jf_top = $!jf_scalableListener.getTop_1($!jf_yOffset);
        $!jf_full[$!jf_WIDTH] = $aFullWidth;
        $!jf_full[$!jf_HEIGHT] = $aFullHeight;
        $!jf_last[$!jf_WIDTH] = $aLastWidth;
        $!jf_lastHalf[$!jf_WIDTH] = (JR.shr($!jf_last[$!jf_WIDTH], 1));
        $!jf_last[$!jf_HEIGHT] = $aLastHeight;
        $!jf_lastHalf[$!jf_HEIGHT] = (JR.shr($!jf_last[$!jf_HEIGHT], 1));
        JR.c('org::allbinary::graphics::threed::SWTJOGLProcessor').getInstance_0().setCustom_3($aLastWidth, $aLastHeight, $!jf_ratio);
        self.add_1($!jf_SET_LAST_SIZE_METHOD_NAME);
    }
    method isPortraitWH_2($lastWidth is copy, $lastHeight is copy) {
        if (($lastHeight > $lastWidth)) {
            return True;
        } else {
            return False;
        }
    }
    method isPortrait_0() {
        return self.isPortraitWH_2($!jf_last[$!jf_WIDTH], $!jf_last[$!jf_HEIGHT]);
    }
    method add_1($reason is copy) {
        my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $!jf_logUtil.putF_3($stringMaker.append_1($!jf_REASON).append_1($reason).toString_0(), self, $!jf_FIRE_METHOD_NAME);
        $stringMaker.delete_2(0, $stringMaker.length_0());
        $!jf_logUtil.putF_3(self.toStringAppend_1($stringMaker), self, $!jf_FIRE_METHOD_NAME);
        $!jf_list.add_1($reason);
    }
    method process_0() {
        {
            if (($!jf_list.size_0() > 0)) {
                self.processForced_0();
            }
            $!jf_list.clear_0();
            CATCH { default {
                my $jcaughtN83348 = JR.caught($_);
                if (JR.instanceOf($jcaughtN83348, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN83348;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_FIRE_METHOD_NAME, $e);
                } else {
                    JR.throw($jcaughtN83348);
                }
            } }
        }
    }
    method processForced_0() {
        {
            my $swtJOGLProcessor = JR.c('org::allbinary::graphics::threed::SWTJOGLProcessor').getInstance_0();
            $swtJOGLProcessor.clear_0();
            JR.c('org::allbinary::graphics::displayable::event::DisplayChangeEventHandler').getInstance_0().fireEvent_1($!jf_displayChangeEvent);
            JR.c('org::allbinary::graphics::displayable::event::LastDisplayChangeEventHandler').getInstance_0().fireEvent_1($!jf_displayChangeEvent);
            $swtJOGLProcessor.onSurfaceChanged_0();
            CATCH { default {
                my $jcaughtN83556 = JR.caught($_);
                if (JR.instanceOf($jcaughtN83556, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN83556;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_FIRE_METHOD_NAME, $e);
                } else {
                    JR.throw($jcaughtN83556);
                }
            } }
        }
    }
    method update_2($displayable is copy, $reason is copy) {
        my $aLastWidth = $displayable.getWidth_0();
        my $aLastHeight = $displayable.getHeight_0();
        my $aFullWidth = $aLastWidth;
        my $aFullHeight = $aLastHeight;
        my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $!jf_logUtil.putF_3($stringMaker.append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START_LABEL).append_1($reason).append_1($!jf_LAST_WIDTH).appendint_1($aLastWidth).append_1($!jf_LAST_HEIGHT).appendint_1($aLastHeight).append_1($!jf_commonSeps.jf_SPACE).append_1(self.toString_0()).toString_0(), self, $!jf_commonStrings.jf_UPDATE);
        if ((($aLastWidth > 0) && ($aLastHeight > 0))) {
            my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
            my $openGLFeatureFactory = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0();
            if ((((!$features.isDefault_1($openGLFeatureFactory.jf_OPENGL)) || ($!jf_last[$!jf_WIDTH] != $aLastWidth)) || ($!jf_last[$!jf_HEIGHT] != $aLastHeight))) {
                $stringMaker.delete_2(0, $stringMaker.length_0());
                $!jf_logUtil.putF_3($stringMaker.append_1($!jf_UPDATE_FROM_ORIENTATION_CHANGE).toString_0(), self, $!jf_commonStrings.jf_UPDATE);
                my $operatingSystemInterface = JR.c('org::allbinary::logic::system::os::OperatingSystemFactory').getInstance_0().getOperatingSystemInstance_0();
                if ($operatingSystemInterface.isOverScan_0()) {
                    $aLastWidth = JR.idiv(JR.i32($aLastWidth * $operatingSystemInterface.getOverScanXPercent_0()), 100);
                    $aLastHeight = JR.idiv(JR.i32($aLastHeight * $operatingSystemInterface.getOverScanYPercent_0()), 100);
                }
                if ($operatingSystemInterface.isScalable_0()) {
                    if (self.isPortraitWH_2($aLastWidth, $aLastHeight)) {
                        if ((JR.f32($aLastHeight) > $!jf_scaleLargestTo)) {
                            $!jf_displayRatio = JR.f32(JR.ddiv($!jf_scaleLargestTo, JR.f32($aLastHeight)));
                            $!jf_ratio = JR.f32(JR.ddiv(JR.f32($aLastHeight), $!jf_scaleLargestTo));
                            $stringMaker.delete_2(0, $stringMaker.length_0());
                            $!jf_logUtil.putF_3($stringMaker.append_1($!jf_ADJUSTING_FOR_SCALING_IN_PORTRAIT).appendfloat_1($!jf_displayRatio).toString_0(), self, $!jf_commonStrings.jf_UPDATE);
                            $aLastWidth = JR.d2i((JR.f32(JR.f32($aLastWidth) * $!jf_displayRatio)));
                            $aLastHeight = JR.d2i((JR.f32(JR.f32($aLastHeight) * $!jf_displayRatio)));
                            $!jf_scalableListener.scale_1($!jf_ratio);
                        } else {
                            $!jf_ratio = JR.f32(1.0e0);
                            $!jf_scalableListener.scale_1($!jf_ratio);
                        }
                    } else {
                        if ((JR.f32($aLastWidth) > $!jf_scaleLargestTo)) {
                            $!jf_displayRatio = JR.f32(JR.ddiv($!jf_scaleLargestTo, JR.f32($aLastWidth)));
                            $!jf_ratio = JR.f32(JR.ddiv(JR.f32($aLastWidth), $!jf_scaleLargestTo));
                            $stringMaker.delete_2(0, $stringMaker.length_0());
                            $!jf_logUtil.putF_3($stringMaker.append_1($!jf_ADJUSTING_FOR_SCALING_IN_LANDSCAPE).appendfloat_1($!jf_displayRatio).toString_0(), self, $!jf_commonStrings.jf_UPDATE);
                            $aLastWidth = JR.d2i((JR.f32(JR.f32($aLastWidth) * $!jf_displayRatio)));
                            $aLastHeight = JR.d2i((JR.f32(JR.f32($aLastHeight) * $!jf_displayRatio)));
                            $!jf_scalableListener.scale_1($!jf_ratio);
                        } else {
                            $!jf_ratio = JR.f32(1.0e0);
                            $!jf_scalableListener.scale_1($!jf_ratio);
                        }
                    }
                }
                $stringMaker.delete_2(0, $stringMaker.length_0());
                $!jf_logUtil.putF_3($stringMaker.append_1($!jf_UPDATE_FROM_ORIENTATION_CHANGE).append_1($!jf_LAST_WIDTH).appendint_1($aLastWidth).append_1($!jf_LAST_HEIGHT).appendint_1($aLastHeight).toString_0(), self, $!jf_commonStrings.jf_UPDATE);
                $!jf_xOffset = JR.i32($aFullWidth - $aLastWidth);
                $!jf_yOffset = JR.i32($aFullHeight - $aLastHeight);
                $!jf_left = $!jf_scalableListener.getLeft_1($!jf_xOffset);
                $!jf_top = $!jf_scalableListener.getTop_1($!jf_yOffset);
                $!jf_full[$!jf_WIDTH] = $aFullWidth;
                $!jf_full[$!jf_HEIGHT] = $aFullHeight;
                $!jf_last[$!jf_WIDTH] = $aLastWidth;
                $!jf_lastHalf[$!jf_WIDTH] = (JR.shr($!jf_last[$!jf_WIDTH], 1));
                $!jf_last[$!jf_HEIGHT] = $aLastHeight;
                $!jf_lastHalf[$!jf_HEIGHT] = (JR.shr($!jf_last[$!jf_HEIGHT], 1));
                JR.c('org::allbinary::graphics::threed::SWTJOGLProcessor').getInstance_0().setCustom_3($aLastWidth, $aLastHeight, $!jf_ratio);
                self.add_1($!jf_commonStrings.jf_UPDATE);
            }
        }
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        return self.toStringAppend_1($stringBuffer);
    }
    method toStringAppend_1($stringBuffer is copy) {
        $stringBuffer.append_1($!jf_DISPLAY_INFO);
        $stringBuffer.append_1($!jf_FULL);
        $stringBuffer.append_1($!jf_commonLabels.jf_WIDTH_LABEL);
        $stringBuffer.appendint_1($!jf_full[$!jf_WIDTH]);
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1($!jf_FULL);
        $stringBuffer.append_1($!jf_commonLabels.jf_HEIGHT_LABEL);
        $stringBuffer.appendint_1($!jf_full[$!jf_HEIGHT]);
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1($!jf_LAST);
        $stringBuffer.append_1($!jf_commonLabels.jf_WIDTH_LABEL);
        $stringBuffer.appendint_1($!jf_last[$!jf_WIDTH]);
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1($!jf_LAST);
        $stringBuffer.append_1($!jf_commonLabels.jf_HEIGHT_LABEL);
        $stringBuffer.appendint_1($!jf_last[$!jf_HEIGHT]);
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1($!jf_LAST_HALF);
        $stringBuffer.append_1($!jf_commonLabels.jf_WIDTH_LABEL);
        $stringBuffer.appendint_1($!jf_lastHalf[$!jf_WIDTH]);
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1($!jf_LAST_HALF);
        $stringBuffer.append_1($!jf_commonLabels.jf_HEIGHT_LABEL);
        $stringBuffer.appendint_1($!jf_lastHalf[$!jf_HEIGHT]);
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1((self.isPortrait_0() ?? $!jf_PORTRAIT !! $!jf_LANDSCAPE));
        return $stringBuffer.toString_0();
    }
    method getTop_0() {
        return $!jf_top;
    }
    method getLeft_0() {
        return $!jf_left;
    }
    method getLastWidth_0() {
        return $!jf_last[$!jf_WIDTH];
    }
    method getLastHeight_0() {
        return $!jf_last[$!jf_HEIGHT];
    }
    method getLastHalfWidth_0() {
        return $!jf_lastHalf[$!jf_WIDTH];
    }
    method getLastHalfHeight_0() {
        return $!jf_lastHalf[$!jf_HEIGHT];
    }
    method getCustomLastWidth_0() {
        return $!jf_last[$!jf_CUSTOM_WIDTH];
    }
    method getCustomLastHeight_0() {
        return $!jf_last[$!jf_CUSTOM_HEIGHT];
    }
    method getRawLastWidth_0() {
        return $!jf_last[$!jf_WIDTH];
    }
    method getRawLastHeight_0() {
        return $!jf_last[$!jf_HEIGHT];
    }
    method setCustom_2($width is copy, $height is copy) {
        $!jf_last[$!jf_CUSTOM_WIDTH] = $width;
        $!jf_lastHalf[$!jf_CUSTOM_WIDTH] = (JR.shr($!jf_last[$!jf_CUSTOM_WIDTH], 1));
        $!jf_last[$!jf_CUSTOM_HEIGHT] = $height;
        $!jf_lastHalf[$!jf_CUSTOM_HEIGHT] = (JR.shr($!jf_last[$!jf_CUSTOM_HEIGHT], 1));
    }
    method setScalableListener_1($scalableListener is copy) {
        $!jf_scalableListener = $scalableListener;
    }
    method getScalableListener_0() {
        return $!jf_scalableListener;
    }
    method getRatio_0() {
        return $!jf_ratio;
    }
    method getDisplayRatio_0() {
        return $!jf_displayRatio;
    }
    method setOffset_2($left is copy, $top is copy) {
        $!jf_left = $left;
    }
    method getxOffset_0() {
        return $!jf_xOffset;
    }
    method getyOffset_0() {
        return $!jf_yOffset;
    }
}


JR.register('org::allbinary::graphics::displayable::DisplayInfoSingleton', org::allbinary::graphics::displayable::DisplayInfoSingleton);

