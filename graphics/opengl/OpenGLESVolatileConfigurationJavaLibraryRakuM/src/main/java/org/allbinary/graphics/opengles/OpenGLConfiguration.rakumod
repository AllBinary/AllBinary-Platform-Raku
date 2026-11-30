# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLConfiguration;
my $jsf_OpenGLConfiguration__instance = Any;

class org::allbinary::graphics::opengles::OpenGLConfiguration is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_opengl is rw = False;
    has $.jf_type is rw = Any;
    has $.jf_imageColor is rw = Any;
    has $.jf_color is rw = Any;
    has $.jf_versionSelector is rw = Any;

    submethod TWEAK() { $jci_OpenGLConfiguration or org::allbinary::graphics::opengles::OpenGLConfiguration.jclinit; }

    method jclinit() {
        return if $jci_OpenGLConfiguration;
        $jci_OpenGLConfiguration = True;
        $jsf_OpenGLConfiguration__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_OpenGLConfiguration or org::allbinary::graphics::opengles::OpenGLConfiguration.jclinit; $jsf_OpenGLConfiguration__instance }

    method initFields_OpenGLConfiguration() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_opengl = False;
        $!jf_type = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL_AS_GAME_THREAD;
        $!jf_imageColor = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_IMAGE_COLOR_DEPTH_4444;
        $!jf_color = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_IMAGE_COLOR_DEPTH_4444;
        $!jf_versionSelector = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL_AUTO_SELECT;
        self;
    }
    method getInstance_0() {
        $jci_OpenGLConfiguration or org::allbinary::graphics::opengles::OpenGLConfiguration.jclinit;
        if ((JR.same($jsf_OpenGLConfiguration__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_OpenGLConfiguration__instance = JR.c('org::allbinary::graphics::opengles::OpenGLConfiguration').new.jinit_OpenGLConfiguration_0();
        }
        return $jsf_OpenGLConfiguration__instance;
    }
    method jinit_OpenGLConfiguration_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLConfiguration();
        self;
    }
    method write_0() {
    }
    method init_0() {
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        if (JR.c('org::allbinary::game::configuration::event::ChangedGameFeatureListener').getInstance_0().isChangedFeature_1(JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0().jf_STATIC)) {
            if (self.isOpenGL_0()) {
                if ((!$features.isDefault_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL))) {
                    $!jf_logUtil.putF_3('Turning on OpenGL', self, $!jf_commonStrings.jf_INIT);
                    $features.addDefault_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL);
                    $!jf_logUtil.putF_3((JR.s('Using OpenGL Type Feature: ') ~ JR.str(self.getType_0())), self, $!jf_commonStrings.jf_INIT);
                    $features.addDefault_1(self.getType_0());
                    $!jf_logUtil.putF_3((JR.s('Using OpenGL ImageColor Feature: ') ~ JR.str(self.getImageColor_0())), self, $!jf_commonStrings.jf_INIT);
                    $features.addDefault_1(self.getImageColor_0());
                    $!jf_logUtil.putF_3((JR.s('Using OpenGL Color Feature: ') ~ JR.str(self.getColor_0())), self, $!jf_commonStrings.jf_INIT);
                    $features.addDefault_1(self.getColor_0());
                    $!jf_logUtil.putF_3((JR.s('Using OpenGL Version Selector Feature: ') ~ JR.str(self.getVersionSelector_0())), self, $!jf_commonStrings.jf_INIT);
                    $features.addDefault_1(self.getVersionSelector_0());
                }
            } else {
                $!jf_logUtil.putF_3('OpenGL is Off', self, $!jf_commonStrings.jf_INIT);
            }
        } else {
            if ((self.isOpenGL_0() && (!$features.isDefault_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL)))) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('OpenGL is set but not Enabled since Statics where not cleared (Reboot or Complete exit is Required)', self, $!jf_commonStrings.jf_INIT);
            }
        }
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(self.toString_0(), self, $!jf_commonStrings.jf_INIT);
    }
    method update_2($gameFeature is copy, $colorLocked is copy) {
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        my $openGLFeatureFactory = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0();
        my $modified = False;
        if ((JR.same($gameFeature, $openGLFeatureFactory.jf_OPENGL))) {
            if ($features.isFeature_1($gameFeature)) {
                if ((!self.isOpenGL_0())) {
                    self.setOpenGL_1(True);
                    $modified = True;
                }
            } else {
                if (self.isOpenGL_0()) {
                    self.setOpenGL_1(False);
                    $modified = True;
                }
            }
        }
        if (((JR.same($gameFeature, $openGLFeatureFactory.jf_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) || (JR.same($gameFeature, $openGLFeatureFactory.jf_OPENGL_AS_GAME_THREAD)))) {
            if ($features.isFeature_1($gameFeature)) {
                if ((!JR.same($gameFeature, self.getType_0()))) {
                    self.setType_1($gameFeature);
                    $modified = True;
                }
            }
        }
        if ((((JR.same($gameFeature, $openGLFeatureFactory.jf_IMAGE_COLOR_DEPTH_4444)) || (JR.same($gameFeature, $openGLFeatureFactory.jf_IMAGE_COLOR_DEPTH_565))) || (JR.same($gameFeature, $openGLFeatureFactory.jf_IMAGE_COLOR_DEPTH_8888)))) {
            if ($features.isFeature_1($gameFeature)) {
                if ((!JR.same(self.getImageColor_0(), $gameFeature))) {
                    self.setImageColor_1($gameFeature);
                    if ($colorLocked) {
                        if ((JR.same($gameFeature, $openGLFeatureFactory.jf_IMAGE_COLOR_DEPTH_4444))) {
                            self.setColor_1($openGLFeatureFactory.jf_OPENGL_COLOR_DEPTH_4444);
                        } elsif ((JR.same($gameFeature, $openGLFeatureFactory.jf_IMAGE_COLOR_DEPTH_565))) {
                            self.setColor_1($openGLFeatureFactory.jf_OPENGL_COLOR_DEPTH_565);
                        } elsif ((JR.same($gameFeature, $openGLFeatureFactory.jf_IMAGE_COLOR_DEPTH_8888))) {
                            self.setColor_1($openGLFeatureFactory.jf_OPENGL_COLOR_DEPTH_8888);
                        }
                    }
                    $modified = True;
                }
            }
        }
        if ((((JR.same($gameFeature, $openGLFeatureFactory.jf_OPENGL_COLOR_DEPTH_4444)) || (JR.same($gameFeature, $openGLFeatureFactory.jf_OPENGL_COLOR_DEPTH_565))) || (JR.same($gameFeature, $openGLFeatureFactory.jf_OPENGL_COLOR_DEPTH_8888)))) {
            if ($features.isFeature_1($gameFeature)) {
                if ((!JR.same(self.getColor_0(), $gameFeature))) {
                    self.setColor_1($gameFeature);
                    $modified = True;
                }
            }
        }
        if (((JR.same($gameFeature, $openGLFeatureFactory.jf_OPENGL_AUTO_SELECT)) || (JR.same($gameFeature, $openGLFeatureFactory.jf_OPENGL_MINIMUM)))) {
            if ($features.isFeature_1($gameFeature)) {
                self.setVersionSelector_1($gameFeature);
            }
            $modified = True;
        }
    }
    method setOpenGL_1($opengl is copy) {
        $!jf_opengl = $opengl;
    }
    method isOpenGL_0() {
        return $!jf_opengl;
    }
    method setImageColor_1($imageColor is copy) {
        $!jf_imageColor = $imageColor;
    }
    method getImageColor_0() {
        return $!jf_imageColor;
    }
    method setColor_1($color is copy) {
        $!jf_color = $color;
    }
    method getColor_0() {
        return $!jf_color;
    }
    method setVersionSelector_1($versionSelector is copy) {
        $!jf_versionSelector = $versionSelector;
    }
    method getVersionSelector_0() {
        return $!jf_versionSelector;
    }
    method setType_1($type is copy) {
        $!jf_type = $type;
    }
    method getType_0() {
        return $!jf_type;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $stringBuffer.append_1(' isOpenGL: ');
        $stringBuffer.appendboolean_1(self.isOpenGL_0());
        $stringBuffer.append_1(' VersionSelector: ');
        $stringBuffer.append_1($stringUtil.toString_1(self.getVersionSelector_0()));
        $stringBuffer.append_1(' Type: ');
        $stringBuffer.append_1($stringUtil.toString_1(self.getType_0()));
        $stringBuffer.append_1(' Image Color: ');
        $stringBuffer.append_1($stringUtil.toString_1(self.getImageColor_0()));
        $stringBuffer.append_1(' Color: ');
        $stringBuffer.append_1($stringUtil.toString_1(self.getColor_0()));
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::graphics::opengles::OpenGLConfiguration', org::allbinary::graphics::opengles::OpenGLConfiguration);

