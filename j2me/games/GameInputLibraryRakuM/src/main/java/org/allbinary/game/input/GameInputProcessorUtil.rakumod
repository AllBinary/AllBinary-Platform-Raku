# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameInputProcessorUtil;

class org::allbinary::game::input::GameInputProcessorUtil is java::lang::Object {

    submethod TWEAK() { $jci_GameInputProcessorUtil or org::allbinary::game::input::GameInputProcessorUtil.jclinit; }

    method jclinit() {
        return if $jci_GameInputProcessorUtil;
        $jci_GameInputProcessorUtil = True;
    }

    method initFields_GameInputProcessorUtil() {
        self;
    }

    method jinit_GameInputProcessorUtil_0() {
        self.jinit_Object_0();
        self.initFields_GameInputProcessorUtil();
        self;
    }
    method init_1($inputProcessorArray is copy) {
        $jci_GameInputProcessorUtil or org::allbinary::game::input::GameInputProcessorUtil.jclinit;
        my $noInputProcessor = JR.c('org::allbinary::game::input::GameInputProcessor').getInstance_0();
        my $total = JR.c('org::allbinary::game::input::InputFactory').getInstance_0().jf_MAX;
        {
            my $index = 0;
            loop (; ($index < $total); JR.inc('INT', $index, 1)) {
            my $inputProcessorCanBeNull = $inputProcessorArray[$index];
            if ((!($inputProcessorCanBeNull).defined)) {
                $inputProcessorArray[$index] = $noInputProcessor;
            }
        }
        }
    }
}


JR.register('org::allbinary::game::input::GameInputProcessorUtil', org::allbinary::game::input::GameInputProcessorUtil);

