# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.windows
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::hardware::HardwareInterface;
my $jci_WindowsHardware;

class org::allbinary::logic::system::hardware::windows::WindowsHardware is java::lang::Object does org::allbinary::logic::system::hardware::HardwareInterface {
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
    has $.jf_componentFactory is rw = Any;

    submethod TWEAK() { $jci_WindowsHardware or org::allbinary::logic::system::hardware::windows::WindowsHardware.jclinit; }

    method jclinit() {
        return if $jci_WindowsHardware;
        $jci_WindowsHardware = True;
    }

    method initFields_WindowsHardware() {
        $!jf_NAME = 'Windows Hardware Profile';
        $!jf_MINHARDWARE = 0;
        $!jf_componentFactory = JR.c('org::allbinary::logic::system::hardware::components::ComponentFactory').getInstance_0();
        self;
    }
    method jinit_WindowsHardware_0() {
        self.jinit_Object_0();
        self.initFields_WindowsHardware();
        {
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
            if (($!jf_componentInterfaceVector.size_0() < $!jf_MINHARDWARE)) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Not Enough Data For A Valid License On Windows'));
            }
            CATCH { default {
                my $jcaughtN69593 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69593, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69593;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69593);
                }
            } }
        }
        self;
    }
    method getComponentType_1($component is copy) {
        if (($component.indexOf_1($!jf_componentFactory.jf_ETHERNET.toString_0()) >= 0)) {
            return $!jf_componentFactory.jf_ETHERNET.toString_0();
        } elsif (($component.indexOf_1($!jf_componentFactory.jf_BRIDGE.toString_0()) >= 0)) {
            return $!jf_componentFactory.jf_BRIDGE.toString_0();
        } elsif (($component.indexOf_1($!jf_componentFactory.jf_IDE.toString_0()) >= 0)) {
            return $!jf_componentFactory.jf_IDE.toString_0();
        } elsif (($component.indexOf_1($!jf_componentFactory.jf_MULTIMEDIA.toString_0()) >= 0)) {
            return $!jf_componentFactory.jf_MULTIMEDIA.toString_0();
        } elsif (($component.indexOf_1($!jf_componentFactory.jf_SCSI.toString_0()) >= 0)) {
            return $!jf_componentFactory.jf_SCSI.toString_0();
        } elsif (($component.indexOf_1($!jf_componentFactory.jf_USB.toString_0()) >= 0)) {
            return $!jf_componentFactory.jf_USB.toString_0();
        } elsif (($component.indexOf_1($!jf_componentFactory.jf_VGA.toString_0()) >= 0)) {
            return $!jf_componentFactory.jf_VGA.toString_0();
        } else {
            return Any;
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
}


JR.register('org::allbinary::logic::system::hardware::windows::WindowsHardware', org::allbinary::logic::system::hardware::windows::WindowsHardware);

