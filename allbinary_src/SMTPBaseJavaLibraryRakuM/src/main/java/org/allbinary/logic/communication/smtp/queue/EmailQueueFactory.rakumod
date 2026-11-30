# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.queue
use v6.d;
need JR;
need java::lang::Object;
my $jci_EmailQueueFactory;
my $jsf_EmailQueueFactory__emailQueueInterface = Any;

class org::allbinary::logic::communication::smtp::queue::EmailQueueFactory is java::lang::Object {

    submethod TWEAK() { $jci_EmailQueueFactory or org::allbinary::logic::communication::smtp::queue::EmailQueueFactory.jclinit; }

    method jclinit() {
        return if $jci_EmailQueueFactory;
        $jci_EmailQueueFactory = True;
        $jsf_EmailQueueFactory__emailQueueInterface = JR.c('org::allbinary::logic::communication::smtp::queue::BasicEmailQueue').getInstance_0();
    }
    method jsget_emailQueueInterface() is rw { $jci_EmailQueueFactory or org::allbinary::logic::communication::smtp::queue::EmailQueueFactory.jclinit; $jsf_EmailQueueFactory__emailQueueInterface }

    method initFields_EmailQueueFactory() {
        self;
    }
    method jinit_EmailQueueFactory_0() {
        self.jinit_Object_0();
        self.initFields_EmailQueueFactory();
        self;
    }
    method getInstance_0() {
        $jci_EmailQueueFactory or org::allbinary::logic::communication::smtp::queue::EmailQueueFactory.jclinit;
        return $jsf_EmailQueueFactory__emailQueueInterface;
    }
}


JR.register('org::allbinary::logic::communication::smtp::queue::EmailQueueFactory', org::allbinary::logic::communication::smtp::queue::EmailQueueFactory);

