# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.linux
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::hardware::HardwareInterface;
my $jci_LinuxHardware;
my $jsf_LinuxHardware__PCIFILE = '/proc/pci';

class org::allbinary::logic::system::hardware::linux::LinuxHardware is java::lang::Object does org::allbinary::logic::system::hardware::HardwareInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_componentInterfaceVector is rw = Any;
    has $.jf_videoInterfaceVector is rw = Any;
    has $.jf_hardDriveControllerInterfaceVector is rw = Any;
    has $.jf_cpuInterfaceVector is rw = Any;
    has $.jf_usbInterfaceVector is rw = Any;
    has $.jf_ethernetInterfaceVector is rw = Any;
    has $.jf_multimediaInterfaceVector is rw = Any;
    has $.jf_fireWireInterfaceVector is rw = Any;
    has $.jf_bridgeInterfaceVector is rw = Any;
    has $.jf_hardDriveInterfaceVector is rw = Any;
    has $.jf_macInterfaceVector is rw = Any;
    has $.jf_monitorInterfaceVector is rw = Any;
    has $.jf_NAME is rw = Any;
    has $.jf_MINHARDWARE is rw = 0;

    submethod TWEAK() { $jci_LinuxHardware or org::allbinary::logic::system::hardware::linux::LinuxHardware.jclinit; }

    method jclinit() {
        return if $jci_LinuxHardware;
        $jci_LinuxHardware = True;
    }
    method jsget_PCIFILE() is rw { $jci_LinuxHardware or org::allbinary::logic::system::hardware::linux::LinuxHardware.jclinit; $jsf_LinuxHardware__PCIFILE }

    method initFields_LinuxHardware() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_NAME = 'Linux Hardware Profile';
        $!jf_MINHARDWARE = 5;
        self;
    }
    method jinit_LinuxHardware_1($path is copy) {
        self.jinit_Object_0();
        self.initFields_LinuxHardware();
        self.init_1($path);
        self;
    }
    method jinit_LinuxHardware_0() {
        self.jinit_Object_0();
        self.initFields_LinuxHardware();
        self.init_1($jsf_LinuxHardware__PCIFILE);
        if (($!jf_componentInterfaceVector.size_0() < $!jf_MINHARDWARE)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Not Enough Data For A Valid License On Linux'));
        }
        my $cpu = JR.c('org::allbinary::logic::system::hardware::components::linux::Cpu').new.jinit_Cpu_0();
        if ((($cpu).defined)) {
            $!jf_cpuInterfaceVector.add_1($cpu);
            $!jf_componentInterfaceVector.add_1($cpu);
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_OS)) {
            $!jf_logUtil.putF_3((JR.s('Hardware Data: ') ~ JR.s(self.toString_0())), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method init_1($filePath is copy) {
        my $lineNumberReader = Any;
        {
            self.init_2($lineNumberReader, $filePath);
            CATCH { default {
                my $jcaughtN91014 = JR.caught($_);
                if (JR.instanceOf($jcaughtN91014, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN91014;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_OS)) {
                $!jf_logUtil.put_4((JR.s('Hardware Data: ') ~ JR.s(self.toString_0())), self, $!jf_commonStrings.jf_CONSTRUCTOR, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN91014);
                }
            } }
        }
    }
    method init_2($lineNumberReader is copy, $filePath is copy) {
        {
            LEAVE {
            if ((($lineNumberReader).defined)) {
                $lineNumberReader.close_0();
            }; Nil; }
            $!jf_componentInterfaceVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $!jf_videoInterfaceVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $!jf_hardDriveControllerInterfaceVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $!jf_cpuInterfaceVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $!jf_usbInterfaceVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $!jf_ethernetInterfaceVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $!jf_multimediaInterfaceVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $!jf_fireWireInterfaceVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $!jf_bridgeInterfaceVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $!jf_hardDriveInterfaceVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $!jf_macInterfaceVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $!jf_monitorInterfaceVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $pciFile = JR.c('java::io::FileReader').new.jinit_FileReader_1($filePath);
            $lineNumberReader = JR.c('java::io::LineNumberReader').new.jinit_LineNumberReader_1($pciFile);
            if ((!($lineNumberReader).defined)) {
                my $fileVector = JR.c('org::allbinary::logic::io::file::directory::SubDirectory').getInstance_0().search_2($filePath, JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1(JR.c('org::allbinary::logic::io::file::FilePathData').getInstance_0().jf_PATH_START));
                if ((!$fileVector.isEmpty_0())) {
                    my $file = $fileVector.get_1(0);
                    $lineNumberReader = JR.c('java::io::LineNumberReader').new.jinit_LineNumberReader_1(JR.c('java::io::FileReader').new.jinit_FileReader_1($file.getPath_0()));
                }
                if ((!($lineNumberReader).defined)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Linux File Data'));
                }
            }
            if ((($lineNumberReader).defined)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_OS)) {
                    $!jf_logUtil.putF_3('PCI File Found', self, $!jf_commonStrings.jf_CONSTRUCTOR);
                }
                my $nextLine = $lineNumberReader.readLine_0();
                while ((($nextLine).defined)) {
                    if (self.isNextHardware_1($nextLine)) {
                        last;
                    }
                    $nextLine = $lineNumberReader.readLine_0();
                }
                while (self.isNextHardware_1($nextLine)) {
                    my $componentData = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_OS)) {
                        $!jf_logUtil.putF_3((JR.s('Found Hardware Device: ') ~ JR.str($!jf_componentInterfaceVector.size_0())), self, $!jf_commonStrings.jf_CONSTRUCTOR);
                    }
                    $componentData.append_1($nextLine);
                    $componentData.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
                    $nextLine = $lineNumberReader.readLine_0();
                    my $componentType = JR.c('org::allbinary::logic::system::hardware::linux::PCComponentFactory').getInstance_0().getComponentType_1($nextLine);
                    while (True) {
                        $componentData.append_1($nextLine);
                        $componentData.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
                        $nextLine = $lineNumberReader.readLine_0();
                        if (((!($nextLine).defined) || self.isNextHardware_1($nextLine))) {
                            last;
                        }
                    }
                    my $componentInterface = JR.c('org::allbinary::logic::system::hardware::linux::PCComponentFactory').getInstance_0().getInstance_2($componentType, $componentData.toString_0());
                    if ((($componentInterface).defined)) {
                        $!jf_componentInterfaceVector.add_1($componentInterface);
                    }
                }
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_OS)) {
                    $!jf_logUtil.putF_3('Could not load PCI File', self, $!jf_commonStrings.jf_CONSTRUCTOR);
                }
            }
            $lineNumberReader.close_0();
        }
    }
    method getMultimedia_1($index is copy) {
        return $!jf_multimediaInterfaceVector.get_1($index);
    }
    method getBridge_1($index is copy) {
        return $!jf_bridgeInterfaceVector.get_1($index);
    }
    method getCpu_1($index is copy) {
        return $!jf_cpuInterfaceVector.get_1($index);
    }
    method getEthernet_1($index is copy) {
        return $!jf_ethernetInterfaceVector.get_1($index);
    }
    method getFireWire_1($index is copy) {
        return $!jf_fireWireInterfaceVector.get_1($index);
    }
    method getHardDriveController_1($index is copy) {
        return $!jf_hardDriveControllerInterfaceVector.get_1($index);
    }
    method getHardDrive_1($index is copy) {
        return $!jf_hardDriveInterfaceVector.get_1($index);
    }
    method getMachineAccessControlAddress_1($index is copy) {
        return $!jf_macInterfaceVector.get_1($index);
    }
    method getMonitor_1($index is copy) {
        return $!jf_monitorInterfaceVector.get_1($index);
    }
    method getUsb_1($index is copy) {
        return $!jf_usbInterfaceVector.get_1($index);
    }
    method getVideo_1($index is copy) {
        return $!jf_videoInterfaceVector.get_1($index);
    }
    method getComponent_1($index is copy) {
        return $!jf_componentInterfaceVector.get_1($index);
    }
    method toString_0() {
        my $hardwareBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $size = $!jf_componentInterfaceVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $componentInterface = $!jf_componentInterfaceVector.get_1($index);
            $hardwareBuffer.append_1('Component ');
            $hardwareBuffer.appendint_1($index);
            $hardwareBuffer.append_1(": \n");
            $hardwareBuffer.append_1($componentInterface.toString_0());
            $hardwareBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
        }
        }
        return $hardwareBuffer.toString_0();
    }
    method compareTo_1($hardwareInterface is copy) {
        return True;
    }
    method difference_1($hardwareInterface is copy) {
        return JR.c('org::allbinary::logic::StdUtil').getInstance_0().jf_NULL_TABLE;
    }
    method isNextHardware_1($nextLine is copy) {
        if ((($nextLine).defined)) {
            my $index = $nextLine.indexOf_1('Bus');
            if ((($index >= 0) && ($index < 4))) {
                return True;
            }
        }
        return False;
    }
}


JR.register('org::allbinary::logic::system::hardware::linux::LinuxHardware', org::allbinary::logic::system::hardware::linux::LinuxHardware);

