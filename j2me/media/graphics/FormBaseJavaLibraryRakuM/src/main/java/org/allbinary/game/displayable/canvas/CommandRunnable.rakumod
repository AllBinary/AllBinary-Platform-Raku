# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Runnable;
my $jci_CommandRunnable;

class org::allbinary::game::displayable::canvas::CommandRunnable is java::lang::Object does java::lang::Runnable {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_commandFormInputProcessor is rw = Any;
    has $.jf_command is rw = Any;

    submethod TWEAK() { $jci_CommandRunnable or org::allbinary::game::displayable::canvas::CommandRunnable.jclinit; }

    method jclinit() {
        return if $jci_CommandRunnable;
        $jci_CommandRunnable = True;
    }

    method initFields_CommandRunnable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_CommandRunnable_2($commandFormInputProcessor is copy, $command is copy) {
        self.jinit_Object_0();
        self.initFields_CommandRunnable();
        $!jf_commandFormInputProcessor = $commandFormInputProcessor;
        $!jf_command = $command;
        self;
    }
    method run_0() {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START_RUNNABLE, self, $!jf_commonStrings.jf_RUN);
            my $canvas = $!jf_commandFormInputProcessor.getCanvas_0();
            my $commandListener = $canvas.getCustomCommandListener_0();
            $commandListener.commandAction_2($!jf_command, $canvas);
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_END_RUNNABLE, self, $!jf_commonStrings.jf_RUN);
            CATCH { default {
                my $jcaughtN78264 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78264, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78264;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN78264);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::displayable::canvas::CommandRunnable', org::allbinary::game::displayable::canvas::CommandRunnable);

