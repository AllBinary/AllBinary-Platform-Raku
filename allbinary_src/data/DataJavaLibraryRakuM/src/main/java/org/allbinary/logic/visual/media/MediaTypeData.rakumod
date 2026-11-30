# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media
use v6.d;
need JR;
need java::lang::Object;
my $jci_MediaTypeData;
my $jsf_MediaTypeData__instance = Any;

class org::allbinary::logic::visual::media::MediaTypeData is java::lang::Object {
    has $.jf_RESIZABLE_MEDIA is rw = Any;
    has $.jf_NOT_RESIZABLE_MEDIA is rw = Any;

    submethod TWEAK() { $jci_MediaTypeData or org::allbinary::logic::visual::media::MediaTypeData.jclinit; }

    method jclinit() {
        return if $jci_MediaTypeData;
        $jci_MediaTypeData = True;
        $jsf_MediaTypeData__instance = JR.c('org::allbinary::logic::visual::media::MediaTypeData').new.jinit_MediaTypeData_0();
    }
    method jsget_instance() is rw { $jci_MediaTypeData or org::allbinary::logic::visual::media::MediaTypeData.jclinit; $jsf_MediaTypeData__instance }

    method initFields_MediaTypeData() {
        $!jf_RESIZABLE_MEDIA = 'RESIZABLE_MEDIA';
        $!jf_NOT_RESIZABLE_MEDIA = 'NOT_RESIZABLE_MEDIA';
        self;
    }
    method getInstance_0() {
        $jci_MediaTypeData or org::allbinary::logic::visual::media::MediaTypeData.jclinit;
        return $jsf_MediaTypeData__instance;
    }
    method jinit_MediaTypeData_0() {
        self.jinit_Object_0();
        self.initFields_MediaTypeData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::media::MediaTypeData', org::allbinary::logic::visual::media::MediaTypeData);

