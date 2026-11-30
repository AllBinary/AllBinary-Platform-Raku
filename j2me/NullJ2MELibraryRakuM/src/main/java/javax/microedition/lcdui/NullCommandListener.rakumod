# Generated Code Do Not Modify
# package javax.microedition.lcdui
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::lcdui::CommandListener;
my $jci_NullCommandListener;
my $jsf_NullCommandListener__NULL_COMMAND_LISTENER = Any;

class javax::microedition::lcdui::NullCommandListener is java::lang::Object does javax::microedition::lcdui::CommandListener {

    submethod TWEAK() { $jci_NullCommandListener or javax::microedition::lcdui::NullCommandListener.jclinit; }

    method jclinit() {
        return if $jci_NullCommandListener;
        $jci_NullCommandListener = True;
        $jsf_NullCommandListener__NULL_COMMAND_LISTENER = JR.c('javax::microedition::lcdui::NullCommandListener').new.jinit_NullCommandListener_0();
    }
    method jsget_NULL_COMMAND_LISTENER() is rw { $jci_NullCommandListener or javax::microedition::lcdui::NullCommandListener.jclinit; $jsf_NullCommandListener__NULL_COMMAND_LISTENER }

    method initFields_NullCommandListener() {
        self;
    }

    method jinit_NullCommandListener_0() {
        self.jinit_Object_0();
        self.initFields_NullCommandListener();
        self;
    }
    method commandAction_2($c is copy, $d is copy) {
    }
}


JR.register('javax::microedition::lcdui::NullCommandListener', javax::microedition::lcdui::NullCommandListener);

