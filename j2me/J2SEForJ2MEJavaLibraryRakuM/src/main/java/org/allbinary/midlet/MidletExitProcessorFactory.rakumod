# Generated Code Do Not Modify
# package org.allbinary.midlet
use v6.d;
need JR;
need java::lang::Object;
my $jci_MidletExitProcessorFactory;
my $jsf_MidletExitProcessorFactory__instance = Any;

class org::allbinary::midlet::MidletExitProcessorFactory is java::lang::Object {

    submethod TWEAK() { $jci_MidletExitProcessorFactory or org::allbinary::midlet::MidletExitProcessorFactory.jclinit; }

    method jclinit() {
        return if $jci_MidletExitProcessorFactory;
        $jci_MidletExitProcessorFactory = True;
        $jsf_MidletExitProcessorFactory__instance = JR.c('org::allbinary::midlet::MidletExitProcessorFactory').new.jinit_MidletExitProcessorFactory_0();
    }
    method jsget_instance() is rw { $jci_MidletExitProcessorFactory or org::allbinary::midlet::MidletExitProcessorFactory.jclinit; $jsf_MidletExitProcessorFactory__instance }

    method initFields_MidletExitProcessorFactory() {
        self;
    }

    method jinit_MidletExitProcessorFactory_0() {
        self.jinit_Object_0();
        self.initFields_MidletExitProcessorFactory();
        self;
    }
    method getInstance_0() {
        $jci_MidletExitProcessorFactory or org::allbinary::midlet::MidletExitProcessorFactory.jclinit;
        return $jsf_MidletExitProcessorFactory__instance;
    }
    method getExitInstance_1($midlet is copy) {
        if ((JR.c('org::allbinary::AppletUtil').isAppletLoader_1($midlet) || JR.c('org::allbinary::J2MEUtil').isJ2ME_0())) {
            return JR.c('org::allbinary::canvas::Processor').getInstance_0();
        } else {
            return JR.c('org::allbinary::midlet::MidletExitProcessor').new.jinit_MidletExitProcessor_1($midlet);
        }
    }
}


JR.register('org::allbinary::midlet::MidletExitProcessorFactory', org::allbinary::midlet::MidletExitProcessorFactory);

