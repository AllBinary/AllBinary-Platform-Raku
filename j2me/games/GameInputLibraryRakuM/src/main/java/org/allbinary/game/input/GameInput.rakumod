# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameInput;

class org::allbinary::game::input::GameInput is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_gameKeyEventList is rw = Any;
    has $.jf_removalGameKeyEventList is rw = Any;
    has $.jf_isRemoveDuplicateKeyPresses is rw = False;

    submethod TWEAK() { $jci_GameInput or org::allbinary::game::input::GameInput.jclinit; }

    method jclinit() {
        return if $jci_GameInput;
        $jci_GameInput = True;
    }

    method initFields_GameInput() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_GameInput_2($gameKeyEventList is copy, $removalGameKeyEventList is copy) {
        self.jinit_Object_0();
        self.initFields_GameInput();
        $!jf_gameKeyEventList = $gameKeyEventList;
        $!jf_removalGameKeyEventList = $removalGameKeyEventList;
        $!jf_isRemoveDuplicateKeyPresses = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::InputFeatureFactory').getInstance_0().jf_REMOVE_DUPLICATE_KEY_PRESSES);
        self;
    }
    method add_1($gameKeyEvent is copy) {
        if (($!jf_isRemoveDuplicateKeyPresses && $!jf_gameKeyEventList.contains_1($gameKeyEvent))) {
            return;
        }
        if ((($gameKeyEvent).defined)) {
            $!jf_gameKeyEventList.add_1($gameKeyEvent);
        } else {
            $!jf_logUtil.putF_3('Danger Passed Null GameKeyEvent', self, $!jf_commonStrings.jf_ADD);
        }
    }
    method addForRemoval_1($gameKeyEvent is copy) {
        $!jf_removalGameKeyEventList.add_1($gameKeyEvent);
    }
    method isForRemoval_1($gameKeyEvent is copy) {
        return $!jf_removalGameKeyEventList.contains_1($gameKeyEvent);
    }
    method clear_0() {
        $!jf_gameKeyEventList.clear_0();
    }
    method removeNonAIInputGameKeyEvents_0() {
        my $list = $!jf_gameKeyEventList;
        my $gameKeyEvent = Any;
        {
            my $index = $list.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $gameKeyEvent = $list.jf_objectArray[$index];
            if (($gameKeyEvent.getSourceId_0() != 1)) {
                $list.removeAt_1($index);
            }
        }
        }
    }
    method update_0() {
        my $removeList = $!jf_removalGameKeyEventList;
        my $list = $!jf_gameKeyEventList;
        my $size = $removeList.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $anyType = $removeList.jf_objectArray[$index];
            {
                my $index2 = $list.size_0();
                loop (; (JR.inc('INT', $index2, -1) >= 0); ) {
                if ((JR.same($list.jf_objectArray[$index2], $anyType))) {
                    $list.removeAt_1($index2);
                }
            }
            }
        }
        }
        $removeList.clear_0();
    }
    method getRemovalGameKeyEventList_0() {
        return $!jf_removalGameKeyEventList;
    }
    method getGameKeyEventList_0() {
        return $!jf_gameKeyEventList;
    }
}


JR.register('org::allbinary::game::input::GameInput', org::allbinary::game::input::GameInput);

