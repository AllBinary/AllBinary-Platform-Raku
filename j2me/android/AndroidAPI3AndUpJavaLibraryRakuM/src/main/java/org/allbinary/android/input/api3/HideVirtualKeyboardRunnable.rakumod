# Generated Code Do Not Modify
# package org.allbinary.android.input.api3
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Runnable;
my $jci_HideVirtualKeyboardRunnable;

class org::allbinary::android::input::api3::HideVirtualKeyboardRunnable is java::lang::Object does java::lang::Runnable {
    has $.jf_logUtil is rw = Any;
    has $.jf_activity is rw = Any;

    submethod TWEAK() { $jci_HideVirtualKeyboardRunnable or org::allbinary::android::input::api3::HideVirtualKeyboardRunnable.jclinit; }

    method jclinit() {
        return if $jci_HideVirtualKeyboardRunnable;
        $jci_HideVirtualKeyboardRunnable = True;
    }

    method initFields_HideVirtualKeyboardRunnable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_HideVirtualKeyboardRunnable_1($activity is copy) {
        self.jinit_Object_0();
        self.initFields_HideVirtualKeyboardRunnable();
        $!jf_activity = $activity;
        self;
    }
    method run_0() {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        {
            my $inputMethodManager = $!jf_activity.getSystemService_1(JR.c('android::content::Context').jsget_INPUT_METHOD_SERVICE);
            my $viewCompositeInterface = $!jf_activity;
            if ((!($viewCompositeInterface).defined)) {
                JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2('Activity Null', self);
            }
            my $view = $viewCompositeInterface.getView_0();
            if ((!($view.getWindowToken_0()).defined)) {
                $!jf_logUtil.putF_3('Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window', self, $commonStrings.jf_RUN);
                return;
            }
            my $token = $view.getWindowToken_0();
            $inputMethodManager.hideSoftInputFromWindow_2($token, 0);
            CATCH { default {
                my $jcaughtN67689 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67689, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67689;
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN67689);
                }
            } }
        }
    }
}


JR.register('org::allbinary::android::input::api3::HideVirtualKeyboardRunnable', org::allbinary::android::input::api3::HideVirtualKeyboardRunnable);

