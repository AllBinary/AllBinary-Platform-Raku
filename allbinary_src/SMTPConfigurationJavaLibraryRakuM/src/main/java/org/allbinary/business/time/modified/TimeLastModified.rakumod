# Generated Code Do Not Modify
# package org.allbinary.business.time.modified
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::time::Time;
my $jci_TimeLastModified;

class org::allbinary::business::time::modified::TimeLastModified is org::allbinary::business::time::Time {

    submethod TWEAK() { $jci_TimeLastModified or org::allbinary::business::time::modified::TimeLastModified.jclinit; }

    method jclinit() {
        return if $jci_TimeLastModified;
        $jci_TimeLastModified = True;
        org::allbinary::business::time::Time.jclinit;
    }

    method initFields_TimeLastModified() {
        self;
    }
    multi method jinit_TimeLastModified_1($time is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_Time_1(JR.c('java::lang::Long').parseLong_1($time));
        self.initFields_TimeLastModified();
        self;
    }
    multi method jinit_TimeLastModified_1(Int $time is copy) {
        self.jinit_Time_1($time);
        self.initFields_TimeLastModified();
        self;
    }
}


JR.register('org::allbinary::business::time::modified::TimeLastModified', org::allbinary::business::time::modified::TimeLastModified);

