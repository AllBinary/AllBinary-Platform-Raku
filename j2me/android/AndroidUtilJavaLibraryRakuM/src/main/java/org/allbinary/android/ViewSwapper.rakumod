# Generated Code Do Not Modify
# package org.allbinary.android
use v6.d;
need JR;
need java::lang::Object;
my $jci_ViewSwapper;
my $jsf_ViewSwapper__NULL_VIEW_ARRAY = Any;

class org::allbinary::android::ViewSwapper is java::lang::Object {
    has $.jf_rootViewId is rw = 0;
    has $.jf_activity is rw = Any;
    has $.jf_currentMainViewId is rw = 0;
    has $.jf_mainViewArray is rw = Any;
    has $.jf_topViewArray is rw = Any;

    submethod TWEAK() { $jci_ViewSwapper or org::allbinary::android::ViewSwapper.jclinit; }

    method jclinit() {
        return if $jci_ViewSwapper;
        $jci_ViewSwapper = True;
        $jsf_ViewSwapper__NULL_VIEW_ARRAY = JR.newArray(0, Any);
    }
    method jsget_NULL_VIEW_ARRAY() is rw { $jci_ViewSwapper or org::allbinary::android::ViewSwapper.jclinit; $jsf_ViewSwapper__NULL_VIEW_ARRAY }

    method initFields_ViewSwapper() {
        $!jf_currentMainViewId = JR.i32(-1);
        $!jf_mainViewArray = JR.c('org::allbinary::android::ViewSwapper').jsget_NULL_VIEW_ARRAY;
        $!jf_topViewArray = JR.c('org::allbinary::android::ViewSwapper').jsget_NULL_VIEW_ARRAY;
        self;
    }
    method jinit_ViewSwapper_2($activity is copy, $rootViewId is copy) {
        self.jinit_Object_0();
        self.initFields_ViewSwapper();
        $!jf_activity = $activity;
        $!jf_rootViewId = $rootViewId;
        self;
    }
    method setMainViews_1($viewArray is copy) {
        $!jf_mainViewArray = $viewArray;
    }
    method setTopViewArray_1($topViewArray is copy) {
        $!jf_topViewArray = $topViewArray;
    }
    method setMainView_1($id is copy) {
        my $viewGroup = $!jf_activity.findViewById_1($!jf_rootViewId);
        if (($id != $!jf_currentMainViewId)) {
            {
                my $index = 0;
                loop (; ($index < $!jf_topViewArray.elems); JR.inc('INT', $index, 1)) {
                $viewGroup.removeView_1($!jf_topViewArray[$index]);
            }
            }
            {
                my $index = 0;
                loop (; ($index < $!jf_mainViewArray.elems); JR.inc('INT', $index, 1)) {
                if ((!JR.same($id, $!jf_mainViewArray[$index].getId_0()))) {
                    $viewGroup.removeView_1($!jf_mainViewArray[$index]);
                }
            }
            }
            {
                my $index = 0;
                loop (; ($index < $!jf_mainViewArray.elems); JR.inc('INT', $index, 1)) {
                if ((JR.same($id, $!jf_mainViewArray[$index].getId_0()))) {
                    $viewGroup.addView_1($!jf_mainViewArray[$index]);
                    $!jf_currentMainViewId = $id;
                }
            }
            }
            {
                my $index = 0;
                loop (; ($index < $!jf_topViewArray.elems); JR.inc('INT', $index, 1)) {
                $viewGroup.addView_1($!jf_topViewArray[$index]);
            }
            }
        }
    }
}


JR.register('org::allbinary::android::ViewSwapper', org::allbinary::android::ViewSwapper);

