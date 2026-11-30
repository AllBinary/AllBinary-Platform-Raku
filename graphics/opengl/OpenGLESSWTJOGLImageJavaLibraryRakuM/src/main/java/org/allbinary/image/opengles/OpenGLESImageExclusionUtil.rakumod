# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLESImageExclusionUtil;
my $jsf_OpenGLESImageExclusionUtil__instance = Any;

class org::allbinary::image::opengles::OpenGLESImageExclusionUtil is java::lang::Object {
    has $.jf_EXCLUSION is rw = Any;
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_OpenGLESImageExclusionUtil or org::allbinary::image::opengles::OpenGLESImageExclusionUtil.jclinit; }

    method jclinit() {
        return if $jci_OpenGLESImageExclusionUtil;
        $jci_OpenGLESImageExclusionUtil = True;
        $jsf_OpenGLESImageExclusionUtil__instance = JR.c('org::allbinary::image::opengles::OpenGLESImageExclusionUtil').new.jinit_OpenGLESImageExclusionUtil_0();
    }
    method jsget_instance() is rw { $jci_OpenGLESImageExclusionUtil or org::allbinary::image::opengles::OpenGLESImageExclusionUtil.jclinit; $jsf_OpenGLESImageExclusionUtil__instance }

    method initFields_OpenGLESImageExclusionUtil() {
        $!jf_EXCLUSION = 'font';
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLESImageExclusionUtil or org::allbinary::image::opengles::OpenGLESImageExclusionUtil.jclinit;
        return $jsf_OpenGLESImageExclusionUtil__instance;
    }
    method jinit_OpenGLESImageExclusionUtil_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLESImageExclusionUtil();
        self;
    }
    method isCustomScaling_1($image is copy) {
        my $imageName = $image.getName_0();
        my $isNormalScaling = (($!jf_list.size_0() == 0) || $imageName.startsWith_1($!jf_EXCLUSION));
        if ($isNormalScaling) {
            return False;
        } else {
            my $size = $!jf_list.size_0();
            my $name = Any;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $name = $!jf_list.get_1($index);
                if ($imageName.startsWith_1($name)) {
                    $isNormalScaling = True;
                }
            }
            }
        }
        if ($isNormalScaling) {
            return False;
        } else {
            return True;
        }
    }
}


JR.register('org::allbinary::image::opengles::OpenGLESImageExclusionUtil', org::allbinary::image::opengles::OpenGLESImageExclusionUtil);

