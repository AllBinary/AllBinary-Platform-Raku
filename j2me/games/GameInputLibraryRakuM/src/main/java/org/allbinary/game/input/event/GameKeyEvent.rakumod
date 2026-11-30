# Generated Code Do Not Modify
# package org.allbinary.game.input.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_GameKeyEvent;
my $jsf_GameKeyEvent__NONE = Any;

class org::allbinary::game::input::event::GameKeyEvent is org::allbinary::logic::util::event::AllBinaryEventObject {
    has $.jf_sourceId is rw = 0;
    has $.jf_repeated is rw = False;
    has $.jf_key is rw = 0;
    has $.jf_gameActionKey is rw = 0;
    has $.jf_originalKey is rw = 0;

    submethod TWEAK() { $jci_GameKeyEvent or org::allbinary::game::input::event::GameKeyEvent.jclinit; }

    method jclinit() {
        return if $jci_GameKeyEvent;
        $jci_GameKeyEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
        $jsf_GameKeyEvent__NONE = JR.c('org::allbinary::game::input::event::GameKeyEvent').new.jinit_GameKeyEvent_6(JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT, JR.i32(-1), JR.i32(-1), JR.i32(-1), JR.i32(-1), False);
    }
    method jsget_NONE() is rw { $jci_GameKeyEvent or org::allbinary::game::input::event::GameKeyEvent.jclinit; $jsf_GameKeyEvent__NONE }

    method initFields_GameKeyEvent() {
        self;
    }
    method createEvent_3($anyType is copy, $sourceId is copy, $key is copy) {
        $jci_GameKeyEvent or org::allbinary::game::input::event::GameKeyEvent.jclinit;
        return JR.c('org::allbinary::game::input::event::GameKeyEvent').new.jinit_GameKeyEvent_6($anyType, $sourceId, 0, 0, $key, False);
    }
    method jinit_GameKeyEvent_6($anyType is copy, $sourceId is copy, $originalKey is copy, $gameActionKey is copy, $key is copy, $repeated is copy) {
        self.jinit_AllBinaryEventObject_1($anyType);
        self.initFields_GameKeyEvent();
        $!jf_sourceId = $sourceId;
        self.setOriginalKey_1($originalKey);
        $!jf_key = $key;
        self.setGameActionKey_1($gameActionKey);
        self.setRepeatEvents_1($repeated);
        self;
    }
    method init_1($anyType is copy) {
        self.setSource_1($anyType);
    }
    method setRepeatEvents_1($repeated is copy) {
        $!jf_repeated = $repeated;
    }
    method hasRepeatEvents_0() {
        return $!jf_repeated;
    }
    method getKey_0() {
        return $!jf_key;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1("\nKey: ");
        $stringBuffer.appendint_1(self.getKey_0());
        return $stringBuffer.toString_0();
    }
    method getOriginalKey_0() {
        return $!jf_originalKey;
    }
    method setOriginalKey_1($originalKey is copy) {
        $!jf_originalKey = $originalKey;
    }
    method getGameActionKey_0() {
        return $!jf_gameActionKey;
    }
    method setGameActionKey_1($gameActionKey is copy) {
        $!jf_gameActionKey = $gameActionKey;
    }
    method getSourceId_0() {
        return $!jf_sourceId;
    }
}


JR.register('org::allbinary::game::input::event::GameKeyEvent', org::allbinary::game::input::event::GameKeyEvent);

