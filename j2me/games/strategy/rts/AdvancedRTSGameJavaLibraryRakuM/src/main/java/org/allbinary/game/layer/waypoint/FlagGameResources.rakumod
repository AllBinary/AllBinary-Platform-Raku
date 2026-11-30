# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::resources::BasicGameResources;
my $jci_FlagGameResources;
my $jsf_FlagGameResources__ICON = '_icon';
my $jsf_FlagGameResources__BUILD = '_build';
my $jsf_FlagGameResources__DESTROY = '_destroy';
my $jsf_FlagGameResources__ICON_BUILD = Any;

class org::allbinary::game::layer::waypoint::FlagGameResources is org::allbinary::game::layer::resources::BasicGameResources {
    has $.jf_NAME is rw = Any;
    has $.jf_RESOURCE_ICON_ANIMATION is rw = Any;
    has $.jf_RESOURCE_ICON_BUILD is rw = Any;
    has $.jf_RESOURCE_ICON is rw = Any;
    has $.jf_ICON_SIZE is rw = Any;

    submethod TWEAK() { $jci_FlagGameResources or org::allbinary::game::layer::waypoint::FlagGameResources.jclinit; }

    method jclinit() {
        return if $jci_FlagGameResources;
        $jci_FlagGameResources = True;
        org::allbinary::game::layer::resources::BasicGameResources.jclinit;
        $jsf_FlagGameResources__ICON_BUILD = (JR.s('_icon') ~ JR.s($jsf_FlagGameResources__BUILD));
    }
    method jsget_ICON() is rw { $jci_FlagGameResources or org::allbinary::game::layer::waypoint::FlagGameResources.jclinit; $jsf_FlagGameResources__ICON }
    method jsget_BUILD() is rw { $jci_FlagGameResources or org::allbinary::game::layer::waypoint::FlagGameResources.jclinit; $jsf_FlagGameResources__BUILD }
    method jsget_DESTROY() is rw { $jci_FlagGameResources or org::allbinary::game::layer::waypoint::FlagGameResources.jclinit; $jsf_FlagGameResources__DESTROY }
    method jsget_ICON_BUILD() is rw { $jci_FlagGameResources or org::allbinary::game::layer::waypoint::FlagGameResources.jclinit; $jsf_FlagGameResources__ICON_BUILD }

    method initFields_FlagGameResources() {
        $!jf_NAME = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_RESOURCE_ICON_ANIMATION = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_RESOURCE_ICON_BUILD = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_RESOURCE_ICON = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_ICON_SIZE = '_64_by_64.png';
        self;
    }
    method jinit_FlagGameResources_0() {
        self.jinit_BasicGameResources_0();
        self.initFields_FlagGameResources();
        self;
    }
    method append_2($ROOT is copy, $sizeString is copy) {
        self.org::allbinary::game::layer::resources::BasicGameResources::append_2($ROOT, $sizeString);
        my $string = JR.c('org::allbinary::game::layer::resources::GameGraphicsResourceUtil').getInstance_0().getName_0();
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.delete_2(0, JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.length_0());
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($ROOT);
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($jsf_FlagGameResources__DESTROY);
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($string);
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($sizeString);
        self.jf_RESOURCE_DESTROY = JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.toString_0();
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.delete_2(0, JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.length_0());
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($jsf_FlagGameResources__ICON);
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($ROOT);
        $!jf_RESOURCE_ICON_ANIMATION = JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.toString_0();
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.delete_2(0, JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.length_0());
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($ROOT);
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($jsf_FlagGameResources__ICON);
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($string);
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($!jf_ICON_SIZE);
        $!jf_RESOURCE_ICON = JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.toString_0();
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.delete_2(0, JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.length_0());
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($ROOT);
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($jsf_FlagGameResources__ICON_BUILD);
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($string);
        JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.append_1($!jf_ICON_SIZE);
        $!jf_RESOURCE_ICON_BUILD = JR.c('org::allbinary::game::layer::resources::BasicGameResources').jsget_stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::layer::waypoint::FlagGameResources', org::allbinary::game::layer::waypoint::FlagGameResources);

