# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_LayerManagerLoggingBase;

class org::allbinary::layer::LayerManagerLoggingBase is java::lang::Object {

    submethod TWEAK() { $jci_LayerManagerLoggingBase or org::allbinary::layer::LayerManagerLoggingBase.jclinit; }

    method jclinit() {
        return if $jci_LayerManagerLoggingBase;
        $jci_LayerManagerLoggingBase = True;
    }

    method initFields_LayerManagerLoggingBase() {
        self;
    }

    method jinit_LayerManagerLoggingBase_0() {
        self.jinit_Object_0();
        self.initFields_LayerManagerLoggingBase();
        self;
    }
    method append_1($layerInterface is copy) {
    }
    method appendAt_2($layerInterface is copy, $index is copy) {
    }
    method remove_1($layerInterface is copy) {
    }
    method removeResult_3($layerManager is copy, $layerInterface is copy, $result is copy) {
    }
    method clear_0() {
    }
}


JR.register('org::allbinary::layer::LayerManagerLoggingBase', org::allbinary::layer::LayerManagerLoggingBase);

