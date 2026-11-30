# Generated Code Do Not Modify
# package org.allbinary.game.resource
use v6.d;
need JR;
need java::lang::Object;
my $jci_ResourceLoadingLevelFactory;
my $jsf_ResourceLoadingLevelFactory__instance = Any;

class org::allbinary::game::resource::ResourceLoadingLevelFactory is java::lang::Object {
    has $.jf_LOAD_EARLY is rw = Any;
    has $.jf_LOAD_TOUCH is rw = Any;
    has $.jf_LOAD_GAME is rw = Any;
    has $.jf_LEVEL is rw = Any;
    has $.jf_MAX_LEVEL is rw = Any;
    has $.jf_LOAD_ALL is rw = Any;
    has $.jf_RESOURCE_LOADING_LEVEL_ARRAY is rw = Any;

    submethod TWEAK() { $jci_ResourceLoadingLevelFactory or org::allbinary::game::resource::ResourceLoadingLevelFactory.jclinit; }

    method jclinit() {
        return if $jci_ResourceLoadingLevelFactory;
        $jci_ResourceLoadingLevelFactory = True;
        $jsf_ResourceLoadingLevelFactory__instance = JR.c('org::allbinary::game::resource::ResourceLoadingLevelFactory').new.jinit_ResourceLoadingLevelFactory_0();
    }
    method jsget_instance() is rw { $jci_ResourceLoadingLevelFactory or org::allbinary::game::resource::ResourceLoadingLevelFactory.jclinit; $jsf_ResourceLoadingLevelFactory__instance }

    method initFields_ResourceLoadingLevelFactory() {
        $!jf_LOAD_EARLY = JR.c('org::allbinary::game::resource::ResourceLoadingLevel').new.jinit_ResourceLoadingLevel_2('Load Early', JR.c('java::lang::Integer').jsget_MAX_VALUE);
        $!jf_LOAD_TOUCH = JR.c('org::allbinary::game::resource::ResourceLoadingLevel').new.jinit_ResourceLoadingLevel_2('Load Touch', JR.i32(JR.c('java::lang::Integer').jsget_MAX_VALUE - 1));
        $!jf_LOAD_GAME = JR.c('org::allbinary::game::resource::ResourceLoadingLevel').new.jinit_ResourceLoadingLevel_2('Load Game', JR.i32(JR.c('java::lang::Integer').jsget_MAX_VALUE - 2));
        $!jf_LEVEL = JR.c('org::allbinary::game::resource::ResourceLoadingLevel').new.jinit_ResourceLoadingLevel_2('Level', JR.i32(JR.c('java::lang::Integer').jsget_MAX_VALUE - 99));
        $!jf_MAX_LEVEL = JR.c('org::allbinary::game::resource::ResourceLoadingLevel').new.jinit_ResourceLoadingLevel_2('Max Level', JR.i32(JR.c('java::lang::Integer').jsget_MAX_VALUE - 100));
        $!jf_LOAD_ALL = JR.c('org::allbinary::game::resource::ResourceLoadingLevel').new.jinit_ResourceLoadingLevel_2('Load All', JR.i32(-1));
        $!jf_RESOURCE_LOADING_LEVEL_ARRAY = [$!jf_LOAD_ALL, $!jf_MAX_LEVEL, $!jf_LEVEL, $!jf_LOAD_GAME, $!jf_LOAD_TOUCH, $!jf_LOAD_EARLY,];
        self;
    }

    method jinit_ResourceLoadingLevelFactory_0() {
        self.jinit_Object_0();
        self.initFields_ResourceLoadingLevelFactory();
        self;
    }
    method getInstance_0() {
        $jci_ResourceLoadingLevelFactory or org::allbinary::game::resource::ResourceLoadingLevelFactory.jclinit;
        return $jsf_ResourceLoadingLevelFactory__instance;
    }
    method getLevelString_1($level is copy) {
        {
            my $index = 0;
            loop (; ($index < $!jf_RESOURCE_LOADING_LEVEL_ARRAY.elems); JR.inc('INT', $index, 1)) {
            if (($level == $!jf_RESOURCE_LOADING_LEVEL_ARRAY[$index].getLevel_0())) {
                return $!jf_RESOURCE_LOADING_LEVEL_ARRAY[$index].getName_0();
            }
        }
        }
        return JR.c('java::lang::Integer').toString_1($level);
    }
}


JR.register('org::allbinary::game::resource::ResourceLoadingLevelFactory', org::allbinary::game::resource::ResourceLoadingLevelFactory);

