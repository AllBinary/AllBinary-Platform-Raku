# Generated Code Do Not Modify
# package org.allbinary.media.image.io
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageIOInterface;

role org::allbinary::media::image::io::ImageIOInterface {
}

class org::allbinary::media::image::io::ImageIOInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ImageIOInterface;
        $jci_ImageIOInterface = True;
    }
    
}


JR.register('org::allbinary::media::image::io::ImageIOInterface', org::allbinary::media::image::io::ImageIOInterface);
JR.register('org::allbinary::media::image::io::ImageIOInterface_jstatics', org::allbinary::media::image::io::ImageIOInterface_jstatics);
#jdeclare: save_1

