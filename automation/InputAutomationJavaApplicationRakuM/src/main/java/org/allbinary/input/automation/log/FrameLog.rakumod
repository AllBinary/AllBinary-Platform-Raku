# Generated Code Do Not Modify
# package org.allbinary.input.automation.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_FrameLog;
my $jsf_FrameLog__frameBytes = Any;
my $jsf_FrameLog__info = Any;
my $jsf_FrameLog__actions = Any;

class org::allbinary::input::automation::log::FrameLog is java::lang::Object {
    has $.jf_frame is rw = Any;
    has $.jf_infoStringBuffer is rw = Any;
    has $.jf_actionsStringBuffer is rw = Any;

    submethod TWEAK() { $jci_FrameLog or org::allbinary::input::automation::log::FrameLog.jclinit; }

    method jclinit() {
        return if $jci_FrameLog;
        $jci_FrameLog = True;
        $jsf_FrameLog__frameBytes = JR.newString('Frame: ').getBytes_0();
        $jsf_FrameLog__info = JR.newString("Info: \n").getBytes_0();
        $jsf_FrameLog__actions = JR.newString("Actions: \n").getBytes_0();
    }
    method jsget_frameBytes() is rw { $jci_FrameLog or org::allbinary::input::automation::log::FrameLog.jclinit; $jsf_FrameLog__frameBytes }
    method jsget_info() is rw { $jci_FrameLog or org::allbinary::input::automation::log::FrameLog.jclinit; $jsf_FrameLog__info }
    method jsget_actions() is rw { $jci_FrameLog or org::allbinary::input::automation::log::FrameLog.jclinit; $jsf_FrameLog__actions }

    method initFields_FrameLog() {
        $!jf_infoStringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $!jf_actionsStringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        self;
    }
    method jinit_FrameLog_1($frame is copy) {
        self.jinit_Object_0();
        self.initFields_FrameLog();
        $!jf_frame = $frame;
        self;
    }
    method addInfo_1($infoString is copy) {
        $!jf_infoStringBuffer.append_1($infoString);
    }
    method addActions_1($vectorOfStrings is copy) {
        my $size = $vectorOfStrings.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            self.addAction_1($vectorOfStrings.get_1($index));
        }
        }
    }
    method addAction_1($action is copy) {
        $!jf_actionsStringBuffer.append_1($action);
        $!jf_actionsStringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
    }
    method write_0() {
        my $filePathStringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $filePathStringBuffer.append_1(JR.c('org::allbinary::input::automation::ImageOutputData').jsget_SAVE_PATH);
        $filePathStringBuffer.append_1(JR.c('org::allbinary::logic::java::number::LongUtil').fillIn_1($!jf_frame.toString_0()));
        $filePathStringBuffer.append_1('.txt');
        my $filePath = $filePathStringBuffer.toString_0();
        my $fileOutputStream = JR.c('java::io::FileOutputStream').new.jinit_FileOutputStream_1(JR.c('java::io::File').new.jinit_File_1($filePath));
        $fileOutputStream.write_1($jsf_FrameLog__frameBytes);
        $fileOutputStream.write_1(self.getFrame_0().toString_0().getBytes_0());
        $fileOutputStream.write_1(10);
        $fileOutputStream.write_1($jsf_FrameLog__info);
        $fileOutputStream.write_1($!jf_infoStringBuffer.toString_0().getBytes_0());
        $fileOutputStream.write_1(10);
        $fileOutputStream.write_1($jsf_FrameLog__actions);
        $fileOutputStream.write_1($!jf_actionsStringBuffer.toString_0().getBytes_0());
        $fileOutputStream.close_0();
    }
    method getFrame_0() {
        return $!jf_frame;
    }
}


JR.register('org::allbinary::input::automation::log::FrameLog', org::allbinary::input::automation::log::FrameLog);

