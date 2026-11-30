# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogData;

class org::allbinary::logic::communication::log::LogData is java::lang::Object {
    has $.jf_MAX is rw = 0;
    has $.jf_extension is rw = Any;
    has $.jf_backupFileExt is rw = Any;
    has $.jf_ALLBINARY is rw = Any;
    has $.jf_NAME is rw = Any;
    has $.jf_DESCRIPTION is rw = Any;

    submethod TWEAK() { $jci_LogData or org::allbinary::logic::communication::log::LogData.jclinit; }

    method jclinit() {
        return if $jci_LogData;
        $jci_LogData = True;
    }

    method initFields_LogData() {
        $!jf_MAX = 5000000;
        $!jf_extension = 'log';
        $!jf_backupFileExt = (JR.s((JR.s((JR.s(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP) ~ JR.s('bak'))) ~ JR.s(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP))) ~ JR.s('txt'));
        $!jf_ALLBINARY = 'allbinary';
        $!jf_NAME = 'LOG_NAME';
        $!jf_DESCRIPTION = 'LOG_DESCRIPTION';
        self;
    }

    method jinit_LogData_0() {
        self.jinit_Object_0();
        self.initFields_LogData();
        self;
    }
}


JR.register('org::allbinary::logic::communication::log::LogData', org::allbinary::logic::communication::log::LogData);

