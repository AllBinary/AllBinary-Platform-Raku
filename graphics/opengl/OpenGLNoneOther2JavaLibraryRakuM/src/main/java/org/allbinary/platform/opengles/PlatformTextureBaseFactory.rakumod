# Generated Code Do Not Modify
# package org.allbinary.platform.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_PlatformTextureBaseFactory;
my $jsf_PlatformTextureBaseFactory__NULL_PLATFORM_TEXTURE_BASE_FACTORY = Any;

class org::allbinary::platform::opengles::PlatformTextureBaseFactory is java::lang::Object {
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_PlatformTextureBaseFactory or org::allbinary::platform::opengles::PlatformTextureBaseFactory.jclinit; }

    method jclinit() {
        return if $jci_PlatformTextureBaseFactory;
        $jci_PlatformTextureBaseFactory = True;
        $jsf_PlatformTextureBaseFactory__NULL_PLATFORM_TEXTURE_BASE_FACTORY = JR.c('org::allbinary::platform::opengles::PlatformTextureBaseFactory').new.jinit_PlatformTextureBaseFactory_0();
    }
    method jsget_NULL_PLATFORM_TEXTURE_BASE_FACTORY() is rw { $jci_PlatformTextureBaseFactory or org::allbinary::platform::opengles::PlatformTextureBaseFactory.jclinit; $jsf_PlatformTextureBaseFactory__NULL_PLATFORM_TEXTURE_BASE_FACTORY }

    method initFields_PlatformTextureBaseFactory() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_PlatformTextureBaseFactory_0() {
        self.jinit_Object_0();
        self.initFields_PlatformTextureBaseFactory();
        self;
    }
    method load_6($gl is copy, $target is copy, $level is copy, $image is copy, $border is copy, $flip is copy) {
    }
}


JR.register('org::allbinary::platform::opengles::PlatformTextureBaseFactory', org::allbinary::platform::opengles::PlatformTextureBaseFactory);

