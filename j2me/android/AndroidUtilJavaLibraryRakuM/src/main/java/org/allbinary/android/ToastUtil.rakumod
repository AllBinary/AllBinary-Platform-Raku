# Generated Code Do Not Modify
# package org.allbinary.android
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Runnable;
my $jci_ToastUtil;
my $jsf_ToastUtil__instance = Any;
my $jci_ToastUtil_MakeToast;

class org::allbinary::android::ToastUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_ToastUtil or org::allbinary::android::ToastUtil.jclinit; }

    method jclinit() {
        return if $jci_ToastUtil;
        $jci_ToastUtil = True;
        $jsf_ToastUtil__instance = JR.c('org::allbinary::android::ToastUtil').new.jinit_ToastUtil_0();
    }
    method jsget_instance() is rw { $jci_ToastUtil or org::allbinary::android::ToastUtil.jclinit; $jsf_ToastUtil__instance }

    method initFields_ToastUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_ToastUtil_0() {
        self.jinit_Object_0();
        self.initFields_ToastUtil();
        self;
    }
    method getInstance_0() {
        $jci_ToastUtil or org::allbinary::android::ToastUtil.jclinit;
        return $jsf_ToastUtil__instance;
    }
    method makeToast_4($view is copy, $context is copy, $message is copy, $time is copy) {
        $view.post_1(JR.c('org::allbinary::android::ToastUtil_MakeToast').new.jinit_ToastUtil_MakeToast_3($context, $message, $time));
    }
}

class org::allbinary::android::ToastUtil_MakeToast is java::lang::Object does java::lang::Runnable {
    has $.jf_context is rw = Any;
    has $.jf_string is rw = Any;
    has $.jf_time is rw = 0;

    submethod TWEAK() { $jci_ToastUtil_MakeToast or org::allbinary::android::ToastUtil_MakeToast.jclinit; }

    method jclinit() {
        return if $jci_ToastUtil_MakeToast;
        $jci_ToastUtil_MakeToast = True;
    }

    method initFields_ToastUtil_MakeToast() {
        self;
    }
        method jinit_ToastUtil_MakeToast_3($context is copy, $string is copy, $time is copy) {
            self.jinit_Object_0();
            self.initFields_ToastUtil_MakeToast();
            $!jf_context = $context;
            $!jf_string = $string;
            $!jf_time = $time;
            self;
        }
        method run_0() {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            {
                JR.c('android::widget::Toast').makeText_3($!jf_context, $!jf_string, $!jf_time).show_0();
                CATCH { default {
                    my $jcaughtN68017 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN68017, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN68017;
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                    } else {
                        JR.throw($jcaughtN68017);
                    }
                } }
            }
        }
}


JR.register('org::allbinary::android::ToastUtil', org::allbinary::android::ToastUtil);
JR.register('org::allbinary::android::ToastUtil_MakeToast', org::allbinary::android::ToastUtil_MakeToast);

