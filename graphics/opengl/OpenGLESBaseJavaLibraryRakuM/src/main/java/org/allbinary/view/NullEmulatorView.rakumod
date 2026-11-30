# Generated Code Do Not Modify
# package org.allbinary.view
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::view::EmulatorViewInterface;
my $jci_NullEmulatorView;
my $jsf_NullEmulatorView__NULL_EMULATOR_VIEW = Any;

class org::allbinary::view::NullEmulatorView is java::lang::Object does org::allbinary::view::EmulatorViewInterface {

    submethod TWEAK() { $jci_NullEmulatorView or org::allbinary::view::NullEmulatorView.jclinit; }

    method jclinit() {
        return if $jci_NullEmulatorView;
        $jci_NullEmulatorView = True;
        $jsf_NullEmulatorView__NULL_EMULATOR_VIEW = JR.c('org::allbinary::view::NullEmulatorView').new.jinit_NullEmulatorView_0();
    }
    method jsget_NULL_EMULATOR_VIEW() is rw { $jci_NullEmulatorView or org::allbinary::view::NullEmulatorView.jclinit; $jsf_NullEmulatorView__NULL_EMULATOR_VIEW }

    method initFields_NullEmulatorView() {
        self;
    }

    method jinit_NullEmulatorView_0() {
        self.jinit_Object_0();
        self.initFields_NullEmulatorView();
        self;
    }
    method setMidlet_1($midlet is copy) {
    }
    method onEmulatorInitComplete_1($midletActivity is copy) {
    }
    method onSetDisplayable_1($displayable is copy) {
    }
}


JR.register('org::allbinary::view::NullEmulatorView', org::allbinary::view::NullEmulatorView);

