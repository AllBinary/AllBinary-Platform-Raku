# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
my $jci_PrimaryPlayerQueueFactory;
my $jsf_PrimaryPlayerQueueFactory__SINGLETON = Any;

class org::allbinary::media::audio::PrimaryPlayerQueueFactory is java::lang::Object {

    submethod TWEAK() { $jci_PrimaryPlayerQueueFactory or org::allbinary::media::audio::PrimaryPlayerQueueFactory.jclinit; }

    method jclinit() {
        return if $jci_PrimaryPlayerQueueFactory;
        $jci_PrimaryPlayerQueueFactory = True;
        $jsf_PrimaryPlayerQueueFactory__SINGLETON = JR.c('org::allbinary::media::audio::PlayerQueue').new.jinit_PlayerQueue_1(4);
    }
    method jsget_SINGLETON() is rw { $jci_PrimaryPlayerQueueFactory or org::allbinary::media::audio::PrimaryPlayerQueueFactory.jclinit; $jsf_PrimaryPlayerQueueFactory__SINGLETON }

    method initFields_PrimaryPlayerQueueFactory() {
        self;
    }

    method jinit_PrimaryPlayerQueueFactory_0() {
        self.jinit_Object_0();
        self.initFields_PrimaryPlayerQueueFactory();
        self;
    }
    method getInstance_0() {
        $jci_PrimaryPlayerQueueFactory or org::allbinary::media::audio::PrimaryPlayerQueueFactory.jclinit;
        return $jsf_PrimaryPlayerQueueFactory__SINGLETON;
    }
}


JR.register('org::allbinary::media::audio::PrimaryPlayerQueueFactory', org::allbinary::media::audio::PrimaryPlayerQueueFactory);

