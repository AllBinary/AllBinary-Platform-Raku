# Generated Code Do Not Modify
# package org.allbinary.game.resource
use v6.d;
need JR;
need java::lang::Object;
my $jci_FeaturedResourceFactory;

class org::allbinary::game::resource::FeaturedResourceFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_list is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_ANIMATION_FEATURES is rw = Any;
    has $.jf_IMAGE_LABEL is rw = Any;
    has $.jf_IMAGE_GRAPHICS_ARRAY is rw = Any;
    has $.jf_IMAGE_GRAPHICS_ROTATION is rw = Any;
    has $.jf_SPRITE_QUARTER is rw = Any;
    has $.jf_SPRITE_FULL is rw = Any;
    has $.jf_IS_LOADING_LEVEL_LABEL is rw = Any;
    has $.jf_IS_FEATURE is rw = Any;
    has $.jf_GAME_FEATURE_CONTROLLED is rw = Any;

    submethod TWEAK() { $jci_FeaturedResourceFactory or org::allbinary::game::resource::FeaturedResourceFactory.jclinit; }

    method jclinit() {
        return if $jci_FeaturedResourceFactory;
        $jci_FeaturedResourceFactory = True;
    }

    method initFields_FeaturedResourceFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_ANIMATION_FEATURES = 'Animation Features: Vector: ';
        $!jf_IMAGE_LABEL = ' Image: ';
        $!jf_IMAGE_GRAPHICS_ARRAY = 'Image Array: ';
        $!jf_IMAGE_GRAPHICS_ROTATION = 'Image Rotate: ';
        $!jf_SPRITE_QUARTER = ' Sprite Quarter: ';
        $!jf_SPRITE_FULL = ' Sprite Full: ';
        $!jf_IS_LOADING_LEVEL_LABEL = ' isLoadingLevel ';
        $!jf_IS_FEATURE = ' isFeature: ';
        $!jf_GAME_FEATURE_CONTROLLED = 'GameFeatureControlledInterface: ';
        self;
    }
    method jinit_FeaturedResourceFactory_0() {
        self.jinit_Object_0();
        self.initFields_FeaturedResourceFactory();
        self;
    }
    method init_1($level is copy) {
        my $size = $!jf_list.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $featureInterface = $!jf_list.jf_objectArray[$index];
            my $isLoadingLevel = $featureInterface.isLoadingLevel_1($level);
            my $isFeature = $featureInterface.isFeature_0();
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_GAME_FEATURE_CONTROLLED).append_1($featureInterface.toString_0()).append_1($!jf_IS_LOADING_LEVEL_LABEL).append_1(JR.c('org::allbinary::game::resource::ResourceLoadingLevelFactory').getInstance_0().getLevelString_1($level)).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COLON_SEP).appendboolean_1($isLoadingLevel).append_1($!jf_IS_FEATURE).appendboolean_1($isFeature).toString_0(), self, $!jf_commonStrings.jf_INIT);
            if (($isLoadingLevel && $isFeature)) {
                $featureInterface.init_1($level);
            }
        }
        }
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        my $graphicsFeatureFactory = JR.c('org::allbinary::game::configuration::feature::GraphicsFeatureFactory').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($!jf_ANIMATION_FEATURES);
        $stringBuffer.appendboolean_1($features.isFeature_1($graphicsFeatureFactory.jf_VECTOR_GRAPHICS));
        $stringBuffer.append_1($!jf_IMAGE_LABEL);
        $stringBuffer.appendboolean_1($features.isFeature_1($graphicsFeatureFactory.jf_IMAGE_GRAPHICS));
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_commonStrings.jf_INIT);
        if ($features.isFeature_1($graphicsFeatureFactory.jf_IMAGE_GRAPHICS)) {
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            $stringBuffer.append_1($!jf_IMAGE_GRAPHICS_ARRAY);
            $stringBuffer.appendboolean_1($features.isFeature_1($graphicsFeatureFactory.jf_IMAGE_TO_ARRAY_GRAPHICS));
            $stringBuffer.append_1($!jf_IMAGE_GRAPHICS_ROTATION);
            $stringBuffer.appendboolean_1($features.isFeature_1($graphicsFeatureFactory.jf_IMAGE_TO_ARRAY_GRAPHICS));
            $stringBuffer.append_1($!jf_SPRITE_QUARTER);
            $stringBuffer.appendboolean_1($features.isFeature_1($graphicsFeatureFactory.jf_SPRITE_QUARTER_ROTATION_GRAPHICS));
            $stringBuffer.append_1($!jf_SPRITE_FULL);
            $stringBuffer.appendboolean_1($features.isFeature_1($graphicsFeatureFactory.jf_SPRITE_FULL_GRAPHICS));
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_commonStrings.jf_INIT);
        }
    }
    method clear_0() {
        $!jf_list.clear_0();
    }
    method add_1($featureInterface is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START_LABEL).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($featureInterface)).toString_0(), self, $!jf_commonStrings.jf_ADD);
        $!jf_list.add_1($featureInterface);
    }
    method getList_0() {
        return $!jf_list;
    }
}


JR.register('org::allbinary::game::resource::FeaturedResourceFactory', org::allbinary::game::resource::FeaturedResourceFactory);

