# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
my $jci_NumberOnOwnGroupSequenceAIFactory;

class org::allbinary::game::ag::ai::NumberOnOwnGroupSequenceAIFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_NumberOnOwnGroupSequenceAIFactory or org::allbinary::game::ag::ai::NumberOnOwnGroupSequenceAIFactory.jclinit; }

    method jclinit() {
        return if $jci_NumberOnOwnGroupSequenceAIFactory;
        $jci_NumberOnOwnGroupSequenceAIFactory = True;
    }

    method initFields_NumberOnOwnGroupSequenceAIFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_NumberOnOwnGroupSequenceAIFactory_0() {
        self.jinit_Object_0();
        self.initFields_NumberOnOwnGroupSequenceAIFactory();
        self;
    }
    method getInstance_4($hashtable is copy, $artificialIntelligenceInterface is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        my $integerArray = JR.c('org::allbinary::game::ag::ai::NumberInSameGroupSequence').getInstance_0().jf_NUMBER_ON_SAME_TEAM_SEQUENCE;
        my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        {
            my $index = 0;
            loop (; ($index < $integerArray.elems); JR.inc('INT', $index, 1)) {
            my $integerCanBeNull = $hashtable.get_1($integerArray[$index]);
            if ((!($integerCanBeNull).defined)) {
                last;
            }
            $list.add_1($integerCanBeNull);
        }
        }
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('Total AI Properties: ');
        $stringBuffer.appendint_1($list.size_0());
        $stringBuffer.append_1(' == Total AI: ');
        $stringBuffer.appendint_1($artificialIntelligenceInterface.elems);
        $stringBuffer.append_1(' + 1');
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $commonStrings.jf_GET_INSTANCE);
        if ((JR.i32($artificialIntelligenceInterface.elems - 1) > $list.size_0())) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Not enough AI properties.'));
        }
        if ((JR.i32($artificialIntelligenceInterface.elems - 1) < $list.size_0())) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Too Many AI properties.'));
        }
        my $numberOnSameTeam = JR.newArray($list.size_0(), Any);
        {
            my $index = 0;
            loop (; ($index < $numberOnSameTeam.elems); JR.inc('INT', $index, 1)) {
            $numberOnSameTeam[$index] = $list.jf_objectArray[$index];
        }
        }
        return JR.c('org::allbinary::game::ag::ai::NumberOnOwnGroupSequenceAI').new.jinit_NumberOnOwnGroupSequenceAI_4($numberOnSameTeam, $artificialIntelligenceInterface, $ownerLayerInterface, $gameInput);
    }
}


JR.register('org::allbinary::game::ag::ai::NumberOnOwnGroupSequenceAIFactory', org::allbinary::game::ag::ai::NumberOnOwnGroupSequenceAIFactory);

