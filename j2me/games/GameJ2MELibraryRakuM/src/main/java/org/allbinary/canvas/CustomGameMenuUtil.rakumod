# Generated Code Do Not Modify
# package org.allbinary.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_CustomGameMenuUtil;

class org::allbinary::canvas::CustomGameMenuUtil is java::lang::Object {

    submethod TWEAK() { $jci_CustomGameMenuUtil or org::allbinary::canvas::CustomGameMenuUtil.jclinit; }

    method jclinit() {
        return if $jci_CustomGameMenuUtil;
        $jci_CustomGameMenuUtil = True;
    }

    method initFields_CustomGameMenuUtil() {
        self;
    }

    method jinit_CustomGameMenuUtil_0() {
        self.jinit_Object_0();
        self.initFields_CustomGameMenuUtil();
        self;
    }
    method add_1($canvas is copy) {
        $jci_CustomGameMenuUtil or org::allbinary::canvas::CustomGameMenuUtil.jclinit;
        my $gameCommandsFactory = JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0();
        if (JR.c('org::allbinary::AppletUtil').isAppletLoader_1($canvas)) {
        } elsif (JR.c('org::allbinary::J2MEUtil').isHTML_0()) {
        } else {
            $canvas.addCommand_1($gameCommandsFactory.jf_EXIT_COMMAND);
        }
    }
}


JR.register('org::allbinary::canvas::CustomGameMenuUtil', org::allbinary::canvas::CustomGameMenuUtil);

