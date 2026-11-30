# Generated Code Do Not Modify
# package org.allbinary.game.score.remote
use v6.d;
need JR;
need java::lang::Object;
my $jci_RemoteHighScoresProcessorFactory;
my $jsf_RemoteHighScoresProcessorFactory__SINGLETON = Any;

class org::allbinary::game::score::remote::RemoteHighScoresProcessorFactory is java::lang::Object {

    submethod TWEAK() { $jci_RemoteHighScoresProcessorFactory or org::allbinary::game::score::remote::RemoteHighScoresProcessorFactory.jclinit; }

    method jclinit() {
        return if $jci_RemoteHighScoresProcessorFactory;
        $jci_RemoteHighScoresProcessorFactory = True;
        $jsf_RemoteHighScoresProcessorFactory__SINGLETON = JR.c('org::allbinary::game::score::remote::RemoteHighScoresProcessor').new.jinit_RemoteHighScoresProcessor_0();
    }
    method jsget_SINGLETON() is rw { $jci_RemoteHighScoresProcessorFactory or org::allbinary::game::score::remote::RemoteHighScoresProcessorFactory.jclinit; $jsf_RemoteHighScoresProcessorFactory__SINGLETON }

    method initFields_RemoteHighScoresProcessorFactory() {
        self;
    }

    method jinit_RemoteHighScoresProcessorFactory_0() {
        self.jinit_Object_0();
        self.initFields_RemoteHighScoresProcessorFactory();
        self;
    }
    method getInstance_0() {
        $jci_RemoteHighScoresProcessorFactory or org::allbinary::game::score::remote::RemoteHighScoresProcessorFactory.jclinit;
        return $jsf_RemoteHighScoresProcessorFactory__SINGLETON;
    }
}


JR.register('org::allbinary::game::score::remote::RemoteHighScoresProcessorFactory', org::allbinary::game::score::remote::RemoteHighScoresProcessorFactory);

