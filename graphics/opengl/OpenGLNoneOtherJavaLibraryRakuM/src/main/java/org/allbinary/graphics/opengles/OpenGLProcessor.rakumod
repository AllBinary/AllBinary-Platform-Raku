# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLProcessor;

class org::allbinary::graphics::opengles::OpenGLProcessor is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_OpenGLProcessor or org::allbinary::graphics::opengles::OpenGLProcessor.jclinit; }

    method jclinit() {
        return if $jci_OpenGLProcessor;
        $jci_OpenGLProcessor = True;
    }

    method initFields_OpenGLProcessor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_OpenGLProcessor_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLProcessor();
        self;
    }
    method process_1($gl is copy) {
    }
}


JR.register('org::allbinary::graphics::opengles::OpenGLProcessor', org::allbinary::graphics::opengles::OpenGLProcessor);

