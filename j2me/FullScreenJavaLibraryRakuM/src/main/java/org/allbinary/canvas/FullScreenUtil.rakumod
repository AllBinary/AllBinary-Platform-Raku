# Generated Code Do Not Modify
# package org.allbinary.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_FullScreenUtil;
my $jsf_FullScreenUtil__instance = Any;

class org::allbinary::canvas::FullScreenUtil is java::lang::Object {

    submethod TWEAK() { $jci_FullScreenUtil or org::allbinary::canvas::FullScreenUtil.jclinit; }

    method jclinit() {
        return if $jci_FullScreenUtil;
        $jci_FullScreenUtil = True;
        $jsf_FullScreenUtil__instance = JR.c('org::allbinary::canvas::FullScreenUtil').new.jinit_FullScreenUtil_0();
    }
    method jsget_instance() is rw { $jci_FullScreenUtil or org::allbinary::canvas::FullScreenUtil.jclinit; $jsf_FullScreenUtil__instance }

    method initFields_FullScreenUtil() {
        self;
    }

    method jinit_FullScreenUtil_0() {
        self.jinit_Object_0();
        self.initFields_FullScreenUtil();
        self;
    }
    method getInstance_0() {
        $jci_FullScreenUtil or org::allbinary::canvas::FullScreenUtil.jclinit;
        return $jsf_FullScreenUtil__instance;
    }
    method initOnRun_2($fullScreenInterface is copy, $commandListener is copy) {
        ($fullScreenInterface).waitOnNotify_1(0);
        if ((($commandListener).defined)) {
            self.init_1($fullScreenInterface);
        }
    }
    method init_1($fullScreenInterface is copy) {
        my $mainFeatureFactory = JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0();
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        if ($features.isFeature_1($mainFeatureFactory.jf_FULL_SCREEN)) {
            $fullScreenInterface.setFullScreenMode_1(True);
        } else {
            $fullScreenInterface.setFullScreenMode_1(False);
        }
    }
    method isScreenChange_1($isFullScreen is copy) {
        my $mainFeatureFactory = JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0();
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        if (($features.isFeature_1($mainFeatureFactory.jf_FULL_SCREEN) != $isFullScreen)) {
            return True;
        }
        return False;
    }
    method isScreenChangeCanvas_1($fullScreenInterface is copy) {
        return self.isScreenChange_1($fullScreenInterface.isFullScreenMode_0());
    }
}


JR.register('org::allbinary::canvas::FullScreenUtil', org::allbinary::canvas::FullScreenUtil);

