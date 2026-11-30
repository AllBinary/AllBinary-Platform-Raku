# Generated Code Do Not Modify
# package org.allbinary.animation.resource
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface;
my $jci_BaseResourceAnimationInterfaceFactoryInterfaceFactory;

class org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory is java::lang::Object does org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_hashtable is rw = Any;
    has $.jf_rectangleHashtable is rw = Any;
    has $.jf_rectangleArrayOfArraysHashtable is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_initialized is rw = False;

    submethod TWEAK() { $jci_BaseResourceAnimationInterfaceFactoryInterfaceFactory or org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_BaseResourceAnimationInterfaceFactoryInterfaceFactory;
        $jci_BaseResourceAnimationInterfaceFactoryInterfaceFactory = True;
    }

    method initFields_BaseResourceAnimationInterfaceFactoryInterfaceFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4($name is copy, $hashtable is copy, $rectangleHashtable is copy, $rectangleArrayHashtable is copy) {
        self.jinit_Object_0();
        self.initFields_BaseResourceAnimationInterfaceFactoryInterfaceFactory();
        $!jf_hashtable = $hashtable;
        $!jf_rectangleHashtable = $rectangleHashtable;
        $!jf_rectangleArrayOfArraysHashtable = $rectangleArrayHashtable;
        $!jf_name = $name;
        self;
    }
    method getName_0() {
        return $!jf_name;
    }
    method init_1($level is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Available List of Animations: ').append_1($!jf_hashtable.toString_0()).toString_0(), self, $commonStrings.jf_INIT);
        self.setInitialized_1(True);
    }
    method initImageCache_2($imageCache is copy, $level is copy) {
    }
    method add_2($resource is copy, $animationInterfaceFactoryInterface is copy) {
        if ($!jf_hashtable.containsKey_1($resource)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Resource Already Created: ').append_1($resource).toString_0()));
        }
        $!jf_hashtable.put_2($resource, $animationInterfaceFactoryInterface);
    }
    method getBasicAnimationInterfaceFactoryInstance_1($resource is copy) {
        my $basicAnimationInterfaceFactoryInterfaceCanBeNull = $!jf_hashtable.get_1($resource);
        if ((!($basicAnimationInterfaceFactoryInterfaceCanBeNull).defined)) {
            return JR.c('org::allbinary::animation::NullAnimationFactory').jsget_NULL_NOT_FOR_USE_ANIMATION_FACTORY;
        }
        return $basicAnimationInterfaceFactoryInterfaceCanBeNull;
    }
    method getRectangle_1($resource is copy) {
        my $rectangleCanBeNull = $!jf_rectangleHashtable.get_1($resource);
        if ((!($rectangleCanBeNull).defined)) {
            return JR.c('org::allbinary::graphics::RectangleFactory').jsget_SINGLETON;
        }
        return $rectangleCanBeNull;
    }
    method addRectangle_2($resource is copy, $rectangle is copy) {
        $!jf_rectangleHashtable.put_2($resource, $rectangle);
    }
    method getRectangleArrayOfArrays_1($resource is copy) {
        my $valueCanBeNull = $!jf_rectangleArrayOfArraysHashtable.get_1($resource);
        if ((($valueCanBeNull).defined)) {
            my $rectangleArrayOfArrays = $valueCanBeNull;
            return $rectangleArrayOfArrays;
        } else {
            return JR.c('org::allbinary::graphics::RectangleFactory').jsget_ARRAY_OF_ARRAYS;
        }
    }
    method addRectangleArrayOfArrays_2($resource is copy, $rectangleArrayOfArrays is copy) {
        $!jf_rectangleArrayOfArraysHashtable.put_2($resource, $rectangleArrayOfArrays);
    }
    method isFeature_0() {
        return False;
    }
    method isLoadingLevel_1($level is copy) {
        my $resourceLoadingLevelFactory = JR.c('org::allbinary::game::resource::ResourceLoadingLevelFactory').getInstance_0();
        if (($level == $resourceLoadingLevelFactory.jf_LOAD_ALL.getLevel_0())) {
            return True;
        } else {
            return False;
        }
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.getClass(self).getName_0()).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SEMICOLON).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1($!jf_name).toString_0();
    }
    method getHashtable_0() {
        return $!jf_hashtable;
    }
    method getRectangleHashtable_0() {
        return $!jf_rectangleHashtable;
    }
    method getRectangleArrayOfArraysHashtable_0() {
        return $!jf_rectangleArrayOfArraysHashtable;
    }
    method setInitialized_1($initialized is copy) {
        $!jf_initialized = $initialized;
    }
    method isInitialized_0() {
        return $!jf_initialized;
    }
}


JR.register('org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory', org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory);

