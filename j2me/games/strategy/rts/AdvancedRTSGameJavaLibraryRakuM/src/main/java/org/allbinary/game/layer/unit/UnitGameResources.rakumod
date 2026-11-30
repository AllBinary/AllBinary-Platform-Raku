# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::resources::BasicGameResources;
my $jci_UnitGameResources;
my $jsf_UnitGameResources__ICON = '_icon';
my $jsf_UnitGameResources__BUILD = '_build';
my $jsf_UnitGameResources__DESTROY = '_destroy';
my $jsf_UnitGameResources__ICON_BUILD = Any;

class org::allbinary::game::layer::unit::UnitGameResources is org::allbinary::game::layer::resources::BasicGameResources {
    has $.jf_NAME is rw = Any;
    has $.jf_RESOURCE_ICON_ANIMATION is rw = Any;
    has $.jf_RESOURCE_ICON_BUILD is rw = Any;
    has $.jf_RESOURCE_ICON is rw = Any;
    has $.jf_ICON_SIZE is rw = Any;

    submethod TWEAK() { $jci_UnitGameResources or org::allbinary::game::layer::unit::UnitGameResources.jclinit; }

    method jclinit() {
        return if $jci_UnitGameResources;
        $jci_UnitGameResources = True;
        org::allbinary::game::layer::resources::BasicGameResources.jclinit;
        $jsf_UnitGameResources__ICON_BUILD = (JR.s('_icon') ~ JR.s($jsf_UnitGameResources__BUILD));
    }
    method jsget_ICON() is rw { $jci_UnitGameResources or org::allbinary::game::layer::unit::UnitGameResources.jclinit; $jsf_UnitGameResources__ICON }
    method jsget_BUILD() is rw { $jci_UnitGameResources or org::allbinary::game::layer::unit::UnitGameResources.jclinit; $jsf_UnitGameResources__BUILD }
    method jsget_DESTROY() is rw { $jci_UnitGameResources or org::allbinary::game::layer::unit::UnitGameResources.jclinit; $jsf_UnitGameResources__DESTROY }
    method jsget_ICON_BUILD() is rw { $jci_UnitGameResources or org::allbinary::game::layer::unit::UnitGameResources.jclinit; $jsf_UnitGameResources__ICON_BUILD }

    method initFields_UnitGameResources() {
        $!jf_NAME = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_RESOURCE_ICON_ANIMATION = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_RESOURCE_ICON_BUILD = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_RESOURCE_ICON = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_ICON_SIZE = '_64_by_64.png';
        self;
    }
    method jinit_UnitGameResources_0() {
        self.jinit_BasicGameResources_0();
        self.initFields_UnitGameResources();
        self;
    }
    method append_2($ROOT is copy, $sizeString is copy) {
        self.org::allbinary::game::layer::resources::BasicGameResources::append_2($ROOT, $sizeString);
        my $string = JR.c('org::allbinary::game::layer::resources::GameGraphicsResourceUtil').getInstance_0().getName_0();
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.delete_2(0, JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.length_0());
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($ROOT);
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($jsf_UnitGameResources__DESTROY);
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($string);
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($sizeString);
        self.jf_RESOURCE_DESTROY = JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.toString_0();
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.delete_2(0, JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.length_0());
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($jsf_UnitGameResources__ICON);
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($ROOT);
        $!jf_RESOURCE_ICON_ANIMATION = JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.toString_0();
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.delete_2(0, JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.length_0());
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($ROOT);
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($jsf_UnitGameResources__ICON);
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($string);
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($!jf_ICON_SIZE);
        $!jf_RESOURCE_ICON = JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.toString_0();
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.delete_2(0, JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.length_0());
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($ROOT);
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($jsf_UnitGameResources__ICON_BUILD);
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($string);
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($!jf_ICON_SIZE);
        $!jf_RESOURCE_ICON_BUILD = JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.toString_0();
    }
    method getString_0() {
        if (JR.c('org::allbinary::AndroidUtil').isAndroid_0()) {
            return JR.c('org::allbinary::game::layer::resources::GameGraphicsResourceUtil').getInstance_0().getStringForFeature_1(JR.c('org::allbinary::game::configuration::feature::GraphicsFeatureFactory').getInstance_0().jf_SPRITE_QUARTER_ROTATION_GRAPHICS);
        } else {
            return self.org::allbinary::game::layer::resources::BasicGameResources::getString_0();
        }
    }
}


JR.register('org::allbinary::game::layer::unit::UnitGameResources', org::allbinary::game::layer::unit::UnitGameResources);

