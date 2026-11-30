# Generated Code Do Not Modify
# package org.allbinary.business.time.created
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::time::Time;
my $jci_TimeCreated;

class org::allbinary::business::time::created::TimeCreated is org::allbinary::business::time::Time {

    submethod TWEAK() { $jci_TimeCreated or org::allbinary::business::time::created::TimeCreated.jclinit; }

    method jclinit() {
        return if $jci_TimeCreated;
        $jci_TimeCreated = True;
        org::allbinary::business::time::Time.jclinit;
    }

    method initFields_TimeCreated() {
        self;
    }
    multi method jinit_TimeCreated_1($time is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_Time_1(JR.c('java::lang::Long').parseLong_1($time));
        self.initFields_TimeCreated();
        self;
    }
    multi method jinit_TimeCreated_1(Int $time is copy) {
        self.jinit_Time_1($time);
        self.initFields_TimeCreated();
        self;
    }
}


JR.register('org::allbinary::business::time::created::TimeCreated', org::allbinary::business::time::created::TimeCreated);

