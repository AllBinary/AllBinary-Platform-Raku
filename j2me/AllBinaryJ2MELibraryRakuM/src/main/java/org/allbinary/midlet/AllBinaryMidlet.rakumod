# Generated Code Do Not Modify
# package org.allbinary.midlet
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::midlet::MIDlet;
need javax::microedition::lcdui::CommandListener;
my $jci_AllBinaryMidlet;
my $jsf_AllBinaryMidlet__NULL_ALLBINARY_MIDLET = Any;

class org::allbinary::midlet::AllBinaryMidlet is javax::microedition::midlet::MIDlet does javax::microedition::lcdui::CommandListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_SET_DISPLAY is rw = Any;
    has $.jf_SETTING_ is rw = Any;
    has $.jf__DISPLAY_ is rw = Any;
    has $.jf_SETTING_NO_TITLE is rw = Any;
    has $.jf_hashtable is rw = Any;
    has $.jf_midletDestroyed is rw = False;

    submethod TWEAK() { $jci_AllBinaryMidlet or org::allbinary::midlet::AllBinaryMidlet.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryMidlet;
        $jci_AllBinaryMidlet = True;
        javax::microedition::midlet::MIDlet.jclinit;
        $jsf_AllBinaryMidlet__NULL_ALLBINARY_MIDLET = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_NULL_ALLBINARY_MIDLET() is rw { $jci_AllBinaryMidlet or org::allbinary::midlet::AllBinaryMidlet.jclinit; $jsf_AllBinaryMidlet__NULL_ALLBINARY_MIDLET }

    method initFields_AllBinaryMidlet() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_SET_DISPLAY = 'setDisplay';
        $!jf_SETTING_ = 'Setting: ';
        $!jf__DISPLAY_ = ' Display: ';
        $!jf_SETTING_NO_TITLE = 'Setting: No Title, Display: ';
        $!jf_hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        self;
    }
    method getNullInstance_0() {
        $jci_AllBinaryMidlet or org::allbinary::midlet::AllBinaryMidlet.jclinit;
        if ((JR.same($jsf_AllBinaryMidlet__NULL_ALLBINARY_MIDLET, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_AllBinaryMidlet__NULL_ALLBINARY_MIDLET = JR.c('org::allbinary::midlet::AllBinaryMidlet').new.jinit_AllBinaryMidlet_0();
        }
        return $jsf_AllBinaryMidlet__NULL_ALLBINARY_MIDLET;
    }
    method jinit_AllBinaryMidlet_0() {
        self.jinit_MIDlet_0();
        self.initFields_AllBinaryMidlet();
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_CONSTRUCTOR, self, 'AllBinaryMidlet::AllBinaryMidlet');
        self;
    }
    method setDisplay_1($newDisplay is copy) {
        my $title = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        if ((!JR.same($newDisplay, JR.c('javax::microedition::lcdui::NullCanvas').jsget_NULL_CANVAS))) {
            $title = $newDisplay.getTitle_0();
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_SETTING_).append_1($title).append_1($!jf__DISPLAY_).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($newDisplay)).toString_0(), self, $!jf_SET_DISPLAY);
        }
        my $display = self.getDisplay_0();
        $display.setCurrent_1($newDisplay);
    }
    method getDisplay_0() {
        return JR.c('javax::microedition::lcdui::Display').getDisplay_1(self);
    }
    method getCurrentDisplayable_0() {
        return JR.c('javax::microedition::lcdui::Display').getDisplay_1(self).getCurrent_0();
    }
    method setDestroyed_1($destroyed is copy) {
        $!jf_midletDestroyed = $destroyed;
    }
    method isDestroyed_0() {
        return $!jf_midletDestroyed;
    }
    method startApp_0() {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method pauseApp_0() {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method destroyAppInRunnable_2($unconditional is copy, $isProgress is copy) {
    }
    method destroyApp_1($unconditional is copy) {
        my $METHOD_NAME = 'AllBinaryMidlet::destroyApp';
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $METHOD_NAME);
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::system::Memory').getInfo_0(), self, $METHOD_NAME);
            self.setDestroyed_1(True);
            CATCH { default {
                my $jcaughtN88048 = JR.caught($_);
                if (JR.instanceOf($jcaughtN88048, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN88048;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $METHOD_NAME, $e);
                } else {
                    JR.throw($jcaughtN88048);
                }
            } }
        }
    }
    method setStartStateHashtable_1($hashtable is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START_LABEL).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($hashtable)).toString_0(), self, 'setStartStateHashtable');
        $!jf_hashtable = $hashtable;
    }
    method getStartStateHashtable_0() {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START_LABEL).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($!jf_hashtable)).toString_0(), self, 'getStartStateHashtable');
        return $!jf_hashtable;
    }
    method getCurrentStateHashtable_0() {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'getStateHashtable');
        return JR.c('org::allbinary::logic::StdUtil').getInstance_0().jf_NULL_TABLE;
    }
    method commandAction_2($command is copy, $displayable is copy) {
    }
}


JR.register('org::allbinary::midlet::AllBinaryMidlet', org::allbinary::midlet::AllBinaryMidlet);

