# Generated Code Do Not Modify
# package org.allbinary.graphics.threed
use v6.d;
need JR;
need java::lang::Object;
my $jci_GLHolder;

class org::allbinary::graphics::threed::GLHolder is java::lang::Object {
    has $.jf_isCreated is rw = False;

    submethod TWEAK() { $jci_GLHolder or org::allbinary::graphics::threed::GLHolder.jclinit; }

    method jclinit() {
        return if $jci_GLHolder;
        $jci_GLHolder = True;
    }

    method initFields_GLHolder() {
        $!jf_isCreated = True;
        self;
    }
    method jinit_GLHolder_0() {
        self.jinit_Object_0();
        self.initFields_GLHolder();
        self;
    }
    method runOnSurfaceCreated_1($renderer is copy) {
    }
    method runOnSurfaceChanged_3($renderer is copy, $width is copy, $height is copy) {
    }
    method run_1($renderer is copy) {
    }
}


JR.register('org::allbinary::graphics::threed::GLHolder', org::allbinary::graphics::threed::GLHolder);

