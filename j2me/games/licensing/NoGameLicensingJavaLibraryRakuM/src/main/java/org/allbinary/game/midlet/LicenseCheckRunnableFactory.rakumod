# Generated Code Do Not Modify
# package org.allbinary.game.midlet
use v6.d;
need JR;
need java::lang::Object;
my $jci_LicenseCheckRunnableFactory;

class org::allbinary::game::midlet::LicenseCheckRunnableFactory is java::lang::Object {

    submethod TWEAK() { $jci_LicenseCheckRunnableFactory or org::allbinary::game::midlet::LicenseCheckRunnableFactory.jclinit; }

    method jclinit() {
        return if $jci_LicenseCheckRunnableFactory;
        $jci_LicenseCheckRunnableFactory = True;
    }

    method initFields_LicenseCheckRunnableFactory() {
        self;
    }

    method jinit_LicenseCheckRunnableFactory_0() {
        self.jinit_Object_0();
        self.initFields_LicenseCheckRunnableFactory();
        self;
    }
    method getInstance_1($specialDemoGameMidlet is copy) {
        return JR.c('org::allbinary::thread::NullABRunnable').getInstance_0();
    }
}


JR.register('org::allbinary::game::midlet::LicenseCheckRunnableFactory', org::allbinary::game::midlet::LicenseCheckRunnableFactory);

