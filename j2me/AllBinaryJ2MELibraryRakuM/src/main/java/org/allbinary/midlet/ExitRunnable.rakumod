# Generated Code Do Not Modify
# package org.allbinary.midlet
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Runnable;
my $jci_ExitRunnable;

class org::allbinary::midlet::ExitRunnable is java::lang::Object does java::lang::Runnable {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_midlet is rw = Any;
    has $.jf_processor is rw = Any;
    has $.jf_isProgress is rw = False;

    submethod TWEAK() { $jci_ExitRunnable or org::allbinary::midlet::ExitRunnable.jclinit; }

    method jclinit() {
        return if $jci_ExitRunnable;
        $jci_ExitRunnable = True;
    }

    method initFields_ExitRunnable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_ExitRunnable_3($midlet is copy, $processor is copy, $isProgress is copy) {
        self.jinit_Object_0();
        self.initFields_ExitRunnable();
        $!jf_midlet = $midlet;
        $!jf_isProgress = $isProgress;
        $!jf_processor = $processor;
        self;
    }
    method run_0() {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START_RUNNABLE, self, $!jf_commonStrings.jf_RUN);
            $!jf_midlet.destroyAppInRunnable_2(False, $!jf_isProgress);
            $!jf_midlet.setDisplay_1(JR.c('javax::microedition::lcdui::NullCanvas').jsget_NULL_CANVAS);
            $!jf_midlet.notifyDestroyed_0();
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_END_RUNNABLE, self, $!jf_commonStrings.jf_RUN);
            $!jf_processor.process_0();
            CATCH { default {
                my $jcaughtN75481 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75481, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75481;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_RUN, $e);
            {
                $!jf_processor.process_0();
                CATCH { default {
                    my $jcaughtN75847 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN75847, JR.c('java::lang::Exception'))) {
                        my $e2 = $jcaughtN75847;
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_RUN, $e);
                    } else {
                        JR.throw($jcaughtN75847);
                    }
                } }
            }
                } else {
                    JR.throw($jcaughtN75481);
                }
            } }
        }
    }
}


JR.register('org::allbinary::midlet::ExitRunnable', org::allbinary::midlet::ExitRunnable);

