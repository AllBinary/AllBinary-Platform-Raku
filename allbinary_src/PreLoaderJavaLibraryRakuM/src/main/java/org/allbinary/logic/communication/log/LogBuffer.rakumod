# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogBuffer;

class org::allbinary::logic::communication::log::LogBuffer is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_logEntryVector is rw = Any;

    submethod TWEAK() { $jci_LogBuffer or org::allbinary::logic::communication::log::LogBuffer.jclinit; }

    method jclinit() {
        return if $jci_LogBuffer;
        $jci_LogBuffer = True;
    }

    method initFields_LogBuffer() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_LogBuffer_0() {
        self.jinit_Object_0();
        self.initFields_LogBuffer();
        $!jf_logEntryVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method add_1($log is copy) {
        $!jf_logEntryVector.add_1($log);
    }
    method logAll_0() {
        my $size = $!jf_logEntryVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $log = $!jf_logEntryVector.get_1($index);
            $!jf_logUtil.putL_1($log);
        }
        }
    }
}


JR.register('org::allbinary::logic::communication::log::LogBuffer', org::allbinary::logic::communication::log::LogBuffer);

