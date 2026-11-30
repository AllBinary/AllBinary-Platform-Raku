# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ag::ai::scroller::BasePatrolAI;
my $jci_RandomPatrolAI;

class org::allbinary::game::ag::ai::scroller::RandomPatrolAI is org::allbinary::game::ag::ai::scroller::BasePatrolAI {
    has $.jf_changedDirection is rw = False;

    submethod TWEAK() { $jci_RandomPatrolAI or org::allbinary::game::ag::ai::scroller::RandomPatrolAI.jclinit; }

    method jclinit() {
        return if $jci_RandomPatrolAI;
        $jci_RandomPatrolAI = True;
        org::allbinary::game::ag::ai::scroller::BasePatrolAI.jclinit;
    }

    method initFields_RandomPatrolAI() {
        $!jf_changedDirection = True;
        self;
    }
    method jinit_RandomPatrolAI_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_BasePatrolAI_3($hashtable, $ownerLayerInterface, $gameInput);
        self.initFields_RandomPatrolAI();
        self.updateRandomDistance_0();
        self;
    }
    method updateRandomDistance_0() {
        self.jf_currentDistance = JR.c('org::allbinary::game::rand::MyRandomFactory').getInstance_0().getAbsoluteNextInt_1(self.jf_maxDistance.intValue_0());
    }
    method processAI_1($allBinaryLayerManager is copy) {
        self.org::allbinary::game::ag::ai::scroller::BasePatrolAI::update_0();
        self.org::allbinary::game::ag::ai::scroller::BasePatrolAI::processKeyAI_1(self.jf_keyDirection);
        if ($!jf_changedDirection) {
            self.org::allbinary::game::ag::ai::scroller::BasePatrolAI::processKeyAI_1(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1);
            self.updateRandomDistance_0();
            $!jf_changedDirection = False;
        }
    }
    method nextDirection_0() {
        self.org::allbinary::game::ag::ai::scroller::BasePatrolAI::nextDirection_0();
        $!jf_changedDirection = True;
    }
}


JR.register('org::allbinary::game::ag::ai::scroller::RandomPatrolAI', org::allbinary::game::ag::ai::scroller::RandomPatrolAI);

