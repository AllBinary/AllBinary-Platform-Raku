# Generated Code Do Not Modify
# package org.allbinary.gui.dialog
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::gui::dialog::CloseJDialogListenerInterface;
my $jci_ExitCloseListener;

class org::allbinary::gui::dialog::ExitCloseListener is java::lang::Object does org::allbinary::gui::dialog::CloseJDialogListenerInterface {

    submethod TWEAK() { $jci_ExitCloseListener or org::allbinary::gui::dialog::ExitCloseListener.jclinit; }

    method jclinit() {
        return if $jci_ExitCloseListener;
        $jci_ExitCloseListener = True;
    }

    method initFields_ExitCloseListener() {
        self;
    }
    method jinit_ExitCloseListener_0() {
        self.jinit_Object_0();
        self.initFields_ExitCloseListener();
        self;
    }
    method onClose_0() {
        JR.c('java::lang::System').exit_1(JR.i32(-1));
    }
}


JR.register('org::allbinary::gui::dialog::ExitCloseListener', org::allbinary::gui::dialog::ExitCloseListener);

