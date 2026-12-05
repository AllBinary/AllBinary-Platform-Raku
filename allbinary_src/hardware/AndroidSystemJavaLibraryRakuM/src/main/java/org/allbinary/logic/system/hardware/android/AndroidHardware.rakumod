# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.android
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::hardware::HardwareInterface;
my $jci_AndroidHardware;

class org::allbinary::logic::system::hardware::android::AndroidHardware is java::lang::Object does org::allbinary::logic::system::hardware::HardwareInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_componentInterfaceVector is rw = Any;
    has $.jf_PROC_BUS_INPUT_DIRECTORY is rw = Any;
    has $.jf_DEVICES is rw = Any;
    has $.jf_MINHARDWARE is rw = 0;

    submethod TWEAK() { $jci_AndroidHardware or org::allbinary::logic::system::hardware::android::AndroidHardware.jclinit; }

    method jclinit() {
        return if $jci_AndroidHardware;
        $jci_AndroidHardware = True;
    }

    method initFields_AndroidHardware() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_componentInterfaceVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_PROC_BUS_INPUT_DIRECTORY = '/proc/bus/input/';
        $!jf_DEVICES = (JR.s($!jf_PROC_BUS_INPUT_DIRECTORY) ~ JR.s('devices/'));
        $!jf_MINHARDWARE = 3;
        self;
    }
    method jinit_AndroidHardware_0() {
        self.jinit_Object_0();
        self.initFields_AndroidHardware();
        self.init_1($!jf_DEVICES);
        my $size = $!jf_componentInterfaceVector.size_0();
        if (($size < $!jf_MINHARDWARE)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Not Enough Data For A Valid License On Linux'));
        }
        self;
    }
    method init_1($filePath is copy) {
        my $lineNumberReader = JR.c('org::allbinary::logic::io::NullCloseable').jsget_NULL_CLOSEABLE;
        {
            LEAVE {
            if ((($lineNumberReader).defined)) {
                $lineNumberReader.close_0();
            }; Nil; }
            $lineNumberReader = self.get_1($filePath);
            CATCH { default {
                my $jcaughtN69939 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69939, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69939;
            $!jf_logUtil.put_4((JR.s('Hardware Data: ') ~ JR.s(self.toString_0())), self, $!jf_commonStrings.jf_INIT, $e);
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69939);
                }
            } }
        }
    }
    method get_1($filePath is copy) {
        $!jf_componentInterfaceVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $pciFile = JR.c('java::io::FileReader').new.jinit_FileReader_1($filePath);
        my $lineNumberReader = JR.c('java::io::LineNumberReader').new.jinit_LineNumberReader_1($pciFile);
        $!jf_logUtil.putF_3('File Found', self, $!jf_commonStrings.jf_CONSTRUCTOR);
        my $nextLine = $lineNumberReader.readLine_0();
        while ((($nextLine).defined)) {
            $nextLine = $lineNumberReader.readLine_0();
            $!jf_componentInterfaceVector.add_1(JR.c('org::allbinary::logic::system::hardware::components::android::UnknownHardware').new.jinit_UnknownHardware_1($nextLine));
        }
        return $lineNumberReader;
    }
    method getComponent_1($index is copy) {
        return $!jf_componentInterfaceVector.get_1($index);
    }
    method toString_0() {
        my $stringBuilder = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $size = $!jf_componentInterfaceVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $componentInterface = $!jf_componentInterfaceVector.get_1($index);
            $stringBuilder.append_1($componentInterface.toString_0());
            $stringBuilder.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
        }
        }
        return $stringBuilder.toString_0();
    }
    method compareTo_1($hardwareInterface is copy) {
        return True;
    }
    method difference_1($hardwareInterface is copy) {
        return JR.c('org::allbinary::logic::StdUtil').getInstance_0().jf_NULL_TABLE;
    }
}


JR.register('org::allbinary::logic::system::hardware::android::AndroidHardware', org::allbinary::logic::system::hardware::android::AndroidHardware);

