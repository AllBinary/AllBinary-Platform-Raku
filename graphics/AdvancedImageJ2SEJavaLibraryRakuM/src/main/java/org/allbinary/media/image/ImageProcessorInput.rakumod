# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageProcessorInput;

class org::allbinary::media::image::ImageProcessorInput is java::lang::Object {
    has $.jf_bufferedImageArray is rw = Any;
    has $.jf_files is rw = Any;

    submethod TWEAK() { $jci_ImageProcessorInput or org::allbinary::media::image::ImageProcessorInput.jclinit; }

    method jclinit() {
        return if $jci_ImageProcessorInput;
        $jci_ImageProcessorInput = True;
    }

    method initFields_ImageProcessorInput() {
        self;
    }
    method jinit_ImageProcessorInput_2($files is copy, $bufferedImageArray is copy) {
        self.jinit_Object_0();
        self.initFields_ImageProcessorInput();
        $!jf_bufferedImageArray = $bufferedImageArray;
        $!jf_files = $files;
        self;
    }
    method getBufferedImageArray_0() {
        return $!jf_bufferedImageArray;
    }
    method getFiles_0() {
        return $!jf_files;
    }
}


JR.register('org::allbinary::media::image::ImageProcessorInput', org::allbinary::media::image::ImageProcessorInput);

