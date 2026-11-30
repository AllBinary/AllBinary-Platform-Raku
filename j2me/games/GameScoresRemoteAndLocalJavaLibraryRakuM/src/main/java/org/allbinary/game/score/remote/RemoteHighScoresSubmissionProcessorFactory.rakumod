# Generated Code Do Not Modify
# package org.allbinary.game.score.remote
use v6.d;
need JR;
need java::lang::Object;
my $jci_RemoteHighScoresSubmissionProcessorFactory;
my $jsf_RemoteHighScoresSubmissionProcessorFactory__SINGLETON = Any;

class org::allbinary::game::score::remote::RemoteHighScoresSubmissionProcessorFactory is java::lang::Object {

    submethod TWEAK() { $jci_RemoteHighScoresSubmissionProcessorFactory or org::allbinary::game::score::remote::RemoteHighScoresSubmissionProcessorFactory.jclinit; }

    method jclinit() {
        return if $jci_RemoteHighScoresSubmissionProcessorFactory;
        $jci_RemoteHighScoresSubmissionProcessorFactory = True;
        $jsf_RemoteHighScoresSubmissionProcessorFactory__SINGLETON = JR.c('org::allbinary::game::score::remote::RemoteHighScoresSubmissionProcessor').new.jinit_RemoteHighScoresSubmissionProcessor_0();
    }
    method jsget_SINGLETON() is rw { $jci_RemoteHighScoresSubmissionProcessorFactory or org::allbinary::game::score::remote::RemoteHighScoresSubmissionProcessorFactory.jclinit; $jsf_RemoteHighScoresSubmissionProcessorFactory__SINGLETON }

    method initFields_RemoteHighScoresSubmissionProcessorFactory() {
        self;
    }

    method jinit_RemoteHighScoresSubmissionProcessorFactory_0() {
        self.jinit_Object_0();
        self.initFields_RemoteHighScoresSubmissionProcessorFactory();
        self;
    }
    method getInstance_0() {
        $jci_RemoteHighScoresSubmissionProcessorFactory or org::allbinary::game::score::remote::RemoteHighScoresSubmissionProcessorFactory.jclinit;
        return $jsf_RemoteHighScoresSubmissionProcessorFactory__SINGLETON;
    }
}


JR.register('org::allbinary::game::score::remote::RemoteHighScoresSubmissionProcessorFactory', org::allbinary::game::score::remote::RemoteHighScoresSubmissionProcessorFactory);

