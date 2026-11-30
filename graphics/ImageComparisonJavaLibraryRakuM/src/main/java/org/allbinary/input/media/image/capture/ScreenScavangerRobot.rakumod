# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture
use v6.d;
need JR;
need java::lang::Object;
my $jci_ScreenScavangerRobot;

class org::allbinary::input::media::image::capture::ScreenScavangerRobot is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_ScreenScavangerRobot or org::allbinary::input::media::image::capture::ScreenScavangerRobot.jclinit; }

    method jclinit() {
        return if $jci_ScreenScavangerRobot;
        $jci_ScreenScavangerRobot = True;
    }

    method initFields_ScreenScavangerRobot() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_ScreenScavangerRobot_0() {
        self.jinit_Object_0();
        self.initFields_ScreenScavangerRobot();
        self;
    }
    method getScreenAsBufferedImages_0() {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'getScreenAsBufferedImages');
        my $dimScreenSize = JR.c('java::awt::Toolkit').getDefaultToolkit_0().getScreenSize_0();
        my $rectScreenSize = JR.c('java::awt::Rectangle').new.jinit_Rectangle_1($dimScreenSize);
        my $robotHashtable = JR.c('org::allbinary::input::automation::robot::InputRobotFactory').getInstance_0().get_0();
        my $bufferedImageArray = JR.newArray(1, Any);
        my $index = 0;
        my $inputRobotInterface = $robotHashtable.get_1('Java Robot');
        $bufferedImageArray[$index] = $inputRobotInterface.createScreenCapture_1($rectScreenSize);
        $!jf_logUtil.putF_3('Finish', self, 'getScreenAsBufferedImages');
        return $bufferedImageArray;
    }
}


JR.register('org::allbinary::input::media::image::capture::ScreenScavangerRobot', org::allbinary::input::media::image::capture::ScreenScavangerRobot);

