# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
my $jci_LastFetchHighScoresFactory;
my $jsf_LastFetchHighScoresFactory__instance = Any;

class org::allbinary::game::score::LastFetchHighScoresFactory is java::lang::Object {
    has $.jf_highScoresArray is rw = Any;

    submethod TWEAK() { $jci_LastFetchHighScoresFactory or org::allbinary::game::score::LastFetchHighScoresFactory.jclinit; }

    method jclinit() {
        return if $jci_LastFetchHighScoresFactory;
        $jci_LastFetchHighScoresFactory = True;
        $jsf_LastFetchHighScoresFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_LastFetchHighScoresFactory or org::allbinary::game::score::LastFetchHighScoresFactory.jclinit; $jsf_LastFetchHighScoresFactory__instance }

    method initFields_LastFetchHighScoresFactory() {
        $!jf_highScoresArray = JR.c('org::allbinary::game::score::NoHighScoresFactory').getInstance_0().jf_NO_HIGH_SCORES;
        self;
    }

    method jinit_LastFetchHighScoresFactory_0() {
        self.jinit_Object_0();
        self.initFields_LastFetchHighScoresFactory();
        self;
    }
    method getInstance_0() {
        $jci_LastFetchHighScoresFactory or org::allbinary::game::score::LastFetchHighScoresFactory.jclinit;
        if ((JR.same($jsf_LastFetchHighScoresFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_LastFetchHighScoresFactory__instance = JR.c('org::allbinary::game::score::LastFetchHighScoresFactory').new.jinit_LastFetchHighScoresFactory_0();
        }
        return $jsf_LastFetchHighScoresFactory__instance;
    }
}


JR.register('org::allbinary::game::score::LastFetchHighScoresFactory', org::allbinary::game::score::LastFetchHighScoresFactory);

