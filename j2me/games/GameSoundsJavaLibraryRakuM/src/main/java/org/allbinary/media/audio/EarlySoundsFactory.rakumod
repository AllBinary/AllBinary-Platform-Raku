# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::BaseSoundsFactory;
my $jci_EarlySoundsFactory;
my $jsf_EarlySoundsFactory__instance = Any;

class org::allbinary::media::audio::EarlySoundsFactory is org::allbinary::media::audio::BaseSoundsFactory {

    submethod TWEAK() { $jci_EarlySoundsFactory or org::allbinary::media::audio::EarlySoundsFactory.jclinit; }

    method jclinit() {
        return if $jci_EarlySoundsFactory;
        $jci_EarlySoundsFactory = True;
        org::allbinary::media::audio::BaseSoundsFactory.jclinit;
        $jsf_EarlySoundsFactory__instance = JR.c('org::allbinary::media::audio::EarlySoundsFactory').new.jinit_EarlySoundsFactory_0();
    }
    method jsget_instance() is rw { $jci_EarlySoundsFactory or org::allbinary::media::audio::EarlySoundsFactory.jclinit; $jsf_EarlySoundsFactory__instance }

    method initFields_EarlySoundsFactory() {
        self;
    }

    method jinit_EarlySoundsFactory_0() {
        self.jinit_BaseSoundsFactory_0();
        self.initFields_EarlySoundsFactory();
        self;
    }
    method getSoundInterfaceArray_0() {
        my $soundInterfaceArray = JR.newArray(2, Any);
        my $index = 0;
        $soundInterfaceArray[JR.postInc('INT', $index, 1)] = JR.c('org::allbinary::media::audio::SelectSound').getInstance_0();
        $soundInterfaceArray[JR.postInc('INT', $index, 1)] = JR.c('org::allbinary::media::audio::ErrorSound').getInstance_0();
        return $soundInterfaceArray;
    }
    method getInstance_0() {
        $jci_EarlySoundsFactory or org::allbinary::media::audio::EarlySoundsFactory.jclinit;
        return $jsf_EarlySoundsFactory__instance;
    }
}


JR.register('org::allbinary::media::audio::EarlySoundsFactory', org::allbinary::media::audio::EarlySoundsFactory);

