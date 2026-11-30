# Generated Code Do Not Modify
# package org.allbinary.game.ai.path
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicDirectionAIHelper;

class org::allbinary::game::ai::path::BasicDirectionAIHelper is java::lang::Object {
    has $.jf_name is rw = Any;
    has $.jf_angleInfo is rw = Any;

    submethod TWEAK() { $jci_BasicDirectionAIHelper or org::allbinary::game::ai::path::BasicDirectionAIHelper.jclinit; }

    method jclinit() {
        return if $jci_BasicDirectionAIHelper;
        $jci_BasicDirectionAIHelper = True;
    }

    method initFields_BasicDirectionAIHelper() {
        self;
    }
    method jinit_BasicDirectionAIHelper_2($name is copy, $angleInfo is copy) {
        self.jinit_Object_0();
        self.initFields_BasicDirectionAIHelper();
        $!jf_name = $name;
        $!jf_angleInfo = $angleInfo;
        self;
    }
    method turnAI_1($frame is copy) {
        my $keyDirection = JR.i32(-1);
        my $directionAngle = $!jf_angleInfo.getAngleIncrementInfo_0().getFrameAngle_1($frame);
        my $angle = $!jf_angleInfo.getAngle_0();
        my $degrees = JR.c('java::lang::Math').abs_1(JR.i32($directionAngle - $angle));
        if (($degrees < 180)) {
            if (($angle > $directionAngle)) {
                $keyDirection = JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT;
            } elsif (($angle < $directionAngle)) {
                $keyDirection = JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT;
            }
        } else {
            if (($angle > $directionAngle)) {
                $keyDirection = JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT;
            } elsif (($angle < $directionAngle)) {
                $keyDirection = JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT;
            }
        }
        return $keyDirection;
    }
    method getAIKeyPressed_1($frame is copy) {
        my $angle = JR.i16($!jf_angleInfo.getAngleIncrementInfo_0().getFrameAngle_1($frame.intValue_0()));
        if (($!jf_angleInfo.getAngle_0() != $angle)) {
            return self.turnAI_1($frame.intValue_0());
        } else {
            return JR.c('javax::microedition::lcdui::Canvas').jsget_UP;
        }
    }
    method getAIKeyPressedFromDirection_1($geographicMapDirectionData is copy) {
        my $keyDirection = JR.i32(-1);
        my $angleIncrementInfo = $!jf_angleInfo.getAngleIncrementInfo_0();
        my $directionFactory = JR.c('org::allbinary::direction::DirectionFactory').getInstance_0();
        if ((JR.same($geographicMapDirectionData, $directionFactory.jf_DOWN))) {
            $keyDirection = self.getAIKeyPressed_1($angleIncrementInfo.jf_DOWN_FRAME);
        } elsif ((JR.same($geographicMapDirectionData, $directionFactory.jf_UP))) {
            $keyDirection = self.getAIKeyPressed_1($angleIncrementInfo.jf_UP_FRAME);
        } elsif ((JR.same($geographicMapDirectionData, $directionFactory.jf_LEFT))) {
            $keyDirection = self.getAIKeyPressed_1($angleIncrementInfo.jf_LEFT_FRAME);
        } elsif ((JR.same($geographicMapDirectionData, $directionFactory.jf_RIGHT))) {
            $keyDirection = self.getAIKeyPressed_1($angleIncrementInfo.jf_RIGHT_FRAME);
        }
        return $keyDirection;
    }
    method getAngleInfoP_0() {
        return $!jf_angleInfo;
    }
    method getName_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::game::ai::path::BasicDirectionAIHelper', org::allbinary::game::ai::path::BasicDirectionAIHelper);

