# Generated Code Do Not Modify
# package org.allbinary.game.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::ai::ArtificialIntelligence;
need org::allbinary::game::input::GameKeyEventSourceInterface;
my $jci_BasicAI;
my $jsf_BasicAI__AI_VISITOR = Any;
my $jsf_BasicAI__ID = Any;

class org::allbinary::game::ai::BasicAI is org::allbinary::ai::ArtificialIntelligence does org::allbinary::game::input::GameKeyEventSourceInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_gameKeyEventFactory is rw = Any;
    has $.jf_ownerLayerInterface is rw = Any;
    has $.jf_gameInput is rw = Any;
    has $.jf_lastKey is rw = 0;

    submethod TWEAK() { $jci_BasicAI or org::allbinary::game::ai::BasicAI.jclinit; }

    method jclinit() {
        return if $jci_BasicAI;
        $jci_BasicAI = True;
        org::allbinary::ai::ArtificialIntelligence.jclinit;
        $jsf_BasicAI__AI_VISITOR = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(2);
        $jsf_BasicAI__ID = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(1);
    }
    method jsget_AI_VISITOR() is rw { $jci_BasicAI or org::allbinary::game::ai::BasicAI.jclinit; $jsf_BasicAI__AI_VISITOR }
    method jsget_ID() is rw { $jci_BasicAI or org::allbinary::game::ai::BasicAI.jclinit; $jsf_BasicAI__ID }

    method initFields_BasicAI() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_gameKeyEventFactory = JR.c('org::allbinary::game::input::event::GameKeyEventFactory').getInstance_0();
        $!jf_lastKey = JR.i32(-1);
        self;
    }
    method jinit_BasicAI_2($ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_ArtificialIntelligence_0();
        self.initFields_BasicAI();
        $!jf_ownerLayerInterface = $ownerLayerInterface;
        $!jf_gameInput = $gameInput;
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method processKeyAI_1($key is copy) {
        if (($key != JR.i32(-1))) {
            $!jf_gameInput.add_1($!jf_gameKeyEventFactory.getInstanceForKey_2(self, $key));
        }
    }
    method setLastKey_1($lastKey is copy) {
        $!jf_lastKey = $lastKey;
    }
    method getLastKey_0() {
        return $!jf_lastKey;
    }
    method getOwnerLayerInterface_0() {
        return $!jf_ownerLayerInterface;
    }
    method getGameInput_0() {
        return $!jf_gameInput;
    }
    method getName_0() {
        return JR.getClass(self).getName_0();
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
        $stringBuffer.append_1(self.getName_0());
        $stringBuffer.append_1(' LastKey: ');
        $stringBuffer.append_1(JR.c('org::allbinary::game::displayable::canvas::CanvasUtil').getKeyName_1(self.getLastKey_0()));
        return $stringBuffer.toString_0();
    }
    method getSourceId_0() {
        return 1;
    }
}


JR.register('org::allbinary::game::ai::BasicAI', org::allbinary::game::ai::BasicAI);

