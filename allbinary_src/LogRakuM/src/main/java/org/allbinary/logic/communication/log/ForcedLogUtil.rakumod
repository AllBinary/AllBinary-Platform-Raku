# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_ForcedLogUtil;

class org::allbinary::logic::communication::log::ForcedLogUtil is java::lang::Object {

    submethod TWEAK() { $jci_ForcedLogUtil or org::allbinary::logic::communication::log::ForcedLogUtil.jclinit; }

    method jclinit() {
        return if $jci_ForcedLogUtil;
        $jci_ForcedLogUtil = True;
    }

    method initFields_ForcedLogUtil() {
        self;
    }

    method jinit_ForcedLogUtil_0() {
        self.jinit_Object_0();
        self.initFields_ForcedLogUtil();
        self;
    }
    method log_2($message is copy, $anyType is copy) {
        $jci_ForcedLogUtil or org::allbinary::logic::communication::log::ForcedLogUtil.jclinit;
        {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($message));
            CATCH { default {
                my $jcaughtN66467 = JR.caught($_);
                if (JR.instanceOf($jcaughtN66467, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN66467;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_EXCEPTION, $anyType, 'log', $e);
                } else {
                    JR.throw($jcaughtN66467);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::communication::log::ForcedLogUtil', org::allbinary::logic::communication::log::ForcedLogUtil);

