# Generated Code Do Not Modify
# package org.allbinary.game.configuration.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::configuration::event::BaseChangedGameFeatureListener;
my $jci_ChangedGameFeatureListener;
my $jsf_ChangedGameFeatureListener__gameFeatureListener = Any;

class org::allbinary::game::configuration::event::ChangedGameFeatureListener is org::allbinary::game::configuration::event::BaseChangedGameFeatureListener {

    submethod TWEAK() { $jci_ChangedGameFeatureListener or org::allbinary::game::configuration::event::ChangedGameFeatureListener.jclinit; }

    method jclinit() {
        return if $jci_ChangedGameFeatureListener;
        $jci_ChangedGameFeatureListener = True;
        org::allbinary::game::configuration::event::BaseChangedGameFeatureListener.jclinit;
        $jsf_ChangedGameFeatureListener__gameFeatureListener = JR.c('org::allbinary::game::configuration::event::ChangedGameFeatureListener').new.jinit_ChangedGameFeatureListener_0();
    }
    method jsget_gameFeatureListener() is rw { $jci_ChangedGameFeatureListener or org::allbinary::game::configuration::event::ChangedGameFeatureListener.jclinit; $jsf_ChangedGameFeatureListener__gameFeatureListener }

    method initFields_ChangedGameFeatureListener() {
        self;
    }

    method jinit_ChangedGameFeatureListener_0() {
        self.jinit_BaseChangedGameFeatureListener_0();
        self.initFields_ChangedGameFeatureListener();
        self;
    }
    method getInstance_0() {
        $jci_ChangedGameFeatureListener or org::allbinary::game::configuration::event::ChangedGameFeatureListener.jclinit;
        return $jsf_ChangedGameFeatureListener__gameFeatureListener;
    }
    method isChangedGameConfiguration_1($gameConfiguration is copy) {
        return self.jf_list.contains_1($gameConfiguration);
    }
}


JR.register('org::allbinary::game::configuration::event::ChangedGameFeatureListener', org::allbinary::game::configuration::event::ChangedGameFeatureListener);

