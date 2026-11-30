# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerManagerLoggingBase;
my $jci_LayerManagerNoDebug;
my $jsf_LayerManagerNoDebug__instance = Any;

class org::allbinary::layer::LayerManagerNoDebug is org::allbinary::layer::LayerManagerLoggingBase {

    submethod TWEAK() { $jci_LayerManagerNoDebug or org::allbinary::layer::LayerManagerNoDebug.jclinit; }

    method jclinit() {
        return if $jci_LayerManagerNoDebug;
        $jci_LayerManagerNoDebug = True;
        org::allbinary::layer::LayerManagerLoggingBase.jclinit;
        $jsf_LayerManagerNoDebug__instance = JR.c('org::allbinary::layer::LayerManagerNoDebug').new.jinit_LayerManagerNoDebug_0();
    }
    method jsget_instance() is rw { $jci_LayerManagerNoDebug or org::allbinary::layer::LayerManagerNoDebug.jclinit; $jsf_LayerManagerNoDebug__instance }

    method initFields_LayerManagerNoDebug() {
        self;
    }

    method jinit_LayerManagerNoDebug_0() {
        self.jinit_LayerManagerLoggingBase_0();
        self.initFields_LayerManagerNoDebug();
        self;
    }
    method getInstance_0() {
        $jci_LayerManagerNoDebug or org::allbinary::layer::LayerManagerNoDebug.jclinit;
        return $jsf_LayerManagerNoDebug__instance;
    }
}


JR.register('org::allbinary::layer::LayerManagerNoDebug', org::allbinary::layer::LayerManagerNoDebug);

