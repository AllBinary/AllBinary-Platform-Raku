# Generated Code Do Not Modify
# package org.allbinary.time
use v6.d;
need JR;
need java::lang::Object;
my $jci_RendererInitializedStupidTimerFactory;
my $jsf_RendererInitializedStupidTimerFactory__instance = Any;

class org::allbinary::time::RendererInitializedStupidTimerFactory is java::lang::Object {

    submethod TWEAK() { $jci_RendererInitializedStupidTimerFactory or org::allbinary::time::RendererInitializedStupidTimerFactory.jclinit; }

    method jclinit() {
        return if $jci_RendererInitializedStupidTimerFactory;
        $jci_RendererInitializedStupidTimerFactory = True;
        $jsf_RendererInitializedStupidTimerFactory__instance = JR.c('org::allbinary::time::StupidTimer').new.jinit_StupidTimer_0();
    }
    method jsget_instance() is rw { $jci_RendererInitializedStupidTimerFactory or org::allbinary::time::RendererInitializedStupidTimerFactory.jclinit; $jsf_RendererInitializedStupidTimerFactory__instance }

    method initFields_RendererInitializedStupidTimerFactory() {
        self;
    }

    method jinit_RendererInitializedStupidTimerFactory_0() {
        self.jinit_Object_0();
        self.initFields_RendererInitializedStupidTimerFactory();
        self;
    }
    method getInstance_0() {
        $jci_RendererInitializedStupidTimerFactory or org::allbinary::time::RendererInitializedStupidTimerFactory.jclinit;
        return $jsf_RendererInitializedStupidTimerFactory__instance;
    }
}


JR.register('org::allbinary::time::RendererInitializedStupidTimerFactory', org::allbinary::time::RendererInitializedStupidTimerFactory);

