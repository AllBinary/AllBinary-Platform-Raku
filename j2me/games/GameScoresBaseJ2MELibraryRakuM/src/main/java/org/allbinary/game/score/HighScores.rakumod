# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::HighScoresInterface;
my $jci_HighScores;

class org::allbinary::game::score::HighScores is java::lang::Object does org::allbinary::game::score::HighScoresInterface {
    has $.jf_orderedHighScoresList is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_heading is rw = Any;
    has $.jf_columnOneHeading is rw = Any;
    has $.jf_columnTwoHeading is rw = Any;

    submethod TWEAK() { $jci_HighScores or org::allbinary::game::score::HighScores.jclinit; }

    method jclinit() {
        return if $jci_HighScores;
        $jci_HighScores = True;
    }

    method initFields_HighScores() {
        $!jf_orderedHighScoresList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_columnOneHeading = 'Name';
        self;
    }
    method jinit_HighScores_3($name is copy, $heading is copy, $columnTwoHeading is copy) {
        self.jinit_Object_0();
        self.initFields_HighScores();
        $!jf_name = $name;
        $!jf_heading = $heading;
        $!jf_columnTwoHeading = $columnTwoHeading;
        self;
    }
    method setList_1($orderedHighScoresList is copy) {
        $!jf_orderedHighScoresList = $orderedHighScoresList;
    }
    method getList_0() {
        return $!jf_orderedHighScoresList;
    }
    method getName_0() {
        return $!jf_name;
    }
    method getTotal_0() {
        return self.getList_0().size_0();
    }
    method addHighScore_1($newHighScore is copy) {
        $!jf_orderedHighScoresList.add_1($newHighScore);
    }
    method getHeading_0() {
        return $!jf_heading;
    }
    method getColumnOneHeading_0() {
        return $!jf_columnOneHeading;
    }
    method getColumnTwoHeading_0() {
        return $!jf_columnTwoHeading;
    }
    method isBestScore_1($newHighScore is copy) {
        return False;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('HighScores: ');
        $stringBuffer.append_1($!jf_heading);
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_TOTAL_LABEL);
        $stringBuffer.appendint_1($!jf_orderedHighScoresList.size_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::score::HighScores', org::allbinary::game::score::HighScores);

