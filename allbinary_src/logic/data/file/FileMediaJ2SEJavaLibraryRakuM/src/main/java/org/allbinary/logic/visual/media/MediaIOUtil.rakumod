# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media
use v6.d;
need JR;
need java::lang::Object;
my $jci_MediaIOUtil;
my $jsf_MediaIOUtil__instance = Any;

class org::allbinary::logic::visual::media::MediaIOUtil is java::lang::Object {

    submethod TWEAK() { $jci_MediaIOUtil or org::allbinary::logic::visual::media::MediaIOUtil.jclinit; }

    method jclinit() {
        return if $jci_MediaIOUtil;
        $jci_MediaIOUtil = True;
        $jsf_MediaIOUtil__instance = JR.c('org::allbinary::logic::visual::media::MediaIOUtil').new.jinit_MediaIOUtil_0();
    }
    method jsget_instance() is rw { $jci_MediaIOUtil or org::allbinary::logic::visual::media::MediaIOUtil.jclinit; $jsf_MediaIOUtil__instance }

    method initFields_MediaIOUtil() {
        self;
    }

    method jinit_MediaIOUtil_0() {
        self.jinit_Object_0();
        self.initFields_MediaIOUtil();
        self;
    }
    method getInstance_0() {
        $jci_MediaIOUtil or org::allbinary::logic::visual::media::MediaIOUtil.jclinit;
        return $jsf_MediaIOUtil__instance;
    }
    method getReaderFormatNames_0() {
        return JR.c('javax::imageio::ImageIO').getReaderFormatNames_0();
    }
    method getWriterFormatNames_0() {
        return JR.c('javax::imageio::ImageIO').getWriterFormatNames_0();
    }
}


JR.register('org::allbinary::logic::visual::media::MediaIOUtil', org::allbinary::logic::visual::media::MediaIOUtil);

