# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components
use v6.d;
need JR;
need java::lang::Object;
my $jci_ComponentFactory;
my $jsf_ComponentFactory__instance = Any;

class org::allbinary::logic::system::hardware::components::ComponentFactory is java::lang::Object {
    has $.jf_VGA is rw = Any;
    has $.jf_IDE is rw = Any;
    has $.jf_SCSI is rw = Any;
    has $.jf_BRIDGE is rw = Any;
    has $.jf_ETHERNET is rw = Any;
    has $.jf_USB is rw = Any;
    has $.jf_MULTIMEDIA is rw = Any;
    has $.jf_PCI is rw = Any;
    has $.jf_RAID is rw = Any;
    has $.jf_SMBUS is rw = Any;
    has $.jf_PIC is rw = Any;
    has $.jf_Class is rw = Any;
    has $.jf_UNKNOWN is rw = Any;

    submethod TWEAK() { $jci_ComponentFactory or org::allbinary::logic::system::hardware::components::ComponentFactory.jclinit; }

    method jclinit() {
        return if $jci_ComponentFactory;
        $jci_ComponentFactory = True;
        $jsf_ComponentFactory__instance = JR.c('org::allbinary::logic::system::hardware::components::ComponentFactory').new.jinit_ComponentFactory_0();
    }
    method jsget_instance() is rw { $jci_ComponentFactory or org::allbinary::logic::system::hardware::components::ComponentFactory.jclinit; $jsf_ComponentFactory__instance }

    method initFields_ComponentFactory() {
        $!jf_VGA = JR.c('org::allbinary::logic::system::hardware::components::Component').new.jinit_Component_1('VGA');
        $!jf_IDE = JR.c('org::allbinary::logic::system::hardware::components::Component').new.jinit_Component_1('IDE');
        $!jf_SCSI = JR.c('org::allbinary::logic::system::hardware::components::Component').new.jinit_Component_1('SCSI');
        $!jf_BRIDGE = JR.c('org::allbinary::logic::system::hardware::components::Component').new.jinit_Component_1('bridge');
        $!jf_ETHERNET = JR.c('org::allbinary::logic::system::hardware::components::Component').new.jinit_Component_1('Ethernet');
        $!jf_USB = JR.c('org::allbinary::logic::system::hardware::components::Component').new.jinit_Component_1('USB');
        $!jf_MULTIMEDIA = JR.c('org::allbinary::logic::system::hardware::components::Component').new.jinit_Component_1('Multimedia');
        $!jf_PCI = JR.c('org::allbinary::logic::system::hardware::components::Component').new.jinit_Component_1('PCI');
        $!jf_RAID = JR.c('org::allbinary::logic::system::hardware::components::Component').new.jinit_Component_1('RAID');
        $!jf_SMBUS = JR.c('org::allbinary::logic::system::hardware::components::Component').new.jinit_Component_1('SMBus');
        $!jf_PIC = JR.c('org::allbinary::logic::system::hardware::components::Component').new.jinit_Component_1('PIC');
        $!jf_Class = JR.c('org::allbinary::logic::system::hardware::components::Component').new.jinit_Component_1('Class');
        $!jf_UNKNOWN = JR.c('org::allbinary::logic::system::hardware::components::Component').new.jinit_Component_1(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_UNKNOWN);
        self;
    }

    method jinit_ComponentFactory_0() {
        self.jinit_Object_0();
        self.initFields_ComponentFactory();
        self;
    }
    method getInstance_0() {
        $jci_ComponentFactory or org::allbinary::logic::system::hardware::components::ComponentFactory.jclinit;
        return $jsf_ComponentFactory__instance;
    }
}


JR.register('org::allbinary::logic::system::hardware::components::ComponentFactory', org::allbinary::logic::system::hardware::components::ComponentFactory);

