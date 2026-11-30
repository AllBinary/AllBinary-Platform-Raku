# Generated Code Do Not Modify
# package org.allbinary.game.score.remote
use v6.d;
need JR;
need java::lang::Object;
my $jci_TestRemoteHighScoresNotFinished;
my $jsf_TestRemoteHighScoresNotFinished__PATH = "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\";

class org::allbinary::game::score::remote::TestRemoteHighScoresNotFinished is java::lang::Object {

    submethod TWEAK() { $jci_TestRemoteHighScoresNotFinished or org::allbinary::game::score::remote::TestRemoteHighScoresNotFinished.jclinit; }

    method jclinit() {
        return if $jci_TestRemoteHighScoresNotFinished;
        $jci_TestRemoteHighScoresNotFinished = True;
    }
    method jsget_PATH() is rw { $jci_TestRemoteHighScoresNotFinished or org::allbinary::game::score::remote::TestRemoteHighScoresNotFinished.jclinit; $jsf_TestRemoteHighScoresNotFinished__PATH }

    method initFields_TestRemoteHighScoresNotFinished() {
        self;
    }
    method jinit_TestRemoteHighScoresNotFinished_0() {
        self.jinit_Object_0();
        self.initFields_TestRemoteHighScoresNotFinished();
        self;
    }
    method main_1($args is copy) {
        $jci_TestRemoteHighScoresNotFinished or org::allbinary::game::score::remote::TestRemoteHighScoresNotFinished.jclinit;
        JR.c('org::allbinary::game::score::remote::TestRemoteHighScoresNotFinished').new.jinit_TestRemoteHighScoresNotFinished_0();
    }
}


JR.register('org::allbinary::game::score::remote::TestRemoteHighScoresNotFinished', org::allbinary::game::score::remote::TestRemoteHighScoresNotFinished);

