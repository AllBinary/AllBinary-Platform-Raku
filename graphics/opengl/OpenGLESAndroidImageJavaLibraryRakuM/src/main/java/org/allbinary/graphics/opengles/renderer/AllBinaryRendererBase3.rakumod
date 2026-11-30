# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.renderer
use v6.d;
need JR;
need java::lang::Object;
my $jci_AllBinaryRendererBase3;

class org::allbinary::graphics::opengles::renderer::AllBinaryRendererBase3 is java::lang::Object {
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_AllBinaryRendererBase3 or org::allbinary::graphics::opengles::renderer::AllBinaryRendererBase3.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryRendererBase3;
        $jci_AllBinaryRendererBase3 = True;
    }

    method initFields_AllBinaryRendererBase3() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }

    method jinit_AllBinaryRendererBase3_0() {
        self.jinit_Object_0();
        self.initFields_AllBinaryRendererBase3();
        self;
    }
    method update_1($gl is copy) {
        while (($!jf_list.size_0() > 0)) {
            my $openGLESImage = $!jf_list.removeAt_1(0);
            if ((($openGLESImage).defined)) {
                $openGLESImage.set_1($gl);
            }
        }
    }
    method add_1($image is copy) {
        $!jf_list.add_1($image);
    }
}


JR.register('org::allbinary::graphics::opengles::renderer::AllBinaryRendererBase3', org::allbinary::graphics::opengles::renderer::AllBinaryRendererBase3);

