# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::canvas::transition::progress::ProgressCanvas;
need java::lang::Runnable;
need java::lang::Runnable;
need java::lang::Runnable;
need java::lang::Runnable;
my $jci_AndroidTitleProgressBar;
my $jci_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable;
my $jci_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable;
my $jci_AndroidTitleProgressBar_ShowTitleProgressBarRunnable;
my $jci_AndroidTitleProgressBar_DismissTitleProgressBarRunnable;

class org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar is org::allbinary::graphics::canvas::transition::progress::ProgressCanvas {
    has $.jf_showTitleProgressBarRunnable is rw = Any;
    has $.jf_dismissTitleProgressBarRunnable is rw = Any;
    has $.jf_progressDialogPortionSetProgressRunnable is rw = Any;
    has $.jf_progressDialogSetProgressRunnable is rw = Any;
    has $.jf_progressActivity is rw = Any;
    has $.jf_portion is rw = 0;

    submethod TWEAK() { $jci_AndroidTitleProgressBar or org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar.jclinit; }

    method jclinit() {
        return if $jci_AndroidTitleProgressBar;
        $jci_AndroidTitleProgressBar = True;
        org::allbinary::graphics::canvas::transition::progress::ProgressCanvas.jclinit;
    }

    method initFields_AndroidTitleProgressBar() {
        $!jf_showTitleProgressBarRunnable = JR.c('org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar_ShowTitleProgressBarRunnable').new.jinit_AndroidTitleProgressBar_ShowTitleProgressBarRunnable_1(self);
        $!jf_dismissTitleProgressBarRunnable = JR.c('org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar_DismissTitleProgressBarRunnable').new.jinit_AndroidTitleProgressBar_DismissTitleProgressBarRunnable_1(self);
        $!jf_progressDialogPortionSetProgressRunnable = JR.c('org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable').new.jinit_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable_1(self);
        $!jf_progressDialogSetProgressRunnable = JR.c('org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable').new.jinit_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable_1(self);
        $!jf_progressActivity = JR.c('org::allbinary::android::activity::NullProgressActivity').jsget_NULL_PROGRESS_ACTIVITY;
        $!jf_portion = 0;
        self;
    }
    method jinit_AndroidTitleProgressBar_3($title is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_ProgressCanvas_3($title, $backgroundBasicColor, $foregroundBasicColor);
        self.initFields_AndroidTitleProgressBar();
        self;
    }
    method init_1($activity is copy) {
        $!jf_progressActivity = $activity;
    }
    method isInitialized_0() {
        if ((!JR.same($!jf_progressActivity, JR.c('org::allbinary::android::activity::NullProgressActivity').jsget_NULL_PROGRESS_ACTIVITY))) {
            return True;
        } else {
            return False;
        }
    }
    method start_0() {
        {
            self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_START_METHOD_NAME);
            self.org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::start_0();
            $!jf_progressActivity.runOnUiThread_1($!jf_showTitleProgressBarRunnable);
            CATCH { default {
                my $jcaughtN82303 = JR.caught($_);
                if (JR.instanceOf($jcaughtN82303, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN82303;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_START_METHOD_NAME, $e);
                } else {
                    JR.throw($jcaughtN82303);
                }
            } }
        }
    }
    method end_0() {
        {
            self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_END_METHOD_NAME);
            $!jf_progressActivity.runOnUiThread_1($!jf_dismissTitleProgressBarRunnable);
            self.org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::end_0();
            CATCH { default {
                my $jcaughtN82579 = JR.caught($_);
                if (JR.instanceOf($jcaughtN82579, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN82579;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_END_METHOD_NAME, $e);
                } else {
                    JR.throw($jcaughtN82579);
                }
            } }
        }
    }
    method addPortion_3($value is copy, $text is copy, $index is copy) {
        {
            self.org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::addPortion_3($value, $text, $index);
            $!jf_portion = $value;
            $!jf_progressActivity.runOnUiThread_1($!jf_progressDialogPortionSetProgressRunnable);
            CATCH { default {
                my $jcaughtN82855 = JR.caught($_);
                if (JR.instanceOf($jcaughtN82855, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN82855;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_ADD_PORTION, $e);
                } else {
                    JR.throw($jcaughtN82855);
                }
            } }
        }
    }
    method addNormalPortion_2($value is copy, $text is copy) {
        {
            self.org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::addNormalPortion_2($value, $text);
            $!jf_portion = $value;
            $!jf_progressActivity.runOnUiThread_1($!jf_progressDialogPortionSetProgressRunnable);
            CATCH { default {
                my $jcaughtN83157 = JR.caught($_);
                if (JR.instanceOf($jcaughtN83157, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN83157;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_ADD_PORTION, $e);
                } else {
                    JR.throw($jcaughtN83157);
                }
            } }
        }
    }
    method setValue_1($value is copy) {
        {
            self.org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::setValue_1($value);
            $!jf_progressActivity.runOnUiThread_1($!jf_progressDialogSetProgressRunnable);
            CATCH { default {
                my $jcaughtN83438 = JR.caught($_);
                if (JR.instanceOf($jcaughtN83438, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN83438;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'setValue', $e);
                } else {
                    JR.throw($jcaughtN83438);
                }
            } }
        }
    }
    method waitUntilDisplayed_0() {
    }
    method paint_1($graphics is copy) {
    }
}

class org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable is java::lang::Object does java::lang::Runnable {
    has $.jf_androidTitleProgressBar is rw = Any;

    submethod TWEAK() { $jci_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable or org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jclinit; }

    method jclinit() {
        return if $jci_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable;
        $jci_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable = True;
    }

    method initFields_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable() {
        self;
    }
        method jinit_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable_1($androidTitleProgressBar is copy) {
            self.jinit_Object_0();
            self.initFields_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable();
            $!jf_androidTitleProgressBar = $androidTitleProgressBar;
            self;
        }
        method run_0() {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            {
                my $value = JR.d2i($!jf_androidTitleProgressBar.getValue_0());
                $!jf_androidTitleProgressBar.jf_progressActivity.onTitleProgressBarSetProgress_1($value);
                CATCH { default {
                    my $jcaughtN80086 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN80086, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN80086;
                $logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                    } else {
                        JR.throw($jcaughtN80086);
                    }
                } }
            }
        }
}

class org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable is java::lang::Object does java::lang::Runnable {
    has $.jf_androidTitleProgressBar is rw = Any;

    submethod TWEAK() { $jci_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable or org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jclinit; }

    method jclinit() {
        return if $jci_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable;
        $jci_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable = True;
    }

    method initFields_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable() {
        self;
    }
        method jinit_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable_1($androidTitleProgressBar is copy) {
            self.jinit_Object_0();
            self.initFields_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable();
            $!jf_androidTitleProgressBar = $androidTitleProgressBar;
            self;
        }
        method run_0() {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            {
                my $value = JR.d2i((($!jf_androidTitleProgressBar.getValue_0() + JR.ddiv($!jf_androidTitleProgressBar.getMaxValue_0(), $!jf_androidTitleProgressBar.jf_portion))));
                $!jf_androidTitleProgressBar.jf_progressActivity.onTitleProgressBarSetProgress_1($value);
                CATCH { default {
                    my $jcaughtN80556 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN80556, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN80556;
                $logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                    } else {
                        JR.throw($jcaughtN80556);
                    }
                } }
            }
        }
}

class org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar_ShowTitleProgressBarRunnable is java::lang::Object does java::lang::Runnable {
    has $.jf_androidTitleProgressBar is rw = Any;

    submethod TWEAK() { $jci_AndroidTitleProgressBar_ShowTitleProgressBarRunnable or org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jclinit; }

    method jclinit() {
        return if $jci_AndroidTitleProgressBar_ShowTitleProgressBarRunnable;
        $jci_AndroidTitleProgressBar_ShowTitleProgressBarRunnable = True;
    }

    method initFields_AndroidTitleProgressBar_ShowTitleProgressBarRunnable() {
        self;
    }
        method jinit_AndroidTitleProgressBar_ShowTitleProgressBarRunnable_1($androidTitleProgressBar is copy) {
            self.jinit_Object_0();
            self.initFields_AndroidTitleProgressBar_ShowTitleProgressBarRunnable();
            $!jf_androidTitleProgressBar = $androidTitleProgressBar;
            self;
        }
        method run_0() {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            {
                my $maxValue = JR.d2i($!jf_androidTitleProgressBar.getMaxValue_0());
                $!jf_androidTitleProgressBar.jf_progressActivity.onShowTitleProgressBar_2($maxValue, False);
                CATCH { default {
                    my $jcaughtN81078 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN81078, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN81078;
                $logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                    } else {
                        JR.throw($jcaughtN81078);
                    }
                } }
            }
        }
}

class org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar_DismissTitleProgressBarRunnable is java::lang::Object does java::lang::Runnable {
    has $.jf_androidTitleProgressBar is rw = Any;

    submethod TWEAK() { $jci_AndroidTitleProgressBar_DismissTitleProgressBarRunnable or org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jclinit; }

    method jclinit() {
        return if $jci_AndroidTitleProgressBar_DismissTitleProgressBarRunnable;
        $jci_AndroidTitleProgressBar_DismissTitleProgressBarRunnable = True;
    }

    method initFields_AndroidTitleProgressBar_DismissTitleProgressBarRunnable() {
        self;
    }
        method jinit_AndroidTitleProgressBar_DismissTitleProgressBarRunnable_1($androidTitleProgressBar is copy) {
            self.jinit_Object_0();
            self.initFields_AndroidTitleProgressBar_DismissTitleProgressBarRunnable();
            $!jf_androidTitleProgressBar = $androidTitleProgressBar;
            self;
        }
        method run_0() {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            {
                $!jf_androidTitleProgressBar.jf_progressActivity.onDismissTitleProgressBar_0();
                CATCH { default {
                    my $jcaughtN81552 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN81552, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN81552;
                $logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                    } else {
                        JR.throw($jcaughtN81552);
                    }
                } }
            }
        }
}


JR.register('org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar', org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar);
JR.register('org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable', org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable);
JR.register('org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable', org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable);
JR.register('org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar_ShowTitleProgressBarRunnable', org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar_ShowTitleProgressBarRunnable);
JR.register('org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar_DismissTitleProgressBarRunnable', org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar_DismissTitleProgressBarRunnable);

