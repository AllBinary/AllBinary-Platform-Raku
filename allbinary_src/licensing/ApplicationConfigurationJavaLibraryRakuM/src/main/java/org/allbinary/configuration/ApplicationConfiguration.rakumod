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
    has $.jf_FILE is rw = Any;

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
        $!jf_FILE = 'ReloadConfiguration.dat';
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
            if (JR.c('org::allbinary::logic::io::file::FileFactory').getInstance_0().isFile_1($!jf_FILE)) {
                self.read_0();
            } else {
                self.write_0();
            }
            CATCH { default {
                my $jcaughtN71955 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71955, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71955;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_CONSTRUCTOR, $e);
                } else {
                    JR.throw($jcaughtN71955);
                }
            } }
        }
        self;
    }
    method read_0() {
        my $fileInputStreamFactory = JR.c('org::allbinary::logic::io::FileStreamFactory').getInstance_0();
        my $fileInputStream = $fileInputStreamFactory.getFileInputStreamInstance_2(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, $!jf_FILE);
        my $dataInputStream = JR.c('org::allbinary::logic::io::AbDataInputStream').new.jinit_AbDataInputStream_1($fileInputStream);
        my $fullScreen = $dataInputStream.readInt_0();
        if (($fullScreen == 0)) {
            self.setFullscreen_1(False);
        } elsif (($fullScreen == 1)) {
            self.setFullscreen_1(True);
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Invalid FullScreen ActivityConfiguration'));
        }
        my $progressBarView = $dataInputStream.readInt_0();
        if (($progressBarView == 0)) {
            self.setProgressBarView_1(False);
        } elsif (($progressBarView == 1)) {
            self.setProgressBarView_1(True);
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Invalid ProgressBarView ActivityConfiguration'));
        }
        my $showTitleBar = $dataInputStream.readInt_0();
        if (($showTitleBar == 0)) {
            self.setShowTitleBar_1(False);
        } elsif (($showTitleBar == 1)) {
            self.setShowTitleBar_1(True);
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Invalid ShowTitleBar ActivityConfiguration'));
        }
        $!jf_logUtil.putF_3((JR.s('Read Configuration: ') ~ JR.s(self.toString_0())), self, 'read');
    }
    method write_0() {
        my $closeable = JR.c('org::allbinary::logic::io::NullCloseable').jsget_NULL_CLOSEABLE;
        {
            LEAVE {
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($closeable);; Nil; }
            $!jf_logUtil.putF_3((JR.s('Write Configuration: ') ~ JR.s(self.toString_0())), self, 'write');
            my $fileInputStreamFactory = JR.c('org::allbinary::logic::io::FileStreamFactory').getInstance_0();
            my $fileOutputStream = $fileInputStreamFactory.getFileOutputStreamInstance_2(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, $!jf_FILE);
            my $dataOutputStream = JR.c('org::allbinary::logic::io::AbDataOutputStream').new.jinit_AbDataOutputStream_1($fileOutputStream);
            $closeable = $dataOutputStream;
            if (self.isFullscreen_0()) {
                $dataOutputStream.writeInt_1(1);
            } else {
                $dataOutputStream.writeInt_1(0);
            }
            if (self.isProgressBarView_0()) {
                $dataOutputStream.writeInt_1(1);
            } else {
                $dataOutputStream.writeInt_1(0);
            }
            if (self.isShowTitleBar_0()) {
                $dataOutputStream.writeInt_1(1);
            } else {
                $dataOutputStream.writeInt_1(0);
            }
            $dataOutputStream.flush_0();
            CATCH { default {
                my $jcaughtN73076 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73076, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73076;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN73076);
                }
            } }
        }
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

