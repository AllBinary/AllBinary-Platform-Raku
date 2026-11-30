# Generated Code Do Not Modify
# package org.allbinary.view
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::midlet::MidletCompositeInterface;
need org::allbinary::view::EmulatorViewInterface;
need org::allbinary::game::midlet::DemoGameMidletEventListener;
need org::allbinary::game::configuration::event::GameInitializedListenerInterface;
my $jci_AllBinaryMidletViewInterface;

role org::allbinary::view::AllBinaryMidletViewInterface does org::allbinary::midlet::MidletCompositeInterface does org::allbinary::view::EmulatorViewInterface does org::allbinary::game::midlet::DemoGameMidletEventListener does org::allbinary::game::configuration::event::GameInitializedListenerInterface {
}

class org::allbinary::view::AllBinaryMidletViewInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_AllBinaryMidletViewInterface;
        $jci_AllBinaryMidletViewInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::view::AllBinaryMidletViewInterface', org::allbinary::view::AllBinaryMidletViewInterface);
JR.register('org::allbinary::view::AllBinaryMidletViewInterface_jstatics', org::allbinary::view::AllBinaryMidletViewInterface_jstatics);
#jdeclare: onResume_0 onPause_0 onDestroy_0

