# Generated Code Do Not Modify
# package org.allbinary.emulator
use v6.d;
need JR;
need java::lang::Object;
my $jci_InitEmulatorFactory;
my $jsf_InitEmulatorFactory__instance = Any;

class org::allbinary::emulator::InitEmulatorFactory is java::lang::Object {
    has $.jf_initEmulator is rw = False;

    submethod TWEAK() { $jci_InitEmulatorFactory or org::allbinary::emulator::InitEmulatorFactory.jclinit; }

    method jclinit() {
        return if $jci_InitEmulatorFactory;
        $jci_InitEmulatorFactory = True;
        $jsf_InitEmulatorFactory__instance = JR.c('org::allbinary::emulator::InitEmulatorFactory').new.jinit_InitEmulatorFactory_0();
    }
    method jsget_instance() is rw { $jci_InitEmulatorFactory or org::allbinary::emulator::InitEmulatorFactory.jclinit; $jsf_InitEmulatorFactory__instance }

    method initFields_InitEmulatorFactory() {
        $!jf_initEmulator = False;
        self;
    }

    method jinit_InitEmulatorFactory_0() {
        self.jinit_Object_0();
        self.initFields_InitEmulatorFactory();
        self;
    }
    method getInstance_0() {
        $jci_InitEmulatorFactory or org::allbinary::emulator::InitEmulatorFactory.jclinit;
        return $jsf_InitEmulatorFactory__instance;
    }
    method setInitEmulator_1($initEmulator is copy) {
        $!jf_initEmulator = $initEmulator;
    }
    method isInitEmulator_0() {
        return $!jf_initEmulator;
    }
}


JR.register('org::allbinary::emulator::InitEmulatorFactory', org::allbinary::emulator::InitEmulatorFactory);

