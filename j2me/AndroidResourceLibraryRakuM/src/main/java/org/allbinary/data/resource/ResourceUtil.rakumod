# Generated Code Do Not Modify
# package org.allbinary.data.resource
use v6.d;
need JR;
need java::lang::Object;
my $jci_ResourceUtil;
my $jsf_ResourceUtil__instance = Any;

class org::allbinary::data::resource::ResourceUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_context is rw = Any;
    has $.jf_resources is rw = Any;
    has $.jf_hashMap is rw = Any;

    submethod TWEAK() { $jci_ResourceUtil or org::allbinary::data::resource::ResourceUtil.jclinit; }

    method jclinit() {
        return if $jci_ResourceUtil;
        $jci_ResourceUtil = True;
        $jsf_ResourceUtil__instance = JR.c('org::allbinary::data::resource::ResourceUtil').new.jinit_ResourceUtil_0();
    }
    method jsget_instance() is rw { $jci_ResourceUtil or org::allbinary::data::resource::ResourceUtil.jclinit; $jsf_ResourceUtil__instance }

    method initFields_ResourceUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_context = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
        $!jf_resources = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
        $!jf_hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        self;
    }
    method getInstance_0() {
        $jci_ResourceUtil or org::allbinary::data::resource::ResourceUtil.jclinit;
        return $jsf_ResourceUtil__instance;
    }
    method jinit_ResourceUtil_0() {
        self.jinit_Object_0();
        self.initFields_ResourceUtil();
        self;
    }
    method setLoadingPaths_2($path is copy, $ext is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_NOT_IMPLEMENTED, self, 'setLoadingPaths');
    }
    method getContext_0() {
        return $!jf_context;
    }
    method setContextFromActivity_1($activity is copy) {
        $!jf_context = $activity;
    }
    method setContext_1($aContext is copy) {
        $!jf_context = $aContext;
    }
    method getResourceId_1($resource is copy) {
        my $value = $!jf_hashMap.get_1($resource);
        if ((!JR.same(JR.c('org::allbinary::debug::DebugFactory').getInstance_0(), JR.c('org::allbinary::debug::NoDebug').getInstance_0()))) {
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($resource).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COLON).append_1($value.toString_0()).toString_0(), self, 'getResourceId');
        }
        return $value;
    }
    method addResource_2($resource is copy, $value is copy) {
        if ((!JR.same(JR.c('org::allbinary::debug::DebugFactory').getInstance_0(), JR.c('org::allbinary::debug::NoDebug').getInstance_0()))) {
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($resource).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COLON).append_1($value.toString_0()).toString_0(), self, 'addResource');
            if (self.containsDuplicate_2($resource, $value)) {
                JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Found Duplicate Resource: ').append_1($resource).toString_0(), self);
            }
        }
        $!jf_hashMap.put_2($resource, $value);
    }
    method containsDuplicate_2($resource is copy, $value is copy) {
        my $objectArray = JR.c('org::allbinary::util::HashtableUtil').getInstance_0().getKeysAsArray_1($!jf_hashMap);
        {
            my $index = $objectArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            my $integer = $!jf_hashMap.get_1($objectArray[$index]);
            if ((!JR.same($resource, $objectArray[$index]))) {
                if ((!JR.same($value, $integer))) {
                    if (($value.intValue_0() == $integer.intValue_0())) {
                        return True;
                    }
                }
            }
        }
        }
        return False;
    }
    method setResources_1($resources is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Resource Loader: ').append_1(JR.getClass($resources).getName_0()).toString_0(), self, 'setResources');
        $!jf_resources = $resources;
    }
    method getResourceAsStream_1($resource is copy) {
        my $integer = $!jf_hashMap.get_1($resource);
        my $id = $integer.intValue_0();
        my $resources = ($!jf_resources);
        my $inputStream = $resources.openRawResource_1($id);
        if ((($inputStream).defined)) {
            return $inputStream;
        }
        return $inputStream;
    }
}


JR.register('org::allbinary::data::resource::ResourceUtil', org::allbinary::data::resource::ResourceUtil);

