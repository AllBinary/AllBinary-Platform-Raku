# Generated Code Do Not Modify
# package org.allbinary.android
use v6.d;
need JR;
need java::lang::Object;
my $jci_NullAndroidCanvas;
my $jsf_NullAndroidCanvas__NULL_CANVAS = Any;
my $jsf_NullAndroidCanvas__NULL_MEDIA_PLAYER = Any;

class org::allbinary::android::NullAndroidCanvas is java::lang::Object {

    submethod TWEAK() { $jci_NullAndroidCanvas or org::allbinary::android::NullAndroidCanvas.jclinit; }

    method jclinit() {
        return if $jci_NullAndroidCanvas;
        $jci_NullAndroidCanvas = True;
        $jsf_NullAndroidCanvas__NULL_CANVAS = JR.c('android::graphics::Canvas').new.jinit_Canvas_0();
        $jsf_NullAndroidCanvas__NULL_MEDIA_PLAYER = JR.c('android::media::MediaPlayer').new.jinit_MediaPlayer_0();
    }
    method jsget_NULL_CANVAS() is rw { $jci_NullAndroidCanvas or org::allbinary::android::NullAndroidCanvas.jclinit; $jsf_NullAndroidCanvas__NULL_CANVAS }
    method jsget_NULL_MEDIA_PLAYER() is rw { $jci_NullAndroidCanvas or org::allbinary::android::NullAndroidCanvas.jclinit; $jsf_NullAndroidCanvas__NULL_MEDIA_PLAYER }

    method initFields_NullAndroidCanvas() {
        self;
    }

    method jinit_NullAndroidCanvas_0() {
        self.jinit_Object_0();
        self.initFields_NullAndroidCanvas();
        self;
    }
}


JR.register('org::allbinary::android::NullAndroidCanvas', org::allbinary::android::NullAndroidCanvas);

