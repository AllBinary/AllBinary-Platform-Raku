# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::image::ImageCache;
my $jci_OpenGLImageCache;

class org::allbinary::image::opengles::OpenGLImageCache is org::allbinary::image::ImageCache {
    has $.jf_imageCache is rw = Any;
    has $.jf_preResourceImageUtil is rw = Any;
    has $.jf_gl is rw = Any;
    has $.jf_lock is rw = Any;
    has $.jf_list is rw = Any;
    has $.jf_renderer is rw = Any;

    submethod TWEAK() { $jci_OpenGLImageCache or org::allbinary::image::opengles::OpenGLImageCache.jclinit; }

    method jclinit() {
        return if $jci_OpenGLImageCache;
        $jci_OpenGLImageCache = True;
        org::allbinary::image::ImageCache.jclinit;
    }

    method initFields_OpenGLImageCache() {
        $!jf_imageCache = JR.c('org::allbinary::image::ImageCacheFactory').getInstance_0();
        $!jf_preResourceImageUtil = JR.c('org::allbinary::image::PreResourceImageUtil').getInstance_0();
        $!jf_gl = JR.c('org::allbinary::device::NullGL10').jsget_NULL_GL10;
        $!jf_lock = JR.c('org::allbinary::thread::SynchObject').new.jinit_SynchObject_0();
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_renderer = JR.c('org::allbinary::graphics::opengles::renderer::AllBinaryRendererBase3').new.jinit_AllBinaryRendererBase3_0();
        self;
    }
    method jinit_OpenGLImageCache_0() {
        self.jinit_ImageCache_0();
        self.initFields_OpenGLImageCache();
        self;
    }
    method addListener_1($renderer is copy) {
        $!jf_renderer = $renderer;
    }
    method update_1($gl is copy) {
        $!jf_gl = $gl;
        {;
            {
                my $index = JR.i32($!jf_list.size_0() - 1);
                loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
                my $openGLESImage = ($!jf_list.jf_objectArray[$index]);
                if ((!JR.same($openGLESImage, JR.c('org::allbinary::image::opengles::OpenGLESImage').jsget_NULL_OPENGL_IMAGE))) {
                    $openGLESImage.set_1($gl);
                }
            }
            }
        }
    }
    method createImage_3($caller is copy, $width is copy, $height is copy) {
        my $textureSize = $width;
        if (($height > $width)) {
            $textureSize = $height;
        }
        while (((JR.irem($textureSize, 4)) != 0)) {
            JR.inc('INT', $textureSize, 1);
        }
        $width = $textureSize;
        $height = $textureSize;
        my $image2 = $!jf_imageCache.get_3($caller, $width, $height);
        my $image = $!jf_preResourceImageUtil.encapsulate_1($image2);
        {;
            if ((!JR.same($image, JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE))) {
                $!jf_list.add_1($image);
            }
        }
        return $image;
    }
    method createImageFromInputStream_2($key is copy, $inputStream is copy) {
        my $cachedImage = $!jf_imageCache.getWithKey_1($key);
        my $image = $!jf_preResourceImageUtil.encapsulate_1($cachedImage);
        {;
            if ((!JR.same($image, JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE))) {
                $!jf_list.add_1($image);
            }
        }
        return $image;
    }
    method getGlP_0() {
        return $!jf_gl;
    }
    method init_1($image is copy) {
        {
            {;
                if ($!jf_list.contains_1($image)) {
                    JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
                }
                $!jf_list.add_1($image);
            }
            $!jf_renderer.add_1($image);
            CATCH { default {
                my $jcaughtN78740 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78740, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78740;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_INIT, $e);
                } else {
                    JR.throw($jcaughtN78740);
                }
            } }
        }
    }
}


JR.register('org::allbinary::image::opengles::OpenGLImageCache', org::allbinary::image::opengles::OpenGLImageCache);

