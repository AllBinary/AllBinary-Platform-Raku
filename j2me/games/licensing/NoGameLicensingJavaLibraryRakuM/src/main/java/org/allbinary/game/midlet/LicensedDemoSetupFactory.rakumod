# Generated Code Do Not Modify
# package org.allbinary.game.midlet
use v6.d;
need JR;
need java::lang::Object;
my $jci_LicensedDemoSetupFactory;

class org::allbinary::game::midlet::LicensedDemoSetupFactory is java::lang::Object {

    submethod TWEAK() { $jci_LicensedDemoSetupFactory or org::allbinary::game::midlet::LicensedDemoSetupFactory.jclinit; }

    method jclinit() {
        return if $jci_LicensedDemoSetupFactory;
        $jci_LicensedDemoSetupFactory = True;
    }

    method initFields_LicensedDemoSetupFactory() {
        self;
    }

    method jinit_LicensedDemoSetupFactory_0() {
        self.jinit_Object_0();
        self.initFields_LicensedDemoSetupFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::game::midlet::DemoSetup').new.jinit_DemoSetup_0();
    }
}


JR.register('org::allbinary::game::midlet::LicensedDemoSetupFactory', org::allbinary::game::midlet::LicensedDemoSetupFactory);

