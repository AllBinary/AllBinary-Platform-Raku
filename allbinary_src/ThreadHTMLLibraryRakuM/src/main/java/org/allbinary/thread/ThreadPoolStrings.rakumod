# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
my $jci_ThreadPoolStrings;
my $jsf_ThreadPoolStrings__instance = Any;

class org::allbinary::thread::ThreadPoolStrings is java::lang::Object {
    has $.jf_ADD_TASK is rw = Any;
    has $.jf_START_TASK is rw = Any;
    has $.jf_COMPLETE_TASK is rw = Any;

    submethod TWEAK() { $jci_ThreadPoolStrings or org::allbinary::thread::ThreadPoolStrings.jclinit; }

    method jclinit() {
        return if $jci_ThreadPoolStrings;
        $jci_ThreadPoolStrings = True;
        $jsf_ThreadPoolStrings__instance = JR.c('org::allbinary::thread::ThreadPoolStrings').new.jinit_ThreadPoolStrings_0();
    }
    method jsget_instance() is rw { $jci_ThreadPoolStrings or org::allbinary::thread::ThreadPoolStrings.jclinit; $jsf_ThreadPoolStrings__instance }

    method initFields_ThreadPoolStrings() {
        $!jf_ADD_TASK = 'addTask';
        $!jf_START_TASK = 'Started Task: ';
        $!jf_COMPLETE_TASK = 'Completed Task: ';
        self;
    }

    method jinit_ThreadPoolStrings_0() {
        self.jinit_Object_0();
        self.initFields_ThreadPoolStrings();
        self;
    }
    method getInstance_0() {
        $jci_ThreadPoolStrings or org::allbinary::thread::ThreadPoolStrings.jclinit;
        return $jsf_ThreadPoolStrings__instance;
    }
}


JR.register('org::allbinary::thread::ThreadPoolStrings', org::allbinary::thread::ThreadPoolStrings);

