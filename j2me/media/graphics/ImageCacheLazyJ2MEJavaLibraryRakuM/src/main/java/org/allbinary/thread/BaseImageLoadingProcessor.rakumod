# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
my $jci_BaseImageLoadingProcessor;
my $jsf_BaseImageLoadingProcessor__instance = Any;

class org::allbinary::thread::BaseImageLoadingProcessor is java::lang::Object {

    submethod TWEAK() { $jci_BaseImageLoadingProcessor or org::allbinary::thread::BaseImageLoadingProcessor.jclinit; }

    method jclinit() {
        return if $jci_BaseImageLoadingProcessor;
        $jci_BaseImageLoadingProcessor = True;
        $jsf_BaseImageLoadingProcessor__instance = JR.c('org::allbinary::thread::BaseImageLoadingProcessor').new.jinit_BaseImageLoadingProcessor_0();
    }
    method jsget_instance() is rw { $jci_BaseImageLoadingProcessor or org::allbinary::thread::BaseImageLoadingProcessor.jclinit; $jsf_BaseImageLoadingProcessor__instance }

    method initFields_BaseImageLoadingProcessor() {
        self;
    }

    method jinit_BaseImageLoadingProcessor_0() {
        self.jinit_Object_0();
        self.initFields_BaseImageLoadingProcessor();
        self;
    }
    method getInstance_0() {
        $jci_BaseImageLoadingProcessor or org::allbinary::thread::BaseImageLoadingProcessor.jclinit;
        return $jsf_BaseImageLoadingProcessor__instance;
    }
    method runTask_0() {
    }
}


JR.register('org::allbinary::thread::BaseImageLoadingProcessor', org::allbinary::thread::BaseImageLoadingProcessor);

