# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::PlayerGameInput;
my $jci_GameInputProcessorComposite;

class org::allbinary::game::input::GameInputProcessorComposite is org::allbinary::game::input::PlayerGameInput {
    has $.jf_name is rw = Any;
    has $.jf_gameInputProcessorInterface is rw = Any;
    has $.jf_NAME_LABEL is rw = Any;

    submethod TWEAK() { $jci_GameInputProcessorComposite or org::allbinary::game::input::GameInputProcessorComposite.jclinit; }

    method jclinit() {
        return if $jci_GameInputProcessorComposite;
        $jci_GameInputProcessorComposite = True;
        org::allbinary::game::input::PlayerGameInput.jclinit;
    }

    method initFields_GameInputProcessorComposite() {
        $!jf_NAME_LABEL = ' GameInputProcessorInterface: ';
        self;
    }
    method jinit_GameInputProcessorComposite_2($name is copy, $gameInputProcessorInterface is copy) {
        self.jinit_PlayerGameInput_3(JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0(), JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0(), JR.i32(-1));
        self.initFields_GameInputProcessorComposite();
        $!jf_name = $name;
        $!jf_gameInputProcessorInterface = $gameInputProcessorInterface;
        self;
    }
    method update_0() {
        {
            my $list = self.getGameKeyEventList_0();
            $!jf_gameInputProcessorInterface.onInput_1($list);
            CATCH { default {
                my $jcaughtN68230 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68230, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68230;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_UPDATE, $e);
                } else {
                    JR.throw($jcaughtN68230);
                }
            } }
        }
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.org::allbinary::game::input::PlayerGameInput::toString_0()).append_1($!jf_NAME_LABEL).append_1($!jf_name).toString_0();
    }
}


JR.register('org::allbinary::game::input::GameInputProcessorComposite', org::allbinary::game::input::GameInputProcessorComposite);

