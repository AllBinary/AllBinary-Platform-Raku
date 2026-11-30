# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot
use v6.d;
need JR;
need java::lang::Object;
my $jci_TempInputRobotNames;
my $jsf_TempInputRobotNames__LOW_NAME = 'Low Level';
my $jsf_TempInputRobotNames__SYS_NAME = 'System Drivers';
my $jsf_TempInputRobotNames__DX_NAME = 'DirectX';

class org::allbinary::input::automation::robot::TempInputRobotNames is java::lang::Object {

    submethod TWEAK() { $jci_TempInputRobotNames or org::allbinary::input::automation::robot::TempInputRobotNames.jclinit; }

    method jclinit() {
        return if $jci_TempInputRobotNames;
        $jci_TempInputRobotNames = True;
    }
    method jsget_LOW_NAME() is rw { $jci_TempInputRobotNames or org::allbinary::input::automation::robot::TempInputRobotNames.jclinit; $jsf_TempInputRobotNames__LOW_NAME }
    method jsget_SYS_NAME() is rw { $jci_TempInputRobotNames or org::allbinary::input::automation::robot::TempInputRobotNames.jclinit; $jsf_TempInputRobotNames__SYS_NAME }
    method jsget_DX_NAME() is rw { $jci_TempInputRobotNames or org::allbinary::input::automation::robot::TempInputRobotNames.jclinit; $jsf_TempInputRobotNames__DX_NAME }

    method initFields_TempInputRobotNames() {
        self;
    }
    method jinit_TempInputRobotNames_0() {
        self.jinit_Object_0();
        self.initFields_TempInputRobotNames();
        self;
    }
}


JR.register('org::allbinary::input::automation::robot::TempInputRobotNames', org::allbinary::input::automation::robot::TempInputRobotNames);

