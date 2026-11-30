# Generated Code Do Not Modify
# package org.allbinary.game.midlet
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::midlet::DemoGameMidlet;
my $jci_SpecialDemoGameMidlet;

class org::allbinary::game::midlet::SpecialDemoGameMidlet is org::allbinary::game::midlet::DemoGameMidlet {

    submethod TWEAK() { $jci_SpecialDemoGameMidlet or org::allbinary::game::midlet::SpecialDemoGameMidlet.jclinit; }

    method jclinit() {
        return if $jci_SpecialDemoGameMidlet;
        $jci_SpecialDemoGameMidlet = True;
        org::allbinary::game::midlet::DemoGameMidlet.jclinit;
    }

    method initFields_SpecialDemoGameMidlet() {
        self;
    }
    method jinit_SpecialDemoGameMidlet_4($clientInformationFactory is copy, $licenseLoadingType is copy, $demoSetupFactory is copy, $licenseCheckRunnableFactory is copy) {
        self.jinit_DemoGameMidlet_1($clientInformationFactory);
        self.initFields_SpecialDemoGameMidlet();
        self;
    }
    method initView_0() {
    }
    method preInit_0() {
        JR.c('org::allbinary::logic::system::security::licensing::LicenseServerInitFileUtil').new.jinit_LicenseServerInitFileUtil_0().init_0();
    }
}


JR.register('org::allbinary::game::midlet::SpecialDemoGameMidlet', org::allbinary::game::midlet::SpecialDemoGameMidlet);

