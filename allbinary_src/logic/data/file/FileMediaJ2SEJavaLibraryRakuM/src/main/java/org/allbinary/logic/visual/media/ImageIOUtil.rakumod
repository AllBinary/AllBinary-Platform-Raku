# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageIOUtil;

class org::allbinary::logic::visual::media::ImageIOUtil is java::lang::Object {

    submethod TWEAK() { $jci_ImageIOUtil or org::allbinary::logic::visual::media::ImageIOUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageIOUtil;
        $jci_ImageIOUtil = True;
    }

    method initFields_ImageIOUtil() {
        self;
    }

    method jinit_ImageIOUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageIOUtil();
        self;
    }
    method read_1($file is copy) {
        $jci_ImageIOUtil or org::allbinary::logic::visual::media::ImageIOUtil.jclinit;
        return JR.c('javax::imageio::ImageIO').read_1(JR.c('org::allbinary::logic::io::file::AbFileNativeUtil').get_1($file));
    }
    method write_3($renderedImage is copy, $name is copy, $file is copy) {
        $jci_ImageIOUtil or org::allbinary::logic::visual::media::ImageIOUtil.jclinit;
        return JR.c('javax::imageio::ImageIO').write_3($renderedImage, $name, JR.c('org::allbinary::logic::io::file::AbFileNativeUtil').get_1($file));
    }
}


JR.register('org::allbinary::logic::visual::media::ImageIOUtil', org::allbinary::logic::visual::media::ImageIOUtil);

