# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media
use v6.d;
need JR;
need java::lang::Object;
my $jci_MediaDataFactory;
my $jsf_MediaDataFactory__instance = Any;

class org::allbinary::logic::visual::media::MediaDataFactory is java::lang::Object {
    has $.jf_AVI is rw = Any;
    has $.jf_BMP is rw = Any;
    has $.jf_CEL is rw = Any;
    has $.jf_FITS is rw = Any;
    has $.jf_FLI is rw = Any;
    has $.jf_GBR is rw = Any;
    has $.jf_GIF is rw = Any;
    has $.jf_GIH is rw = Any;
    has $.jf_JPG is rw = Any;
    has $.jf_PIX is rw = Any;
    has $.jf_PNG is rw = Any;
    has $.jf_PNM is rw = Any;
    has $.jf_PSD is rw = Any;
    has $.jf_PSP is rw = Any;
    has $.jf_PS is rw = Any;
    has $.jf_SGI is rw = Any;
    has $.jf_SWF is rw = Any;
    has $.jf_TGA is rw = Any;
    has $.jf_TIFF is rw = Any;
    has $.jf_WMF is rw = Any;

    submethod TWEAK() { $jci_MediaDataFactory or org::allbinary::logic::visual::media::MediaDataFactory.jclinit; }

    method jclinit() {
        return if $jci_MediaDataFactory;
        $jci_MediaDataFactory = True;
        $jsf_MediaDataFactory__instance = JR.c('org::allbinary::logic::visual::media::MediaDataFactory').new.jinit_MediaDataFactory_0();
    }
    method jsget_instance() is rw { $jci_MediaDataFactory or org::allbinary::logic::visual::media::MediaDataFactory.jclinit; $jsf_MediaDataFactory__instance }

    method initFields_MediaDataFactory() {
        $!jf_AVI = JR.c('org::allbinary::logic::visual::media::MediaData').new.jinit_MediaData_1('avi');
        $!jf_BMP = JR.c('org::allbinary::logic::visual::media::MediaData').new.jinit_MediaData_1('bmp');
        $!jf_CEL = JR.c('org::allbinary::logic::visual::media::MediaData').new.jinit_MediaData_1('cel');
        $!jf_FITS = JR.c('org::allbinary::logic::visual::media::MediaData').new.jinit_MediaData_1('fits');
        $!jf_FLI = JR.c('org::allbinary::logic::visual::media::MediaData').new.jinit_MediaData_1('fli');
        $!jf_GBR = JR.c('org::allbinary::logic::visual::media::MediaData').new.jinit_MediaData_1('gbr');
        $!jf_GIF = JR.c('org::allbinary::logic::visual::media::MediaData').new.jinit_MediaData_1('gif');
        $!jf_GIH = JR.c('org::allbinary::logic::visual::media::MediaData').new.jinit_MediaData_1('gih');
        $!jf_JPG = JR.c('org::allbinary::logic::visual::media::MediaData').new.jinit_MediaData_1('jpg');
        $!jf_PIX = JR.c('org::allbinary::logic::visual::media::MediaData').new.jinit_MediaData_1('pix');
        $!jf_PNG = JR.c('org::allbinary::logic::visual::media::MediaData').new.jinit_MediaData_1('png');
        $!jf_PNM = JR.c('org::allbinary::logic::visual::media::MediaData').new.jinit_MediaData_1('pnm');
        $!jf_PSD = JR.c('org::allbinary::logic::visual::media::MediaData').new.jinit_MediaData_1('psd');
        $!jf_PSP = JR.c('org::allbinary::logic::visual::media::MediaData').new.jinit_MediaData_1('psp');
        $!jf_PS = JR.c('org::allbinary::logic::visual::media::MediaData').new.jinit_MediaData_1('ps');
        $!jf_SGI = JR.c('org::allbinary::logic::visual::media::MediaData').new.jinit_MediaData_1('SGI');
        $!jf_SWF = JR.c('org::allbinary::logic::visual::media::MediaData').new.jinit_MediaData_1('swf');
        $!jf_TGA = JR.c('org::allbinary::logic::visual::media::MediaData').new.jinit_MediaData_1('tga');
        $!jf_TIFF = JR.c('org::allbinary::logic::visual::media::MediaData').new.jinit_MediaData_1('tiff');
        $!jf_WMF = JR.c('org::allbinary::logic::visual::media::MediaData').new.jinit_MediaData_1('wmf');
        self;
    }

    method jinit_MediaDataFactory_0() {
        self.jinit_Object_0();
        self.initFields_MediaDataFactory();
        self;
    }
    method getInstance_0() {
        $jci_MediaDataFactory or org::allbinary::logic::visual::media::MediaDataFactory.jclinit;
        return $jsf_MediaDataFactory__instance;
    }
}


JR.register('org::allbinary::logic::visual::media::MediaDataFactory', org::allbinary::logic::visual::media::MediaDataFactory);

