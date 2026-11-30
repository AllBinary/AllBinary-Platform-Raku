# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::rms::RecordComparator;
my $jci_ScoreComparator;

class org::allbinary::game::score::ScoreComparator is java::lang::Object does javax::microedition::rms::RecordComparator {
    has $.jf_logUtil is rw = Any;
    has $.jf_isHighestBest is rw = False;

    submethod TWEAK() { $jci_ScoreComparator or org::allbinary::game::score::ScoreComparator.jclinit; }

    method jclinit() {
        return if $jci_ScoreComparator;
        $jci_ScoreComparator = True;
    }

    method initFields_ScoreComparator() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ScoreComparator_1($isHighestBest is copy) {
        self.jinit_Object_0();
        self.initFields_ScoreComparator();
        $!jf_isHighestBest = $isHighestBest;
        self;
    }
    method getBestScore_0() {
        return ($!jf_isHighestBest ?? JR.c('java::lang::Long').jsget_MAX_VALUE !! 0);
    }
    method compare_2($recordOne is copy, $recordTwo is copy) {
        my $byteArrayInputStreamOne = JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1($recordOne);
        my $inputStreamOne = JR.c('java::io::DataInputStream').new.jinit_DataInputStream_1($byteArrayInputStreamOne);
        my $byteArrayInputStreamTwo = JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1($recordTwo);
        my $inputStreamTwo = JR.c('java::io::DataInputStream').new.jinit_DataInputStream_1($byteArrayInputStreamTwo);
        my $scoreOne = 0;
        my $scoreTwo = 0;
        {
            $inputStreamOne.readUTF_0();
            $inputStreamTwo.readUTF_0();
            $scoreOne = $inputStreamOne.readLong_0();
            $scoreTwo = $inputStreamTwo.readLong_0();
            CATCH { default {
                my $jcaughtN69722 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69722, JR.c('java::io::EOFException'))) {
                    my $e = $jcaughtN69722;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'compare', $e);
                } elsif (JR.instanceOf($jcaughtN69722, JR.c('java::io::IOException'))) {
                    my $e = $jcaughtN69722;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'compare', $e);
                } elsif (JR.instanceOf($jcaughtN69722, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69722;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'compare', $e);
                } else {
                    JR.throw($jcaughtN69722);
                }
            } }
        }
        if ($!jf_isHighestBest) {
            return self.getHighTooLow_2($scoreOne, $scoreTwo);
        } else {
            return self.getLowTooHigh_2($scoreOne, $scoreTwo);
        }
    }
    method getHighTooLow_2($scoreOne is copy, $scoreTwo is copy) {
        if (($scoreOne > $scoreTwo)) {
            return JR.c('javax::microedition::rms::RecordComparator_jstatics').jsget_PRECEDES;
        } elsif (($scoreOne < $scoreTwo)) {
            return JR.c('javax::microedition::rms::RecordComparator_jstatics').jsget_FOLLOWS;
        } else {
            return JR.c('javax::microedition::rms::RecordComparator_jstatics').jsget_EQUIVALENT;
        }
    }
    method getLowTooHigh_2($scoreOne is copy, $scoreTwo is copy) {
        if (($scoreOne < $scoreTwo)) {
            return JR.c('javax::microedition::rms::RecordComparator_jstatics').jsget_PRECEDES;
        } elsif (($scoreOne > $scoreTwo)) {
            return JR.c('javax::microedition::rms::RecordComparator_jstatics').jsget_FOLLOWS;
        } else {
            return JR.c('javax::microedition::rms::RecordComparator_jstatics').jsget_EQUIVALENT;
        }
    }
}


JR.register('org::allbinary::game::score::ScoreComparator', org::allbinary::game::score::ScoreComparator);

