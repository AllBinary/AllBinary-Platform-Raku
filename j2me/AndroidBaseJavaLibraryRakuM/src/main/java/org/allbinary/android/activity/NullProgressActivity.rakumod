# Generated Code Do Not Modify
# package org.allbinary.android.activity
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::activity::ProgressActivityInterface;
my $jci_NullProgressActivity;
my $jsf_NullProgressActivity__NULL_PROGRESS_ACTIVITY = Any;

class org::allbinary::android::activity::NullProgressActivity is java::lang::Object does org::allbinary::android::activity::ProgressActivityInterface {

    submethod TWEAK() { $jci_NullProgressActivity or org::allbinary::android::activity::NullProgressActivity.jclinit; }

    method jclinit() {
        return if $jci_NullProgressActivity;
        $jci_NullProgressActivity = True;
        $jsf_NullProgressActivity__NULL_PROGRESS_ACTIVITY = JR.c('org::allbinary::android::activity::NullProgressActivity').new.jinit_NullProgressActivity_0();
    }
    method jsget_NULL_PROGRESS_ACTIVITY() is rw { $jci_NullProgressActivity or org::allbinary::android::activity::NullProgressActivity.jclinit; $jsf_NullProgressActivity__NULL_PROGRESS_ACTIVITY }

    method initFields_NullProgressActivity() {
        self;
    }

    method jinit_NullProgressActivity_0() {
        self.jinit_Object_0();
        self.initFields_NullProgressActivity();
        self;
    }
    method runOnUiThread_1($action is copy) {
    }
    method onDismissTitleProgressBar_0() {
    }
    method onShowTitleProgressBar_2($value is copy, $indeterminate is copy) {
    }
    method onTitleProgressBarSetProgress_1($value is copy) {
    }
}


JR.register('org::allbinary::android::activity::NullProgressActivity', org::allbinary::android::activity::NullProgressActivity);

