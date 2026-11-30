# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLCapabilities;
my $jsf_OpenGLCapabilities__instance = Any;

class org::allbinary::graphics::opengles::OpenGLCapabilities is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_CUSTOM_GL_SURFACE_VIEW is rw = False;
    has $.jf_stringUtil is rw = Any;
    has $.jf_initialized is rw = False;
    has $.jf_glVersionString is rw = Any;
    has $.jf_glShaderVersionString is rw = Any;
    has $.jf_shaderVersion is rw = 0;
    has $.jf_glRenderer is rw = Any;
    has $.jf_glVendor is rw = Any;
    has $.jf_glExtensions is rw = Any;
    has $.jf_possiblyAccelerated is rw = False;
    has $.jf_acceleratedString is rw = Any;
    has $.jf_maxTextureSize is rw = 0;
    has $.jf_VERSION_1_0 is rw = Any;
    has $.jf_VERSION_1_1 is rw = Any;
    has $.jf_VERSION_2_0 is rw = Any;
    has $.jf_VERSION_3_0 is rw = Any;
    has $.jf_VERSION_3_1 is rw = Any;
    has $.jf_VERSION_3_2 is rw = Any;
    has $.jf_VERSION_HIGHER_THAN_EXISTS is rw = Any;
    has $.jf_VERSION_UNK is rw = Any;
    has $.jf_GL_EXT_GPU_SHADER_100 is rw = Any;
    has $.jf_GL_EXT_GPU_SHADER4 is rw = Any;
    has $.jf_glVersion is rw = Any;
    has $.jf_glInstanceVersion is rw = Any;
    has $.jf_glExtensionDrawTexture is rw = False;
    has $.jf_glThreedDrawTexture is rw = False;
    has $.jf_glExtensionGPUShader4 is rw = False;
    has $.jf_glExtensionGPUShader100 is rw = False;
    has $.jf_vertexBufferObjectSupport is rw = False;

    submethod TWEAK() { $jci_OpenGLCapabilities or org::allbinary::graphics::opengles::OpenGLCapabilities.jclinit; }

    method jclinit() {
        return if $jci_OpenGLCapabilities;
        $jci_OpenGLCapabilities = True;
        $jsf_OpenGLCapabilities__instance = JR.c('org::allbinary::graphics::opengles::OpenGLCapabilities').new.jinit_OpenGLCapabilities_0();
    }
    method jsget_instance() is rw { $jci_OpenGLCapabilities or org::allbinary::graphics::opengles::OpenGLCapabilities.jclinit; $jsf_OpenGLCapabilities__instance }

    method initFields_OpenGLCapabilities() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_CUSTOM_GL_SURFACE_VIEW = True;
        $!jf_stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_initialized = False;
        $!jf_glVersionString = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_glShaderVersionString = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_shaderVersion = 0;
        $!jf_glRenderer = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_glVendor = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_glExtensions = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_acceleratedString = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_maxTextureSize = 64;
        $!jf_VERSION_1_0 = '1.0';
        $!jf_VERSION_1_1 = '1.1';
        $!jf_VERSION_2_0 = '2.0';
        $!jf_VERSION_3_0 = '3.0';
        $!jf_VERSION_3_1 = '3.1';
        $!jf_VERSION_3_2 = '3.2';
        $!jf_VERSION_HIGHER_THAN_EXISTS = '999.999';
        $!jf_VERSION_UNK = 'Unk';
        $!jf_GL_EXT_GPU_SHADER_100 = 'GL_ARB_shading_language_100';
        $!jf_GL_EXT_GPU_SHADER4 = 'GL_EXT_gpu_shader4';
        $!jf_glVersion = $!jf_glVersionString;
        $!jf_glInstanceVersion = $!jf_VERSION_UNK;
        self;
    }
    method getInstance_0() {
        $jci_OpenGLCapabilities or org::allbinary::graphics::opengles::OpenGLCapabilities.jclinit;
        return $jsf_OpenGLCapabilities__instance;
    }
    method jinit_OpenGLCapabilities_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLCapabilities();
        self;
    }
    method isInitialized_0() {
        return $!jf_initialized;
    }
    method requireInitialization_0() {
    }
    method initCapabilities_1($gl is copy) {
        my $METHOD_NAME = 'initGLCapabilities';
        {
            my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
            my $openGLFeatureFactory = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0();
            my $openGLImageSpecificFactory = JR.c('org::allbinary::image::opengles::OpenGLImageSpecificFactory').getInstance_0();
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $!jf_glVersionString = $gl.glGetString_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_VERSION);
            my $GL_SHADING_LANGUAGE_VERSION = JR.i32(0x8b8c);
            $!jf_glShaderVersionString = $gl.glGetString_1($GL_SHADING_LANGUAGE_VERSION);
            if ((!($!jf_glShaderVersionString).defined)) {
                $!jf_glShaderVersionString = $!jf_stringUtil.jf_EMPTY_STRING;
            }
            {
                if (((($!jf_glShaderVersionString).defined) && ($!jf_glShaderVersionString.indexOf_1(46) >= 0))) {
                    my $startIndex = $!jf_glShaderVersionString.lastIndexOf_1(32);
                    if (($startIndex >= 0)) {
                        $!jf_glShaderVersionString = $!jf_glShaderVersionString.substring_1(JR.i32($startIndex + 1));
                    }
                    $!jf_shaderVersion = JR.c('java::lang::Integer').parseInt_1($!jf_glShaderVersionString.replace_2(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_PERIOD, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING));
                }
                CATCH { default {
                    my $jcaughtN74499 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN74499, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN74499;
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $METHOD_NAME, $e);
                    } else {
                        JR.throw($jcaughtN74499);
                    }
                } }
            }
            $!jf_glRenderer = $gl.glGetString_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_RENDERER);
            $!jf_glVendor = $gl.glGetString_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_VENDOR);
            $!jf_glExtensions = $gl.glGetString_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_EXTENSIONS);
            if (($!jf_glExtensions.indexOf_1($!jf_GL_EXT_GPU_SHADER_100) >= 0)) {
                $!jf_glExtensionGPUShader100 = True;
            } else {
                $!jf_glExtensionGPUShader100 = False;
            }
            if (($!jf_glExtensions.indexOf_1($!jf_GL_EXT_GPU_SHADER4) >= 0)) {
                $!jf_glExtensionGPUShader4 = True;
            } else {
                $!jf_glExtensionGPUShader4 = False;
            }
            if ((!($!jf_glRenderer).defined)) {
                $!jf_glRenderer = $!jf_stringUtil.jf_EMPTY_STRING;
            }
            if (($!jf_glRenderer.toLowerCase_0().indexOf_1('pixelflinger') >= 0)) {
                $!jf_acceleratedString = (JR.s('Probably Not for ') ~ JR.s($!jf_glRenderer));
                $!jf_possiblyAccelerated = False;
            } else {
                $!jf_acceleratedString = (JR.s('Probably for ') ~ JR.s($!jf_glRenderer));
                $!jf_possiblyAccelerated = True;
            }
            $!jf_glExtensionDrawTexture = False;
            if ((!($!jf_glVersionString).defined)) {
                $!jf_glVersionString = $!jf_stringUtil.jf_EMPTY_STRING;
                $!jf_glVersion = $!jf_VERSION_UNK;
            } elsif (($!jf_glVersionString.indexOf_1(' 1.0') >= 0)) {
                $!jf_glVersion = $!jf_VERSION_1_0;
            } elsif (($!jf_glVersionString.indexOf_1(' 1.1') >= 0)) {
                $!jf_glVersion = $!jf_VERSION_1_1;
            } else {
                $!jf_glVersion = $!jf_VERSION_UNK;
            }
            if (JR.instanceOf($gl, JR.c('javax::microedition::khronos::opengles::GL11'))) {
                $!jf_glInstanceVersion = $!jf_VERSION_1_1;
            } elsif (JR.instanceOf($gl, JR.c('javax::microedition::khronos::opengles::GL10'))) {
                $!jf_glInstanceVersion = $!jf_VERSION_1_0;
            }
            if ((!($!jf_glVendor).defined)) {
                $!jf_glVendor = $!jf_stringUtil.jf_EMPTY_STRING;
            }
            if ((!($!jf_glExtensions).defined)) {
                $!jf_glExtensions = $!jf_stringUtil.jf_EMPTY_STRING;
            }
            if ($!jf_possiblyAccelerated) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('VBO:?').appendboolean_1(((JR.same($!jf_glInstanceVersion, $!jf_VERSION_1_1)))).append_1('||').appendboolean_1(self.isExtension_1($openGLFeatureFactory.jf_OPENGL_VERTEX_BUFFER_OBJECT)).toString_0(), self, $METHOD_NAME);
                if ((((JR.same($!jf_glInstanceVersion, $!jf_VERSION_1_1)) || self.isExtension_1($openGLFeatureFactory.jf_OPENGL_VERTEX_BUFFER_OBJECT)))) {
                    if (JR.c('org::allbinary::AndroidUtil').isAndroid_0()) {
                        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('VBO implementation was detected, but disabled by default for Android', self, $METHOD_NAME);
                    } else {
                        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('VBO implementation was detected, but disabled for now', self, $METHOD_NAME);
                    }
                }
            }
            my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
            if ($features.isDefault_1($openGLFeatureFactory.jf_OPENGL_AUTO_SELECT)) {
                if ($!jf_vertexBufferObjectSupport) {
                    $openGLImageSpecificFactory.setImageFactory_1(JR.c('org::allbinary::image::opengles::OpenGLESGL11VBOImageFactory').new.jinit_OpenGLESGL11VBOImageFactory_0());
                } else {
                    $stringBuffer.append_1('OpenGL is on but ');
                    $stringBuffer.append_1($stringUtil.toString_1($openGLFeatureFactory.jf_OPENGL_DRAW_TEXTURE));
                    $stringBuffer.append_1(' was not available');
                    JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($stringBuffer.toString_0(), self, $METHOD_NAME);
                    $openGLImageSpecificFactory.setImageFactory_1(JR.c('org::allbinary::image::opengles::OpenGLESGL10ImageFactory').new.jinit_OpenGLESGL10ImageFactory_0());
                }
            } else {
                $stringBuffer.append_1($stringUtil.toString_1($openGLFeatureFactory.jf_OPENGL_AUTO_SELECT));
                $stringBuffer.append_1(' is not on');
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($stringBuffer.toString_0(), self, $METHOD_NAME);
                $openGLImageSpecificFactory.setImageFactory_1(JR.c('org::allbinary::image::opengles::OpenGLESGL10ImageFactory').new.jinit_OpenGLESGL10ImageFactory_0());
            }
            my $maxTextureSizeArray = JR.newArray(1, 0);
            $gl.glGetIntegerv_3(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_MAX_TEXTURE_SIZE, $maxTextureSizeArray, 0);
            $!jf_maxTextureSize = $maxTextureSizeArray[0];
            $!jf_initialized = True;
            CATCH { default {
                my $jcaughtN74086 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74086, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74086;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $METHOD_NAME, $e);
                } else {
                    JR.throw($jcaughtN74086);
                }
            } }
        }
    }
    method isExtension_1($gameFeature is copy) {
        my $index = $!jf_glExtensions.indexOf_1($gameFeature.getName_0());
        if (($index >= 0)) {
            return True;
        } else {
            return False;
        }
    }
    method isGlExtensionDrawTexture_0() {
        self.requireInitialization_0();
        return $!jf_glExtensionDrawTexture;
    }
    method isGlExtensionGPUShader100_0() {
        return $!jf_glExtensionGPUShader100;
    }
    method isGlExtensionGPUShader4_0() {
        self.requireInitialization_0();
        return $!jf_glExtensionGPUShader4;
    }
    method getGlVersion_0() {
        self.requireInitialization_0();
        return $!jf_glVersion;
    }
    method getGlVersionString_0() {
        self.requireInitialization_0();
        return $!jf_glVersionString;
    }
    method getGlShaderVersion_0() {
        self.requireInitialization_0();
        return $!jf_glShaderVersionString;
    }
    method isGlThreedDrawTexture_0() {
        self.requireInitialization_0();
        return $!jf_glThreedDrawTexture;
    }
    method getGlRenderer_0() {
        self.requireInitialization_0();
        return $!jf_glRenderer;
    }
    method isVertexBufferObjectSupport_0() {
        self.requireInitialization_0();
        return $!jf_vertexBufferObjectSupport;
    }
    method isTextureSizeValid_1($widthAndHeight is copy) {
        self.requireInitialization_0();
        if (($!jf_maxTextureSize >= $widthAndHeight)) {
            return True;
        }
        return False;
    }
    method toString_0() {
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('GL_VERSION: ');
        $stringBuffer.append_1($!jf_glVersionString);
        $stringBuffer.append_1(' GL_SHADING_LANGUAGE_VERSION: ');
        $stringBuffer.append_1($!jf_glShaderVersionString);
        $stringBuffer.append_1(' GL_RENDERER: ');
        $stringBuffer.append_1($!jf_glRenderer);
        $stringBuffer.append_1(' GL_VENDOR: ');
        $stringBuffer.append_1($!jf_glVendor);
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        $stringBuffer.append_1(' Is Accelerated: ');
        $stringBuffer.append_1($!jf_acceleratedString);
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        $stringBuffer.append_1(' VBO Support: ');
        $stringBuffer.appendboolean_1(self.isVertexBufferObjectSupport_0());
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        $stringBuffer.append_1(' Max Texture Size: ');
        $stringBuffer.appendint_1($!jf_maxTextureSize);
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        $stringBuffer.append_1(' GL_EXTENSIONS: ');
        {
            my $tokenizer = JR.c('org::allbinary::logic::string::tokens::Tokenizer').new.jinit_Tokenizer_1($commonSeps.jf_SPACE);
            my $list = $tokenizer.getTokensFromString_2($!jf_glExtensions, JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0());
            my $size = $list.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
                $stringBuffer.append_1($!jf_stringUtil.toString_1($list.jf_objectArray[$index]));
            }
            }
            CATCH { default {
                my $jcaughtN78963 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78963, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78963;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_TOSTRING, $e);
                } else {
                    JR.throw($jcaughtN78963);
                }
            } }
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::graphics::opengles::OpenGLCapabilities', org::allbinary::graphics::opengles::OpenGLCapabilities);

