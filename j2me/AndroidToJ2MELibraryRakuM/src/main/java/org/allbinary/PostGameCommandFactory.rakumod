# Generated Code Do Not Modify
# package org.allbinary
use v6.d;
need JR;
need java::lang::Object;
my $jci_PostGameCommandFactory;
my $jsf_PostGameCommandFactory__instance = Any;

class org::allbinary::PostGameCommandFactory is java::lang::Object {

    submethod TWEAK() { $jci_PostGameCommandFactory or org::allbinary::PostGameCommandFactory.jclinit; }

    method jclinit() {
        return if $jci_PostGameCommandFactory;
        $jci_PostGameCommandFactory = True;
        $jsf_PostGameCommandFactory__instance = JR.c('org::allbinary::PostGameCommandFactory').new.jinit_PostGameCommandFactory_0();
    }
    method jsget_instance() is rw { $jci_PostGameCommandFactory or org::allbinary::PostGameCommandFactory.jclinit; $jsf_PostGameCommandFactory__instance }

    method initFields_PostGameCommandFactory() {
        self;
    }

    method jinit_PostGameCommandFactory_0() {
        self.jinit_Object_0();
        self.initFields_PostGameCommandFactory();
        self;
    }
    method getInstance_0() {
        $jci_PostGameCommandFactory or org::allbinary::PostGameCommandFactory.jclinit;
        return $jsf_PostGameCommandFactory__instance;
    }
    method addCommands_1($canvas is copy) {
        my $operatingSystemInterface = JR.c('org::allbinary::logic::system::os::OperatingSystemFactory').getInstance_0().getOperatingSystemInstance_0();
        my $gameCommandsFactory = JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0();
        if ((!$operatingSystemInterface.isOverScan_0())) {
            $canvas.addCommand_1($gameCommandsFactory.jf_TOGGLE_KEYBOARD);
        }
        JR.c('org::allbinary::game::configuration::feature::MultiPlayerGameFeatureFactory').getInstance_0().addCommands_1($canvas);
    }
}


JR.register('org::allbinary::PostGameCommandFactory', org::allbinary::PostGameCommandFactory);

