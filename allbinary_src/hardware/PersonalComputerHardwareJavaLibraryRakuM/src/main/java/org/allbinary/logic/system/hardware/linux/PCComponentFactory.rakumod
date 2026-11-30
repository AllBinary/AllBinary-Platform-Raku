# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.linux
use v6.d;
need JR;
need java::lang::Object;
my $jci_PCComponentFactory;
my $jsf_PCComponentFactory__instance = Any;

class org::allbinary::logic::system::hardware::linux::PCComponentFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_componentFactory is rw = Any;

    submethod TWEAK() { $jci_PCComponentFactory or org::allbinary::logic::system::hardware::linux::PCComponentFactory.jclinit; }

    method jclinit() {
        return if $jci_PCComponentFactory;
        $jci_PCComponentFactory = True;
        $jsf_PCComponentFactory__instance = JR.c('org::allbinary::logic::system::hardware::linux::PCComponentFactory').new.jinit_PCComponentFactory_0();
    }
    method jsget_instance() is rw { $jci_PCComponentFactory or org::allbinary::logic::system::hardware::linux::PCComponentFactory.jclinit; $jsf_PCComponentFactory__instance }

    method initFields_PCComponentFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_componentFactory = JR.c('org::allbinary::logic::system::hardware::components::ComponentFactory').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_PCComponentFactory or org::allbinary::logic::system::hardware::linux::PCComponentFactory.jclinit;
        return $jsf_PCComponentFactory__instance;
    }
    method jinit_PCComponentFactory_0() {
        self.jinit_Object_0();
        self.initFields_PCComponentFactory();
        self;
    }
    method getInstance_2($component is copy, $componentData is copy) {
        {
            if ((($component).defined)) {
                if (($component.compareTo_1($!jf_componentFactory.jf_ETHERNET.toString_0()) == 0)) {
                    return JR.c('org::allbinary::logic::system::hardware::components::linux::Ethernet').new.jinit_Ethernet_1($componentData);
                } elsif (($component.compareTo_1($!jf_componentFactory.jf_BRIDGE.toString_0()) == 0)) {
                    return JR.c('org::allbinary::logic::system::hardware::components::linux::Bridge').new.jinit_Bridge_1($componentData);
                } elsif (($component.compareTo_1($!jf_componentFactory.jf_IDE.toString_0()) == 0)) {
                    return JR.c('org::allbinary::logic::system::hardware::components::linux::HardDriveController').new.jinit_HardDriveController_1($componentData);
                } elsif (($component.compareTo_1($!jf_componentFactory.jf_MULTIMEDIA.toString_0()) == 0)) {
                    return JR.c('org::allbinary::logic::system::hardware::components::linux::Media').new.jinit_Media_1($componentData);
                } elsif (($component.compareTo_1($!jf_componentFactory.jf_SCSI.toString_0()) == 0)) {
                    return JR.c('org::allbinary::logic::system::hardware::components::linux::HardDriveController').new.jinit_HardDriveController_1($componentData);
                } elsif (($component.compareTo_1($!jf_componentFactory.jf_USB.toString_0()) == 0)) {
                    return JR.c('org::allbinary::logic::system::hardware::components::linux::Usb').new.jinit_Usb_1($componentData);
                } elsif (($component.compareTo_1($!jf_componentFactory.jf_VGA.toString_0()) == 0)) {
                    return JR.c('org::allbinary::logic::system::hardware::components::linux::Video').new.jinit_Video_1($componentData);
                } elsif (($component.compareTo_1($!jf_componentFactory.jf_PCI.toString_0()) == 0)) {
                    return JR.c('org::allbinary::logic::system::hardware::components::linux::PCI').new.jinit_PCI_1($componentData);
                }
            }
            return JR.c('org::allbinary::logic::system::hardware::components::linux::Unknown').new.jinit_Unknown_1($componentData);
            CATCH { default {
                my $jcaughtN71382 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71382, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71382;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_FACTORYERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            return JR.c('org::allbinary::logic::system::hardware::components::linux::Unknown').new.jinit_Unknown_1($commonStrings.jf_EXCEPTION);
                } else {
                    JR.throw($jcaughtN71382);
                }
            } }
        }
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
        } elsif (($component.compareTo_1($!jf_componentFactory.jf_PCI.toString_0()) == 0)) {
            return $!jf_componentFactory.jf_PCI.toString_0();
        }
        return $!jf_componentFactory.jf_UNKNOWN.toString_0();
    }
}


JR.register('org::allbinary::logic::system::hardware::linux::PCComponentFactory', org::allbinary::logic::system::hardware::linux::PCComponentFactory);

