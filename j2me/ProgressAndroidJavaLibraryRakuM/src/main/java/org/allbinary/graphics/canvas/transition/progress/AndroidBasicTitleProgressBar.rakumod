# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::canvas::transition::progress::ProgressCanvas;
need org::allbinary::graphics::displayable::event::DisplayChangeEventListener;
my $jci_AndroidBasicTitleProgressBar;
my $jsf_AndroidBasicTitleProgressBar__RESOURCE = 'ProgressImage';
my $jsf_AndroidBasicTitleProgressBar__background = 0;

class org::allbinary::graphics::canvas::transition::progress::AndroidBasicTitleProgressBar is org::allbinary::graphics::canvas::transition::progress::ProgressCanvas does org::allbinary::graphics::displayable::event::DisplayChangeEventListener {
    has $.jf_showTitleProgressBarRunnable is rw = Any;
    has $.jf_dismissTitleProgressBarRunnable is rw = Any;
    has $.jf_titleProgressDialogPortionSetProgressRunnable is rw = Any;
    has $.jf_titleProgressDialogSetProgressRunnable is rw = Any;
    has $.jf_midletActivity is rw = Any;
    has $.jf_portion is rw = 0;
    has $.jf_IMAGE is rw = Any;
    has $.jf_image is rw = Any;
    has $.jf_animation is rw = Any;

    submethod TWEAK() { $jci_AndroidBasicTitleProgressBar or org::allbinary::graphics::canvas::transition::progress::AndroidBasicTitleProgressBar.jclinit; }

    method jclinit() {
        return if $jci_AndroidBasicTitleProgressBar;
        $jci_AndroidBasicTitleProgressBar = True;
        org::allbinary::graphics::canvas::transition::progress::ProgressCanvas.jclinit;
    }
    method jsget_RESOURCE() is rw { $jci_AndroidBasicTitleProgressBar or org::allbinary::graphics::canvas::transition::progress::AndroidBasicTitleProgressBar.jclinit; $jsf_AndroidBasicTitleProgressBar__RESOURCE }
    method jsget_background() is rw { $jci_AndroidBasicTitleProgressBar or org::allbinary::graphics::canvas::transition::progress::AndroidBasicTitleProgressBar.jclinit; $jsf_AndroidBasicTitleProgressBar__background }

    method initFields_AndroidBasicTitleProgressBar() {
        $!jf_showTitleProgressBarRunnable = JR.c('org::allbinary::thread::NullRunnable').getInstance_0();
        $!jf_dismissTitleProgressBarRunnable = JR.c('org::allbinary::thread::NullRunnable').getInstance_0();
        $!jf_titleProgressDialogPortionSetProgressRunnable = JR.c('org::allbinary::thread::NullRunnable').getInstance_0();
        $!jf_titleProgressDialogSetProgressRunnable = JR.c('org::allbinary::thread::NullRunnable').getInstance_0();
        $!jf_midletActivity = JR.c('org::allbinary::AndroidUtil').jsget_NULL_ACTIVITY;
        $!jf_portion = 0;
        $!jf_IMAGE = JR.newArray(4, Any);
        $!jf_image = JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE;
        $!jf_animation = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
        self;
    }
    method jinit_AndroidBasicTitleProgressBar_3($title is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_ProgressCanvas_3($title, $backgroundBasicColor, $foregroundBasicColor);
        self.initFields_AndroidBasicTitleProgressBar();
        self.init_0();
        JR.c('org::allbinary::graphics::displayable::event::DisplayChangeEventHandler').getInstance_0().addListenerInterface_1(self);
        my $size = $!jf_IMAGE.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $!jf_IMAGE[$index] = JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE;
        }
        }
        self;
    }
    method init_0() {
        {
            if (($jsf_AndroidBasicTitleProgressBar__background != 0)) {
                JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0().addResource_2($jsf_AndroidBasicTitleProgressBar__RESOURCE, $jsf_AndroidBasicTitleProgressBar__background);
                JR.c('org::allbinary::image::GameFeatureImageCacheFactory').init_0();
                $!jf_image = JR.c('org::allbinary::image::ImageCacheFactory').getInstance_0().getWithKey_1($jsf_AndroidBasicTitleProgressBar__RESOURCE);
            }
            CATCH { default {
                my $jcaughtN86630 = JR.caught($_);
                if (JR.instanceOf($jcaughtN86630, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN86630;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_INIT, $e);
                } else {
                    JR.throw($jcaughtN86630);
                }
            } }
        }
    }
    method initActivity_1($activity is copy) {
        {
            if ((!JR.same($!jf_midletActivity, $activity))) {
                $!jf_midletActivity = $activity;
                $!jf_showTitleProgressBarRunnable = JR.c('org::allbinary::graphics::canvas::transition::progress::ShowTitleProgressBarRunnable').new.jinit_ShowTitleProgressBarRunnable_2($!jf_midletActivity, self);
                $!jf_dismissTitleProgressBarRunnable = JR.c('org::allbinary::graphics::canvas::transition::progress::DismissTitleProgressBarRunnable').new.jinit_DismissTitleProgressBarRunnable_2($!jf_midletActivity, self);
                $!jf_titleProgressDialogSetProgressRunnable = JR.c('org::allbinary::graphics::canvas::transition::progress::TitleProgressBarSetProgressRunnable').new.jinit_TitleProgressBarSetProgressRunnable_2($!jf_midletActivity, self);
                $!jf_titleProgressDialogPortionSetProgressRunnable = JR.c('org::allbinary::graphics::canvas::transition::progress::TitleProgressBarPortionSetProgressRunnable').new.jinit_TitleProgressBarPortionSetProgressRunnable_2($!jf_midletActivity, self);
                self.loadProgressImages_0();
            }
            self.updateCurrent_0();
            CATCH { default {
                my $jcaughtN86969 = JR.caught($_);
                if (JR.instanceOf($jcaughtN86969, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN86969;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_INIT, $e);
                } else {
                    JR.throw($jcaughtN86969);
                }
            } }
        }
    }
    method updateCurrent_0() {
        {
            if ((!self.isBackground_0())) {
                $!jf_animation = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
            } elsif (($jsf_AndroidBasicTitleProgressBar__background != 0)) {
                my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
                my $currentImage = Any;
                if ($displayInfo.isPortrait_0()) {
                    $currentImage = self.getImage_1(0);
                } else {
                    $currentImage = self.getImage_1(2);
                }
                if ((!($currentImage).defined)) {
                    $!jf_animation = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
                } else {
                    $!jf_animation = JR.c('org::allbinary::animation::image::ImageAnimation').new.jinit_ImageAnimation_2($currentImage, JR.c('org::allbinary::animation::AnimationBehavior').getInstance_0());
                }
            }
            CATCH { default {
                my $jcaughtN87420 = JR.caught($_);
                if (JR.instanceOf($jcaughtN87420, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN87420;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_UPDATE, $e);
                } else {
                    JR.throw($jcaughtN87420);
                }
            } }
        }
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onDisplayChangeEvent_1($displayChangeEvent is copy) {
        {
            self.loadProgressImages_0();
            self.updateCurrent_0();
            CATCH { default {
                my $jcaughtN88100 = JR.caught($_);
                if (JR.instanceOf($jcaughtN88100, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN88100;
            self.jf_logUtil.putF_3((JR.s(self.jf_commonStrings.jf_EXCEPTION_LABEL) ~ JR.s(JR.c('org::allbinary::logic::java::exception::ExceptionUtil').getInstance_0().getStackTrace_1($e))), self, self.jf_canvasStrings.jf_ON_DISPLAY_CHANGE_EVENT);
            $!jf_animation = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
                } else {
                    JR.throw($jcaughtN88100);
                }
            } }
        }
    }
    method loadProgressImages_0() {
        {
            my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
            my $lastWidth = $displayInfo.getLastWidth_0();
            my $lastHeight = $displayInfo.getLastHeight_0();
            if ($displayInfo.isPortraitWH_2($lastWidth, $lastHeight)) {
                self.setImages_3(0, $lastWidth, $lastHeight);
            } else {
                self.setImages_3(2, $lastWidth, $lastHeight);
            }
            CATCH { default {
                my $jcaughtN88386 = JR.caught($_);
                if (JR.instanceOf($jcaughtN88386, JR.c('java::lang::IllegalArgumentException'))) {
                    my $e = $jcaughtN88386;
            self.jf_logUtil.putF_3((JR.s('IllegalArgumentException ') ~ JR.s(JR.c('org::allbinary::logic::java::exception::ExceptionUtil').getInstance_0().getStackTrace_1($e))), self, 'loadProgressImages');
            $!jf_animation = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
                } elsif (JR.instanceOf($jcaughtN88386, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN88386;
            self.jf_logUtil.putF_3((JR.s(self.jf_commonStrings.jf_EXCEPTION_LABEL) ~ JR.s(JR.c('org::allbinary::logic::java::exception::ExceptionUtil').getInstance_0().getStackTrace_1($e))), self, 'loadProgressImages');
            $!jf_animation = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
                } else {
                    JR.throw($jcaughtN88386);
                }
            } }
        }
    }
    method isInitialized_0() {
        if ((!JR.same($!jf_midletActivity, JR.c('org::allbinary::AndroidUtil').jsget_NULL_ACTIVITY))) {
            return True;
        } else {
            return False;
        }
    }
    method start_0() {
        {
            self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_START_METHOD_NAME);
            self.org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::start_0();
            $!jf_midletActivity.runOnUiThread_1($!jf_showTitleProgressBarRunnable);
            CATCH { default {
                my $jcaughtN89098 = JR.caught($_);
                if (JR.instanceOf($jcaughtN89098, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN89098;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_START_METHOD_NAME, $e);
                } else {
                    JR.throw($jcaughtN89098);
                }
            } }
        }
    }
    method end_0() {
        {
            self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_END_METHOD_NAME);
            $!jf_midletActivity.runOnUiThread_1($!jf_dismissTitleProgressBarRunnable);
            self.org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::end_0();
            CATCH { default {
                my $jcaughtN89370 = JR.caught($_);
                if (JR.instanceOf($jcaughtN89370, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN89370;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_END_METHOD_NAME, $e);
                } else {
                    JR.throw($jcaughtN89370);
                }
            } }
        }
    }
    method addEarlyPortion_3($value is copy, $text is copy, $index is copy) {
        {
            $!jf_portion = $value;
            self.org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::addEarlyPortion_3($value, $text, $index);
            if ((!JR.same($!jf_midletActivity, JR.c('org::allbinary::AndroidUtil').jsget_NULL_ACTIVITY))) {
                $!jf_midletActivity.runOnUiThread_1($!jf_titleProgressDialogPortionSetProgressRunnable);
            }
            CATCH { default {
                my $jcaughtN89642 = JR.caught($_);
                if (JR.instanceOf($jcaughtN89642, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN89642;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_ADD_PORTION, $e);
                } else {
                    JR.throw($jcaughtN89642);
                }
            } }
        }
    }
    method addPortion_3($value is copy, $text is copy, $index is copy) {
        {
            $!jf_portion = $value;
            self.org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::addPortion_3($value, $text, $index);
            $!jf_midletActivity.runOnUiThread_1($!jf_titleProgressDialogPortionSetProgressRunnable);
            CATCH { default {
                my $jcaughtN89987 = JR.caught($_);
                if (JR.instanceOf($jcaughtN89987, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN89987;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_ADD_PORTION, $e);
                } else {
                    JR.throw($jcaughtN89987);
                }
            } }
        }
    }
    method addNormalPortion_2($value is copy, $text is copy) {
        {
            $!jf_portion = $value;
            self.org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::addNormalPortion_2($value, $text);
            $!jf_midletActivity.runOnUiThread_1($!jf_titleProgressDialogPortionSetProgressRunnable);
            CATCH { default {
                my $jcaughtN90289 = JR.caught($_);
                if (JR.instanceOf($jcaughtN90289, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN90289;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_ADD_PORTION, $e);
                } else {
                    JR.throw($jcaughtN90289);
                }
            } }
        }
    }
    method setValue_1($value is copy) {
        {
            self.org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::setValue_1($value);
            $!jf_midletActivity.runOnUiThread_1($!jf_titleProgressDialogSetProgressRunnable);
            CATCH { default {
                my $jcaughtN90570 = JR.caught($_);
                if (JR.instanceOf($jcaughtN90570, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN90570;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'setValue', $e);
                } else {
                    JR.throw($jcaughtN90570);
                }
            } }
        }
    }
    method waitUntilDisplayed_0() {
    }
    method setImages_3($index is copy, $lastWidth is copy, $lastHeight is copy) {
        my $image = $!jf_image;
        if ((!JR.same($image, JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE))) {
            if (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0().jf_FULL_SCREEN)) {
                if ((JR.same($!jf_IMAGE[$index], JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE))) {
                    $!jf_IMAGE[$index] = JR.c('org::allbinary::media::image::ImageScaleUtil').getInstance_0().createImage2_7(JR.c('org::allbinary::image::ImageCacheFactory').getInstance_0(), $image, JR.f32($lastWidth), JR.f32($image.getWidth_0()), JR.f32(JR.f32($lastHeight) - 20.0e0), JR.f32($image.getHeight_0()), False);
                }
            } else {
                my $nextIndex = JR.i32($index + 1);
                if ((JR.same($!jf_IMAGE[$nextIndex], JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE))) {
                    $!jf_IMAGE[$nextIndex] = JR.c('org::allbinary::media::image::ImageScaleUtil').getInstance_0().createImage2_7(JR.c('org::allbinary::image::ImageCacheFactory').getInstance_0(), $image, JR.f32($lastWidth), JR.f32($image.getWidth_0()), JR.f32(JR.f32($lastHeight) - 28.0e0), JR.f32($image.getHeight_0()), False);
                }
            }
        }
    }
    method initOpenGL_1($graphics is copy) {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_INIT);
        $!jf_image = JR.c('org::allbinary::image::GameFeatureImageCacheFactory').getInstance_0().getWithKey_1($jsf_AndroidBasicTitleProgressBar__RESOURCE);
        my $preResourceImageUtil = JR.c('org::allbinary::image::PreResourceImageUtil').getInstance_0();
        my $size = $!jf_IMAGE.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            if ((!JR.same($!jf_IMAGE[$index], JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE))) {
                $!jf_IMAGE[$index] = $preResourceImageUtil.encapsulate_1($!jf_IMAGE[$index]);
            }
        }
        }
        self.updateCurrent_0();
    }
    method update_1($graphics is copy) {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_UPDATE);
        self.initOpenGL_1($graphics);
        $!jf_image = JR.c('org::allbinary::image::GameFeatureImageCacheFactory').getInstance_0().getWithKey_1($jsf_AndroidBasicTitleProgressBar__RESOURCE);
        my $preResourceImageUtil = JR.c('org::allbinary::image::PreResourceImageUtil').getInstance_0();
        my $size = $!jf_IMAGE.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            if ((!JR.same($!jf_IMAGE[$index], JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE))) {
                $preResourceImageUtil.update_2($graphics, $!jf_IMAGE[$index]);
            }
        }
        }
    }
    method getImage_1($index is copy) {
        my $image = JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE;
        if (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0().jf_FULL_SCREEN)) {
            $image = $!jf_IMAGE[$index];
        } else {
            $image = $!jf_IMAGE[JR.i32($index + 1)];
        }
        return $image;
    }
    method paint2_1($graphics is copy) {
        {
            $!jf_animation.paintXY_3($graphics, 0, 20);
            self.org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::paint2_1($graphics);
            CATCH { default {
                my $jcaughtN92796 = JR.caught($_);
                if (JR.instanceOf($jcaughtN92796, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN92796;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_canvasStrings.jf_PAINT, $e);
                } else {
                    JR.throw($jcaughtN92796);
                }
            } }
        }
    }
    method setBackgroundResource_1($background is copy) {
        $jci_AndroidBasicTitleProgressBar or org::allbinary::graphics::canvas::transition::progress::AndroidBasicTitleProgressBar.jclinit;
        $jsf_AndroidBasicTitleProgressBar__background = $background;
    }
    method setBackground_1($background is copy) {
        self.org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::setBackground_1($background);
        self.updateCurrent_0();
    }
    method setPortion_1($portion is copy) {
        $!jf_portion = $portion;
    }
    method getPortion_0() {
        return $!jf_portion;
    }
}


JR.register('org::allbinary::graphics::canvas::transition::progress::AndroidBasicTitleProgressBar', org::allbinary::graphics::canvas::transition::progress::AndroidBasicTitleProgressBar);

