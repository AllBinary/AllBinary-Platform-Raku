# Generated Code Do Not Modify
# package org.allbinary.midlet
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::midlet::AllBinaryMidlet;
my $jci_ProgressMidlet;

class org::allbinary::midlet::ProgressMidlet is org::allbinary::midlet::AllBinaryMidlet {
    has $.jf_logUtil is rw = Any;
    has $.jf_abeClientInformation is rw = Any;

    submethod TWEAK() { $jci_ProgressMidlet or org::allbinary::midlet::ProgressMidlet.jclinit; }

    method jclinit() {
        return if $jci_ProgressMidlet;
        $jci_ProgressMidlet = True;
        org::allbinary::midlet::AllBinaryMidlet.jclinit;
    }

    method initFields_ProgressMidlet() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ProgressMidlet_1($clientInformationFactory is copy) {
        self.jinit_AllBinaryMidlet_0();
        self.initFields_ProgressMidlet();
        self.preInit_0();
        $!jf_abeClientInformation = $clientInformationFactory.getInstance_0();
        self;
    }
    method preInit_0() {
    }
    method exitProgress_1($isProgress is copy) {
        my $processor = JR.c('org::allbinary::midlet::MidletExitProcessorFactory').getInstance_0().getExitInstance_1(self);
        {
            my $primaryThreadPool = JR.c('org::allbinary::thread::PrimaryThreadPool').getInstance_0();
            my $runnable = JR.c('org::allbinary::midlet::ExitRunnable').new.jinit_ExitRunnable_3(self, $processor, $isProgress);
            $primaryThreadPool.runTask_1($runnable);
            CATCH { default {
                my $jcaughtN72720 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72720, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72720;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'exit', $e);
            {
                $processor.process_0();
                CATCH { default {
                    my $jcaughtN72935 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN72935, JR.c('java::lang::Exception'))) {
                        my $e2 = $jcaughtN72935;
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'exit', $e);
                    } else {
                        JR.throw($jcaughtN72935);
                    }
                } }
            }
                } else {
                    JR.throw($jcaughtN72720);
                }
            } }
        }
    }
}


JR.register('org::allbinary::midlet::ProgressMidlet', org::allbinary::midlet::ProgressMidlet);

