# Generated Code Do Not Modify
# package org.allbinary.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_ApplicationConfiguration;
my $jsf_ApplicationConfiguration__instance = Any;

class org::allbinary::configuration::ApplicationConfiguration is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_fullscreen is rw = False;
    has $.jf_showTitleBar is rw = False;
    has $.jf_progressBarView is rw = False;

    submethod TWEAK() { $jci_ApplicationConfiguration or org::allbinary::configuration::ApplicationConfiguration.jclinit; }

    method jclinit() {
        return if $jci_ApplicationConfiguration;
        $jci_ApplicationConfiguration = True;
        $jsf_ApplicationConfiguration__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_ApplicationConfiguration or org::allbinary::configuration::ApplicationConfiguration.jclinit; $jsf_ApplicationConfiguration__instance }

    method initFields_ApplicationConfiguration() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_fullscreen = True;
        $!jf_showTitleBar = False;
        $!jf_progressBarView = False;
        self;
    }
    method getInstance_0() {
        $jci_ApplicationConfiguration or org::allbinary::configuration::ApplicationConfiguration.jclinit;
        if ((JR.same($jsf_ApplicationConfiguration__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_ApplicationConfiguration__instance = JR.c('org::allbinary::configuration::ApplicationConfiguration').new.jinit_ApplicationConfiguration_0();
        }
        return $jsf_ApplicationConfiguration__instance;
    }
    method jinit_ApplicationConfiguration_0() {
        self.jinit_Object_0();
        self.initFields_ApplicationConfiguration();
        {
            self.read_0();
            CATCH { default {
                my $jcaughtN68722 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68722, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68722;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_CONSTRUCTOR, $e);
                } else {
                    JR.throw($jcaughtN68722);
                }
            } }
        }
        self;
    }
    method read_0() {
        self.setFullscreen_1(True);
        self.setProgressBarView_1(False);
        self.setShowTitleBar_1(False);
        $!jf_logUtil.putF_3((JR.s('Read Configuration: ') ~ JR.s(self.toString_0())), self, 'read');
    }
    method write_0() {
    }
    method update_1($gameFeature is copy) {
        if ((JR.same($gameFeature, JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0().jf_FULL_SCREEN))) {
            my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
            if ($features.isFeature_1($gameFeature)) {
                if ((!self.isFullscreen_0())) {
                    self.setFullscreen_1(True);
                    self.write_0();
                }
            } else {
                if (self.isFullscreen_0()) {
                    self.setFullscreen_1(False);
                    self.write_0();
                }
            }
        }
    }
    method setFullscreen_1($fullscreen is copy) {
        $!jf_fullscreen = $fullscreen;
    }
    method isFullscreen_0() {
        return $!jf_fullscreen;
    }
    method setShowTitleBar_1($showTitleBar is copy) {
        $!jf_showTitleBar = $showTitleBar;
    }
    method isShowTitleBar_0() {
        return $!jf_showTitleBar;
    }
    method setProgressBarView_1($progressBarView is copy) {
        $!jf_progressBarView = $progressBarView;
    }
    method isProgressBarView_0() {
        return $!jf_progressBarView;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('isFullscreen: ');
        $stringBuffer.appendboolean_1(self.isFullscreen_0());
        $stringBuffer.append_1(' isProgressBarView: ');
        $stringBuffer.appendboolean_1(self.isProgressBarView_0());
        $stringBuffer.append_1(' isShowTitleBar: ');
        $stringBuffer.appendboolean_1(self.isShowTitleBar_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::configuration::ApplicationConfiguration', org::allbinary::configuration::ApplicationConfiguration);

