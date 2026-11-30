# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
my $jci_SecondaryPlayerQueueFactory;
my $jsf_SecondaryPlayerQueueFactory__SINGLETON = Any;

class org::allbinary::media::audio::SecondaryPlayerQueueFactory is java::lang::Object {

    submethod TWEAK() { $jci_SecondaryPlayerQueueFactory or org::allbinary::media::audio::SecondaryPlayerQueueFactory.jclinit; }

    method jclinit() {
        return if $jci_SecondaryPlayerQueueFactory;
        $jci_SecondaryPlayerQueueFactory = True;
        $jsf_SecondaryPlayerQueueFactory__SINGLETON = JR.c('org::allbinary::media::audio::PlayerQueue').new.jinit_PlayerQueue_1(4);
    }
    method jsget_SINGLETON() is rw { $jci_SecondaryPlayerQueueFactory or org::allbinary::media::audio::SecondaryPlayerQueueFactory.jclinit; $jsf_SecondaryPlayerQueueFactory__SINGLETON }

    method initFields_SecondaryPlayerQueueFactory() {
        self;
    }

    method jinit_SecondaryPlayerQueueFactory_0() {
        self.jinit_Object_0();
        self.initFields_SecondaryPlayerQueueFactory();
        self;
    }
    method getInstance_0() {
        $jci_SecondaryPlayerQueueFactory or org::allbinary::media::audio::SecondaryPlayerQueueFactory.jclinit;
        return $jsf_SecondaryPlayerQueueFactory__SINGLETON;
    }
}


JR.register('org::allbinary::media::audio::SecondaryPlayerQueueFactory', org::allbinary::media::audio::SecondaryPlayerQueueFactory);

