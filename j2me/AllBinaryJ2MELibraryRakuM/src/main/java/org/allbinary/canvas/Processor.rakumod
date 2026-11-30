# Generated Code Do Not Modify
# package org.allbinary.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_Processor;
my $jsf_Processor__SINGLETON = Any;

class org::allbinary::canvas::Processor is java::lang::Object {

    submethod TWEAK() { $jci_Processor or org::allbinary::canvas::Processor.jclinit; }

    method jclinit() {
        return if $jci_Processor;
        $jci_Processor = True;
        $jsf_Processor__SINGLETON = JR.c('org::allbinary::canvas::Processor').new.jinit_Processor_0();
    }
    method jsget_SINGLETON() is rw { $jci_Processor or org::allbinary::canvas::Processor.jclinit; $jsf_Processor__SINGLETON }

    method initFields_Processor() {
        self;
    }

    method jinit_Processor_0() {
        self.jinit_Object_0();
        self.initFields_Processor();
        self;
    }
    method getInstance_0() {
        $jci_Processor or org::allbinary::canvas::Processor.jclinit;
        return $jsf_Processor__SINGLETON;
    }
    method process_0() {
    }
    method processt_1($timeDelta is copy) {
    }
}


JR.register('org::allbinary::canvas::Processor', org::allbinary::canvas::Processor);

