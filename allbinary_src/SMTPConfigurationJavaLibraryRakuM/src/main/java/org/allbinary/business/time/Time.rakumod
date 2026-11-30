# Generated Code Do Not Modify
# package org.allbinary.business.time
use v6.d;
need JR;
need java::lang::Object;
my $jci_Time;

class org::allbinary::business::time::Time is java::lang::Object {
    has $.jf_timeLong is rw = Any;

    submethod TWEAK() { $jci_Time or org::allbinary::business::time::Time.jclinit; }

    method jclinit() {
        return if $jci_Time;
        $jci_Time = True;
    }

    method initFields_Time() {
        self;
    }
    multi method jinit_Time_1($time is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_Object_0();
        self.initFields_Time();
        $!jf_timeLong = $time;
        self;
    }
    multi method jinit_Time_1(Int $time is copy) {
        self.jinit_Object_0();
        self.initFields_Time();
        $!jf_timeLong = $time;
        self;
    }
    method getLong_0() {
        return $!jf_timeLong;
    }
    method getlong_0() {
        return $!jf_timeLong.longValue_0();
    }
    method toString_0() {
        return self.getLong_0().toString_0();
    }
}


JR.register('org::allbinary::business::time::Time', org::allbinary::business::time::Time);

