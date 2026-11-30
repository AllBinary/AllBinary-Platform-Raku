# Generated Code Do Not Modify
# package org.allbinary.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::Processor;
my $jci_RunnableCanvasRefreshHelper;

class org::allbinary::canvas::RunnableCanvasRefreshHelper is org::allbinary::canvas::Processor {
    has $.jf_runnableCanvas is rw = Any;

    submethod TWEAK() { $jci_RunnableCanvasRefreshHelper or org::allbinary::canvas::RunnableCanvasRefreshHelper.jclinit; }

    method jclinit() {
        return if $jci_RunnableCanvasRefreshHelper;
        $jci_RunnableCanvasRefreshHelper = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_RunnableCanvasRefreshHelper() {
        self;
    }
    method jinit_RunnableCanvasRefreshHelper_1($runnableCanvas is copy) {
        self.jinit_Processor_0();
        self.initFields_RunnableCanvasRefreshHelper();
        $!jf_runnableCanvas = $runnableCanvas;
        self;
    }
    method process_0() {
        $!jf_runnableCanvas.repaint_0();
    }
}


JR.register('org::allbinary::canvas::RunnableCanvasRefreshHelper', org::allbinary::canvas::RunnableCanvasRefreshHelper);

