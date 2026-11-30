# Generated Code Do Not Modify
# package org.allbinary.logic.system.loader
use v6.d;
need JR;
need java::lang::Object;
my $jci_WebappClassLoaderInfo;
my $jsf_WebappClassLoaderInfo__classLoader = Any;

class org::allbinary::logic::system::loader::WebappClassLoaderInfo is java::lang::Object {

    submethod TWEAK() { $jci_WebappClassLoaderInfo or org::allbinary::logic::system::loader::WebappClassLoaderInfo.jclinit; }

    method jclinit() {
        return if $jci_WebappClassLoaderInfo;
        $jci_WebappClassLoaderInfo = True;
        $jsf_WebappClassLoaderInfo__classLoader = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_classLoader() is rw { $jci_WebappClassLoaderInfo or org::allbinary::logic::system::loader::WebappClassLoaderInfo.jclinit; $jsf_WebappClassLoaderInfo__classLoader }

    method initFields_WebappClassLoaderInfo() {
        self;
    }
    method jinit_WebappClassLoaderInfo_0() {
        self.jinit_Object_0();
        self.initFields_WebappClassLoaderInfo();
        self;
    }
    method setLoader_1($classLoader is copy) {
        $jci_WebappClassLoaderInfo or org::allbinary::logic::system::loader::WebappClassLoaderInfo.jclinit;
        $jsf_WebappClassLoaderInfo__classLoader = $classLoader;
    }
    method getLoader_0() {
        $jci_WebappClassLoaderInfo or org::allbinary::logic::system::loader::WebappClassLoaderInfo.jclinit;
        return $jsf_WebappClassLoaderInfo__classLoader;
    }
}


JR.register('org::allbinary::logic::system::loader::WebappClassLoaderInfo', org::allbinary::logic::system::loader::WebappClassLoaderInfo);

