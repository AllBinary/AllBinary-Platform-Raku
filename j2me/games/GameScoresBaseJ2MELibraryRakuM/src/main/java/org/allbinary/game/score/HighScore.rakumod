# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
my $jci_HighScore;

class org::allbinary::game::score::HighScore is java::lang::Object {
    has $.jf_id is rw = 0;
    has $.jf_name is rw = Any;
    has $.jf_gameInfo is rw = Any;
    has $.jf_score is rw = 0;
    has $.jf_scoreString is rw = Any;

    submethod TWEAK() { $jci_HighScore or org::allbinary::game::score::HighScore.jclinit; }

    method jclinit() {
        return if $jci_HighScore;
        $jci_HighScore = True;
    }

    method initFields_HighScore() {
        self;
    }
    method jinit_HighScore_4($id is copy, $name is copy, $gameInfo is copy, $score is copy) {
        self.jinit_Object_0();
        self.initFields_HighScore();
        $!jf_id = $id;
        $!jf_name = $name;
        $!jf_gameInfo = $gameInfo;
        $!jf_score = $score;
        $!jf_scoreString = JR.c('java::lang::Long').toString_1($!jf_score);
        self;
    }
    method getId_0() {
        return $!jf_id;
    }
    method getName_0() {
        return $!jf_name;
    }
    method getScore_0() {
        return $!jf_score;
    }
    method getAsBytes_0() {
        my $byteArrayOutputStream = JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_0();
        my $outputStream = JR.c('java::io::DataOutputStream').new.jinit_DataOutputStream_1($byteArrayOutputStream);
        $outputStream.writeUTF_1(self.getName_0());
        $outputStream.writeLong_1(self.getScore_0());
        return $byteArrayOutputStream.toByteArray_0();
    }
    method getGameInfo_0() {
        return $!jf_gameInfo;
    }
    method getScoreString_0() {
        return $!jf_scoreString;
    }
    method setName_1($name is copy) {
        $!jf_name = $name;
    }
    method toString_0() {
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_name).append_1($commonSeps.jf_COLON).appendlong_1($!jf_score).append_1($commonSeps.jf_FORWARD_SLASH).append_1($!jf_scoreString).toString_0();
    }
}


JR.register('org::allbinary::game::score::HighScore', org::allbinary::game::score::HighScore);

