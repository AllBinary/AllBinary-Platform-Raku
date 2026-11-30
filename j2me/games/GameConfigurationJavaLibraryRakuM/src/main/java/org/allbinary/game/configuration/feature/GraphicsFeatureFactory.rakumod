# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
my $jci_GraphicsFeatureFactory;
my $jsf_GraphicsFeatureFactory__instance = Any;

class org::allbinary::game::configuration::feature::GraphicsFeatureFactory is java::lang::Object {
    has $.jf_NONE is rw = Any;
    has $.jf_TRANSPARENT_IMAGE_CREATION is rw = Any;
    has $.jf_IMAGE_GRAPHICS is rw = Any;
    has $.jf_IMAGE_ROTATION_ON_THE_FLY is rw = Any;
    has $.jf_IMAGE_TO_ARRAY_GRAPHICS is rw = Any;
    has $.jf_SPRITE_QUARTER_ROTATION_GRAPHICS is rw = Any;
    has $.jf_SPRITE_FULL_GRAPHICS is rw = Any;
    has $.jf_VECTOR_GRAPHICS is rw = Any;
    has $.jf_VECTOR_TO_IMAGE_GRAPHICS is rw = Any;

    submethod TWEAK() { $jci_GraphicsFeatureFactory or org::allbinary::game::configuration::feature::GraphicsFeatureFactory.jclinit; }

    method jclinit() {
        return if $jci_GraphicsFeatureFactory;
        $jci_GraphicsFeatureFactory = True;
        $jsf_GraphicsFeatureFactory__instance = JR.c('org::allbinary::game::configuration::feature::GraphicsFeatureFactory').new.jinit_GraphicsFeatureFactory_0();
    }
    method jsget_instance() is rw { $jci_GraphicsFeatureFactory or org::allbinary::game::configuration::feature::GraphicsFeatureFactory.jclinit; $jsf_GraphicsFeatureFactory__instance }

    method initFields_GraphicsFeatureFactory() {
        $!jf_NONE = JR.c('org::allbinary::game::configuration::feature::GraphicsFeature').new.jinit_GraphicsFeature_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_NULL_STRING);
        $!jf_TRANSPARENT_IMAGE_CREATION = JR.c('org::allbinary::game::configuration::feature::GraphicsFeature').new.jinit_GraphicsFeature_1('Transparent Image Creation');
        $!jf_IMAGE_GRAPHICS = JR.c('org::allbinary::game::configuration::feature::GraphicsFeature').new.jinit_GraphicsFeature_1('Image Graphics');
        $!jf_IMAGE_ROTATION_ON_THE_FLY = JR.c('org::allbinary::game::configuration::feature::GraphicsFeature').new.jinit_GraphicsFeature_1('Image Rotated On The Fly');
        $!jf_IMAGE_TO_ARRAY_GRAPHICS = JR.c('org::allbinary::game::configuration::feature::GraphicsFeature').new.jinit_GraphicsFeature_1('Image To Array Graphics');
        $!jf_SPRITE_QUARTER_ROTATION_GRAPHICS = JR.c('org::allbinary::game::configuration::feature::GraphicsFeature').new.jinit_GraphicsFeature_1('Sprite Quarter Rotation Graphics');
        $!jf_SPRITE_FULL_GRAPHICS = JR.c('org::allbinary::game::configuration::feature::GraphicsFeature').new.jinit_GraphicsFeature_1('Sprite Full Rotation Graphics');
        $!jf_VECTOR_GRAPHICS = JR.c('org::allbinary::game::configuration::feature::GraphicsFeature').new.jinit_GraphicsFeature_1('BasicArrayList Graphics');
        $!jf_VECTOR_TO_IMAGE_GRAPHICS = JR.c('org::allbinary::game::configuration::feature::GraphicsFeature').new.jinit_GraphicsFeature_1('BasicArrayList To Image Graphics');
        self;
    }
    method getInstance_0() {
        $jci_GraphicsFeatureFactory or org::allbinary::game::configuration::feature::GraphicsFeatureFactory.jclinit;
        return $jsf_GraphicsFeatureFactory__instance;
    }
    method jinit_GraphicsFeatureFactory_0() {
        self.jinit_Object_0();
        self.initFields_GraphicsFeatureFactory();
        self;
    }
}


JR.register('org::allbinary::game::configuration::feature::GraphicsFeatureFactory', org::allbinary::game::configuration::feature::GraphicsFeatureFactory);

