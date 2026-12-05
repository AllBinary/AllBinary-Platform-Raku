# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLConfiguration;
my $jsf_OpenGLConfiguration__instance = Any;

class org::allbinary::graphics::opengles::OpenGLConfiguration is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_FILE is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_tsUtil is rw = Any;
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
        $!jf_FILE = 'OpenGLConfiguration.dat';
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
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
        {
            if (JR.c('org::allbinary::logic::io::file::FileFactory').getInstance_0().isFile_1($!jf_FILE)) {
                self.read_0();
            } else {
                self.write_0();
            }
            CATCH { default {
                my $jcaughtN72859 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72859, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72859;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_CONSTRUCTOR, $e);
                } else {
                    JR.throw($jcaughtN72859);
                }
            } }
        }
        self;
    }
    method read_0() {
        my $openGLFeatureFactory = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0();
        my $fileInputStreamFactory = JR.c('org::allbinary::logic::io::FileStreamFactory').getInstance_0();
        my $fileInputStream = $fileInputStreamFactory.getFileInputStreamInstance_2(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, $!jf_FILE);
        my $dataInputStream = JR.c('java::io::DataInputStream').new.jinit_DataInputStream_1($fileInputStream);
        my $openGLValue = $dataInputStream.readInt_0();
        if (($openGLValue == 0)) {
            self.setOpenGL_1(False);
        } elsif (($openGLValue == 1)) {
            self.setOpenGL_1(True);
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Invalid OpenGL Setting'));
        }
        my $version = $dataInputStream.readUTF_0();
        if (($!jf_tsUtil.compareTo_2($version, $openGLFeatureFactory.jf_OPENGL_AUTO_SELECT.getName_0()) == 0)) {
            self.setVersionSelector_1($openGLFeatureFactory.jf_OPENGL_AUTO_SELECT);
        } elsif (($!jf_tsUtil.compareTo_2($version, $openGLFeatureFactory.jf_OPENGL_MINIMUM.getName_0()) == 0)) {
            self.setVersionSelector_1($openGLFeatureFactory.jf_OPENGL_MINIMUM);
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('OpenGLConfiguration: Error reading version selector: ') ~ JR.s($version))));
        }
        my $type = $dataInputStream.readUTF_0();
        if (($!jf_tsUtil.compareTo_2($type, $openGLFeatureFactory.jf_OPENGL_AS_GAME_THREAD.getName_0()) == 0)) {
            self.setType_1($openGLFeatureFactory.jf_OPENGL_AS_GAME_THREAD);
        } elsif (($!jf_tsUtil.compareTo_2($type, $openGLFeatureFactory.jf_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName_0()) == 0)) {
            self.setType_1($openGLFeatureFactory.jf_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS);
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('OpenGLConfiguration: Error reading image color'));
        }
        my $imageColor = $dataInputStream.readUTF_0();
        if (($!jf_tsUtil.compareTo_2($imageColor, $openGLFeatureFactory.jf_IMAGE_COLOR_DEPTH_4444.getName_0()) == 0)) {
            self.setImageColor_1($openGLFeatureFactory.jf_IMAGE_COLOR_DEPTH_4444);
        } elsif (($!jf_tsUtil.compareTo_2($imageColor, $openGLFeatureFactory.jf_IMAGE_COLOR_DEPTH_4444.getName_0()) == 0)) {
            self.setImageColor_1($openGLFeatureFactory.jf_IMAGE_COLOR_DEPTH_4444);
        } elsif (($!jf_tsUtil.compareTo_2($imageColor, $openGLFeatureFactory.jf_IMAGE_COLOR_DEPTH_4444.getName_0()) == 0)) {
            self.setImageColor_1($openGLFeatureFactory.jf_IMAGE_COLOR_DEPTH_4444);
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('OpenGLConfiguration: Error reading image color: ') ~ JR.s($imageColor))));
        }
        my $color = $dataInputStream.readUTF_0();
        if (($!jf_tsUtil.compareTo_2($color, $openGLFeatureFactory.jf_OPENGL_COLOR_DEPTH_4444.getName_0()) == 0)) {
            self.setColor_1($openGLFeatureFactory.jf_OPENGL_COLOR_DEPTH_4444);
        } elsif (($!jf_tsUtil.compareTo_2($color, $openGLFeatureFactory.jf_OPENGL_COLOR_DEPTH_565.getName_0()) == 0)) {
            self.setColor_1($openGLFeatureFactory.jf_OPENGL_COLOR_DEPTH_565);
        } elsif (($!jf_tsUtil.compareTo_2($color, $openGLFeatureFactory.jf_OPENGL_COLOR_DEPTH_8888.getName_0()) == 0)) {
            self.setColor_1($openGLFeatureFactory.jf_OPENGL_COLOR_DEPTH_8888);
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('OpenGLConfiguration: Error reading color: ') ~ JR.s($color))));
        }
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s('Read Configuration: ') ~ JR.s(self.toString_0())), self, 'read');
    }
    method write_0() {
        my $closeable = JR.c('org::allbinary::logic::io::NullCloseable').jsget_NULL_CLOSEABLE;
        {
            LEAVE {
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($closeable);; Nil; }
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s('Write Configuration: ') ~ JR.s(self.toString_0())), self, 'write');
            my $fileInputStreamFactory = JR.c('org::allbinary::logic::io::FileStreamFactory').getInstance_0();
            my $fileOutputStream = $fileInputStreamFactory.getFileOutputStreamInstance_2(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, $!jf_FILE);
            my $dataOutputStream = JR.c('org::allbinary::logic::io::AbDataOutputStream').new.jinit_AbDataOutputStream_1($fileOutputStream);
            $closeable = $dataOutputStream;
            if (self.isOpenGL_0()) {
                $dataOutputStream.writeInt_1(1);
            } else {
                $dataOutputStream.writeInt_1(0);
            }
            $dataOutputStream.writeUTF_1(self.getVersionSelector_0().getName_0());
            $dataOutputStream.writeUTF_1(self.getType_0().getName_0());
            $dataOutputStream.writeUTF_1(self.getImageColor_0().getName_0());
            $dataOutputStream.writeUTF_1(self.getColor_0().getName_0());
            $dataOutputStream.flush_0();
            CATCH { default {
                my $jcaughtN75077 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75077, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75077;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN75077);
                }
            } }
        }
    }
    method init_0() {
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        if (JR.c('org::allbinary::game::configuration::event::ChangedGameFeatureListener').getInstance_0().isChangedFeature_1(JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0().jf_STATIC)) {
            my $openGLFeatureFactory = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0();
            if (self.isOpenGL_0()) {
                if ((($features.isFeature_1($openGLFeatureFactory.jf_OPENGL_2D) || $features.isFeature_1($openGLFeatureFactory.jf_OPENGL_3D)) || $features.isFeature_1($openGLFeatureFactory.jf_OPENGL_2D_AND_3D))) {
                    if ((!$features.isDefault_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL))) {
                        $!jf_logUtil.putF_3('Turning on OpenGL as Default', self, $!jf_commonStrings.jf_INIT);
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
                    $!jf_logUtil.putF_3('OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)', self, $!jf_commonStrings.jf_INIT);
                }
            } else {
                $!jf_logUtil.putF_3('OpenGL is Off', self, $!jf_commonStrings.jf_INIT);
            }
        } else {
            if ((self.isOpenGL_0() && (!$features.isDefault_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL)))) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)', self, $!jf_commonStrings.jf_INIT);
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
        if ($modified) {
            self.write_0();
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

