# Generated Code Do Not Modify
# package org.allbinary.game.configuration.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_GameInitializedEvent;

class org::allbinary::game::configuration::event::GameInitializedEvent is org::allbinary::logic::util::event::AllBinaryEventObject {
    has $.jf_resourceLoadingLevel is rw = Any;
    has $.jf_level is rw = 0;

    submethod TWEAK() { $jci_GameInitializedEvent or org::allbinary::game::configuration::event::GameInitializedEvent.jclinit; }

    method jclinit() {
        return if $jci_GameInitializedEvent;
        $jci_GameInitializedEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_GameInitializedEvent() {
        $!jf_resourceLoadingLevel = JR.c('org::allbinary::game::resource::ResourceLoadingLevelFactory').getInstance_0().jf_LEVEL;
        self;
    }
    method jinit_GameInitializedEvent_1($anyType is copy) {
        self.jinit_AllBinaryEventObject_1($anyType);
        self.initFields_GameInitializedEvent();
        self;
    }
    method setLevel_1($level is copy) {
        $!jf_level = $level;
        $!jf_resourceLoadingLevel = JR.c('org::allbinary::game::resource::ResourceLoadingLevelFactory').getInstance_0().jf_LEVEL;
    }
    method getLevel_0() {
        return $!jf_level;
    }
    method setResourceLoadingLevel_1($resourceLoadingLevel is copy) {
        $!jf_resourceLoadingLevel = $resourceLoadingLevel;
        $!jf_level = $!jf_resourceLoadingLevel.getLevel_0();
    }
    method getResourceLoadingLevel_0() {
        return $!jf_resourceLoadingLevel;
    }
}


JR.register('org::allbinary::game::configuration::event::GameInitializedEvent', org::allbinary::game::configuration::event::GameInitializedEvent);

