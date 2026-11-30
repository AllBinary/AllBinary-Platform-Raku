# Generated Code Do Not Modify
# package org.allbinary.game.layer.resources
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameGraphicsResourceUtil;
my $jsf_GameGraphicsResourceUtil__instance = Any;

class org::allbinary::game::layer::resources::GameGraphicsResourceUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_SPRITE is rw = Any;
    has $.jf_QUARTER is rw = Any;
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_GameGraphicsResourceUtil or org::allbinary::game::layer::resources::GameGraphicsResourceUtil.jclinit; }

    method jclinit() {
        return if $jci_GameGraphicsResourceUtil;
        $jci_GameGraphicsResourceUtil = True;
        $jsf_GameGraphicsResourceUtil__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_GameGraphicsResourceUtil or org::allbinary::game::layer::resources::GameGraphicsResourceUtil.jclinit; $jsf_GameGraphicsResourceUtil__instance }

    method initFields_GameGraphicsResourceUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_SPRITE = '_sprite';
        $!jf_QUARTER = '_quarter';
        $!jf_name = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        self;
    }
    method getInstance_0() {
        $jci_GameGraphicsResourceUtil or org::allbinary::game::layer::resources::GameGraphicsResourceUtil.jclinit;
        if ((JR.same($jsf_GameGraphicsResourceUtil__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_GameGraphicsResourceUtil__instance = JR.c('org::allbinary::game::layer::resources::GameGraphicsResourceUtil').new.jinit_GameGraphicsResourceUtil_0();
        }
        return $jsf_GameGraphicsResourceUtil__instance;
    }
    method jinit_GameGraphicsResourceUtil_0() {
        self.jinit_Object_0();
        self.initFields_GameGraphicsResourceUtil();
        {
            $!jf_name = self.getString_0();
            CATCH { default {
                my $jcaughtN69071 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69071, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69071;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_CONSTRUCTOR, $e);
                } else {
                    JR.throw($jcaughtN69071);
                }
            } }
        }
        self;
    }
    method getString_0() {
        my $graphicsFeatureFactory = JR.c('org::allbinary::game::configuration::feature::GraphicsFeatureFactory').getInstance_0();
        my $graphicsFeature = $graphicsFeatureFactory.jf_NONE;
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        if ($features.isFeature_1($graphicsFeatureFactory.jf_IMAGE_TO_ARRAY_GRAPHICS)) {
            $graphicsFeature = $graphicsFeatureFactory.jf_IMAGE_TO_ARRAY_GRAPHICS;
        } elsif ($features.isFeature_1($graphicsFeatureFactory.jf_SPRITE_FULL_GRAPHICS)) {
            $graphicsFeature = $graphicsFeatureFactory.jf_SPRITE_FULL_GRAPHICS;
        } elsif ($features.isFeature_1($graphicsFeatureFactory.jf_SPRITE_QUARTER_ROTATION_GRAPHICS)) {
            $graphicsFeature = $graphicsFeatureFactory.jf_SPRITE_QUARTER_ROTATION_GRAPHICS;
        } elsif ($features.isFeature_1($graphicsFeatureFactory.jf_IMAGE_ROTATION_ON_THE_FLY)) {
            $graphicsFeature = $graphicsFeatureFactory.jf_IMAGE_ROTATION_ON_THE_FLY;
        }
        return self.getStringForFeature_1($graphicsFeature);
    }
    method getStringForFeature_1($graphicsFeature is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $graphicsFeatureFactory = JR.c('org::allbinary::game::configuration::feature::GraphicsFeatureFactory').getInstance_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        if ($features.isFeature_1($graphicsFeatureFactory.jf_VECTOR_GRAPHICS)) {
        } elsif ($features.isFeature_1($graphicsFeatureFactory.jf_IMAGE_GRAPHICS)) {
            if (((JR.same($graphicsFeature, $graphicsFeatureFactory.jf_IMAGE_TO_ARRAY_GRAPHICS)) || (JR.same($graphicsFeature, $graphicsFeatureFactory.jf_IMAGE_ROTATION_ON_THE_FLY)))) {
            } elsif ((JR.same($graphicsFeature, $graphicsFeatureFactory.jf_SPRITE_FULL_GRAPHICS))) {
                $stringBuffer.append_1($!jf_SPRITE);
            } elsif ((JR.same($graphicsFeature, $graphicsFeatureFactory.jf_SPRITE_QUARTER_ROTATION_GRAPHICS))) {
                $stringBuffer.append_1($!jf_QUARTER);
                $stringBuffer.append_1($!jf_SPRITE);
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('None/Unknown Sub Image Resource Type Specified'));
            }
        } elsif (JR.c('org::allbinary::graphics::opengles::OpenGLFeatureUtil').getInstance_0().isAnyThreed_0()) {
            $stringBuffer.append_1(JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0().jf_OBJ_MODEL);
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('None/Unknown Main Image Resource Type Specified'));
        }
        return $stringBuffer.toString_0();
    }
    method getName_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::game::layer::resources::GameGraphicsResourceUtil', org::allbinary::game::layer::resources::GameGraphicsResourceUtil);

