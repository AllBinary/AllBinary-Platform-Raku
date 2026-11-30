# Generated Code Do Not Modify
# package org.allbinary.android.input.api3
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Runnable;
my $jci_ShowVirtualKeyboardRunnable;

class org::allbinary::android::input::api3::ShowVirtualKeyboardRunnable is java::lang::Object does java::lang::Runnable {
    has $.jf_logUtil is rw = Any;
    has $.jf_activity is rw = Any;

    submethod TWEAK() { $jci_ShowVirtualKeyboardRunnable or org::allbinary::android::input::api3::ShowVirtualKeyboardRunnable.jclinit; }

    method jclinit() {
        return if $jci_ShowVirtualKeyboardRunnable;
        $jci_ShowVirtualKeyboardRunnable = True;
    }

    method initFields_ShowVirtualKeyboardRunnable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ShowVirtualKeyboardRunnable_1($activity is copy) {
        self.jinit_Object_0();
        self.initFields_ShowVirtualKeyboardRunnable();
        $!jf_activity = $activity;
        self;
    }
    method run_0() {
        {
            my $inputMethodManager = $!jf_activity.getSystemService_1(JR.c('android::content::Context').jsget_INPUT_METHOD_SERVICE);
            my $viewCompositeInterface = $!jf_activity;
            if ((!($viewCompositeInterface).defined)) {
                JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2('Activity Null', self);
            }
            my $view = $viewCompositeInterface.getView_0();
            $inputMethodManager.toggleSoftInputFromWindow_3($view.getWindowToken_0(), JR.c('android::view::inputmethod::InputMethodManager').jsget_SHOW_FORCED, 0);
            CATCH { default {
                my $jcaughtN67623 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67623, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67623;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN67623);
                }
            } }
        }
    }
}


JR.register('org::allbinary::android::input::api3::ShowVirtualKeyboardRunnable', org::allbinary::android::input::api3::ShowVirtualKeyboardRunnable);

