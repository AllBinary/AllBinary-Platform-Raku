# Generated Code Do Not Modify
# package org.allbinary.logic.system
use v6.d;
need JR;
need java::lang::Object;
my $jci_PlatformAssetManager;
my $jsf_PlatformAssetManager__instance = Any;

class org::allbinary::logic::system::PlatformAssetManager is java::lang::Object {

    submethod TWEAK() { $jci_PlatformAssetManager or org::allbinary::logic::system::PlatformAssetManager.jclinit; }

    method jclinit() {
        return if $jci_PlatformAssetManager;
        $jci_PlatformAssetManager = True;
        $jsf_PlatformAssetManager__instance = JR.c('org::allbinary::logic::system::PlatformAssetManager').new.jinit_PlatformAssetManager_0();
    }
    method jsget_instance() is rw { $jci_PlatformAssetManager or org::allbinary::logic::system::PlatformAssetManager.jclinit; $jsf_PlatformAssetManager__instance }

    method initFields_PlatformAssetManager() {
        self;
    }

    method jinit_PlatformAssetManager_0() {
        self.jinit_Object_0();
        self.initFields_PlatformAssetManager();
        self;
    }
    method getInstance_0() {
        $jci_PlatformAssetManager or org::allbinary::logic::system::PlatformAssetManager.jclinit;
        return $jsf_PlatformAssetManager__instance;
    }
    method getResourceAsStream_1($resource is copy) {
        my $resourceUtil = JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0();
        my $inputStream = $resourceUtil.getResourceAsStream_1($resource);
        return $inputStream;
    }
}


JR.register('org::allbinary::logic::system::PlatformAssetManager', org::allbinary::logic::system::PlatformAssetManager);

