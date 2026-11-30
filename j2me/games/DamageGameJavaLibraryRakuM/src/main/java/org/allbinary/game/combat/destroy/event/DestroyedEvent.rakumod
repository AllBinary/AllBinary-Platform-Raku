# Generated Code Do Not Modify
# package org.allbinary.game.combat.destroy.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_DestroyedEvent;

class org::allbinary::game::combat::destroy::event::DestroyedEvent is org::allbinary::logic::util::event::AllBinaryEventObject {
    has $.jf_allBinaryGameCanvas is rw = Any;
    has $.jf_allBinaryLayerInterface is rw = Any;

    submethod TWEAK() { $jci_DestroyedEvent or org::allbinary::game::combat::destroy::event::DestroyedEvent.jclinit; }

    method jclinit() {
        return if $jci_DestroyedEvent;
        $jci_DestroyedEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_DestroyedEvent() {
        $!jf_allBinaryGameCanvas = JR.c('org::allbinary::game::displayable::canvas::NullGameCanvas').getInstance_0();
        $!jf_allBinaryLayerInterface = JR.c('org::allbinary::layer::AllBinaryLayer').jsget_NULL_ALLBINARY_LAYER;
        self;
    }
    method jinit_DestroyedEvent_1($combatGameCanvas is copy) {
        self.jinit_AllBinaryEventObject_1(JR.c('org::allbinary::game::combat::destroy::event::DestroyedEventHandler').getInstance_0());
        self.initFields_DestroyedEvent();
        self.setAllBinaryGameCanvas_1($combatGameCanvas);
        self;
    }
    method getAllBinaryGameCanvas_0() {
        return $!jf_allBinaryGameCanvas;
    }
    method getLayerInterface_0() {
        return $!jf_allBinaryLayerInterface;
    }
    method setAllBinaryGameCanvas_1($allBinaryGameCanvas is copy) {
        $!jf_allBinaryGameCanvas = $allBinaryGameCanvas;
    }
    method setLayerInterfaceForCircularStaticPool_1($allBinaryLayerInterface is copy) {
        $!jf_allBinaryLayerInterface = $allBinaryLayerInterface;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1("DestroyedEvent: \n");
        $stringBuffer.append_1('AllBinaryLayerInterface: ');
        $stringBuffer.append_1($!jf_allBinaryLayerInterface.toString_0());
        $stringBuffer.append_1("\nAllBinaryGameCanvas: ");
        $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1(self.getAllBinaryGameCanvas_0()));
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::combat::destroy::event::DestroyedEvent', org::allbinary::game::combat::destroy::event::DestroyedEvent);

