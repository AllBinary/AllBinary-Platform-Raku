# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::PlayerGameInput;
my $jci_CheatGameInputProcessor;
my $jsf_CheatGameInputProcessor__inputProcessor = Any;

class org::allbinary::game::displayable::canvas::CheatGameInputProcessor is org::allbinary::game::input::PlayerGameInput {
    has $.jf_PROCESS_GAME is rw = Any;
    has $.jf_gameCanvas is rw = Any;
    has $.jf_gameKeyFactory is rw = Any;

    submethod TWEAK() { $jci_CheatGameInputProcessor or org::allbinary::game::displayable::canvas::CheatGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_CheatGameInputProcessor;
        $jci_CheatGameInputProcessor = True;
        org::allbinary::game::input::PlayerGameInput.jclinit;
        $jsf_CheatGameInputProcessor__inputProcessor = JR.c('org::allbinary::game::layer::special::SpecialGameInputFactory').jsget_NO_SPECIAL_GAME_INPUT;
    }
    method jsget_inputProcessor() is rw { $jci_CheatGameInputProcessor or org::allbinary::game::displayable::canvas::CheatGameInputProcessor.jclinit; $jsf_CheatGameInputProcessor__inputProcessor }

    method initFields_CheatGameInputProcessor() {
        $!jf_PROCESS_GAME = 'processGame';
        $!jf_gameKeyFactory = JR.c('org::allbinary::game::input::GameKeyFactory').getInstance_0();
        self;
    }
    method jinit_CheatGameInputProcessor_1($gameCanvas is copy) {
        self.jinit_PlayerGameInput_3(JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0(), JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0(), JR.i32(-1));
        self.initFields_CheatGameInputProcessor();
        $!jf_gameCanvas = $gameCanvas;
        self;
    }
    method update_0() {
        {
            my $gameLayerManager = $!jf_gameCanvas.getLayerManager_0();
            my $list = self.getGameKeyEventList_0();
            my $size = $list.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $anyType = $list.jf_objectArray[$index];
                my $key = JR.c('org::allbinary::game::input::event::GameKeyEventUtil').getKey_1($anyType);
                if (($key == $!jf_gameKeyFactory.jf_LEVEL_DOWN.getId_0())) {
                    $jsf_CheatGameInputProcessor__inputProcessor.strafeLeft_0();
                    last;
                } elsif (($key == $!jf_gameKeyFactory.jf_LEVEL_UP.getId_0())) {
                    $jsf_CheatGameInputProcessor__inputProcessor.strafeRight_0();
                    last;
                }
                if (($key == $!jf_gameKeyFactory.jf_LEFT.getId_0())) {
                    $jsf_CheatGameInputProcessor__inputProcessor.left_0();
                    last;
                } elsif (($key == $!jf_gameKeyFactory.jf_RIGHT.getId_0())) {
                    $jsf_CheatGameInputProcessor__inputProcessor.right_0();
                    last;
                } elsif (($key == $!jf_gameKeyFactory.jf_UP.getId_0())) {
                    $jsf_CheatGameInputProcessor__inputProcessor.up_0();
                    last;
                } elsif (($key == $!jf_gameKeyFactory.jf_DOWN.getId_0())) {
                    $jsf_CheatGameInputProcessor__inputProcessor.down_0();
                    last;
                } elsif (($key == $!jf_gameKeyFactory.jf_KEY_NUM1.getId_0())) {
                    $jsf_CheatGameInputProcessor__inputProcessor.special1_2($gameLayerManager, JR.c('org::allbinary::game::input::event::GameKeyEvent').jsget_NONE);
                    last;
                } elsif (($key == $!jf_gameKeyFactory.jf_KEY_NUM3.getId_0())) {
                    $jsf_CheatGameInputProcessor__inputProcessor.special2_2($gameLayerManager, JR.c('org::allbinary::game::input::event::GameKeyEvent').jsget_NONE);
                    last;
                }
            }
            }
            $list.clear_0();
            CATCH { default {
                my $jcaughtN82984 = JR.caught($_);
                if (JR.instanceOf($jcaughtN82984, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN82984;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_UPDATE, $e);
                } else {
                    JR.throw($jcaughtN82984);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::displayable::canvas::CheatGameInputProcessor', org::allbinary::game::displayable::canvas::CheatGameInputProcessor);

