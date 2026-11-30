# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_AnimationEventHandler;
my $jsf_AnimationEventHandler__eventHandler = Any;

class org::allbinary::animation::AnimationEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {

    submethod TWEAK() { $jci_AnimationEventHandler or org::allbinary::animation::AnimationEventHandler.jclinit; }

    method jclinit() {
        return if $jci_AnimationEventHandler;
        $jci_AnimationEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_AnimationEventHandler__eventHandler = JR.c('org::allbinary::animation::AnimationEventHandler').new.jinit_AnimationEventHandler_0();
    }
    method jsget_eventHandler() is rw { $jci_AnimationEventHandler or org::allbinary::animation::AnimationEventHandler.jclinit; $jsf_AnimationEventHandler__eventHandler }

    method initFields_AnimationEventHandler() {
        self;
    }
    method jinit_AnimationEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_AnimationEventHandler();
        self;
    }
    method getInstance_0() {
        $jci_AnimationEventHandler or org::allbinary::animation::AnimationEventHandler.jclinit;
        return $jsf_AnimationEventHandler__eventHandler;
    }
}


JR.register('org::allbinary::animation::AnimationEventHandler', org::allbinary::animation::AnimationEventHandler);

