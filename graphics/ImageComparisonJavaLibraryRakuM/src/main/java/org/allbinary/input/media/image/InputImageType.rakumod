# Generated Code Do Not Modify
# package org.allbinary.input.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputImageType;
my $jsf_InputImageType__hashMap = Any;
my $jsf_InputImageType__TYPE_VECTOR = Any;
my $jsf_InputImageType__CAPTURE = Any;
my $jsf_InputImageType__COMPARISON = Any;
my $jsf_InputImageType__MOTION = Any;

class org::allbinary::input::media::image::InputImageType is java::lang::Object {
    has $.jf_name is rw = Any;
    has $.jf_index is rw = 0;

    submethod TWEAK() { $jci_InputImageType or org::allbinary::input::media::image::InputImageType.jclinit; }

    method jclinit() {
        return if $jci_InputImageType;
        $jci_InputImageType = True;
        $jsf_InputImageType__hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $jsf_InputImageType__TYPE_VECTOR = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $jsf_InputImageType__CAPTURE = JR.c('org::allbinary::input::media::image::InputImageType').new.jinit_InputImageType_2('Capture', 0);
        $jsf_InputImageType__COMPARISON = JR.c('org::allbinary::input::media::image::InputImageType').new.jinit_InputImageType_2('Comparison', 1);
        $jsf_InputImageType__MOTION = JR.c('org::allbinary::input::media::image::InputImageType').new.jinit_InputImageType_2('Motion', 2);
    }
    method jsget_hashMap() is rw { $jci_InputImageType or org::allbinary::input::media::image::InputImageType.jclinit; $jsf_InputImageType__hashMap }
    method jsget_TYPE_VECTOR() is rw { $jci_InputImageType or org::allbinary::input::media::image::InputImageType.jclinit; $jsf_InputImageType__TYPE_VECTOR }
    method jsget_CAPTURE() is rw { $jci_InputImageType or org::allbinary::input::media::image::InputImageType.jclinit; $jsf_InputImageType__CAPTURE }
    method jsget_COMPARISON() is rw { $jci_InputImageType or org::allbinary::input::media::image::InputImageType.jclinit; $jsf_InputImageType__COMPARISON }
    method jsget_MOTION() is rw { $jci_InputImageType or org::allbinary::input::media::image::InputImageType.jclinit; $jsf_InputImageType__MOTION }

    method initFields_InputImageType() {
        self;
    }
    method jinit_InputImageType_2($name is copy, $index is copy) {
        self.jinit_Object_0();
        self.initFields_InputImageType();
        $!jf_name = $name;
        $!jf_index = $index;
        $jsf_InputImageType__TYPE_VECTOR.add_1(self);
        $jsf_InputImageType__hashMap.put_2(self.getName_0(), self);
        self;
    }
    method toString_0() {
        return (JR.s('ImageType: ') ~ JR.s(self.getName_0()));
    }
    method getName_0() {
        return $!jf_name;
    }
    method getInstance_1($imageTypeString is copy) {
        $jci_InputImageType or org::allbinary::input::media::image::InputImageType.jclinit;
        return $jsf_InputImageType__hashMap.get_1($imageTypeString);
    }
    method getAllAsVector_0() {
        $jci_InputImageType or org::allbinary::input::media::image::InputImageType.jclinit;
        return $jsf_InputImageType__TYPE_VECTOR;
    }
    method getIndex_0() {
        return $!jf_index;
    }
}


JR.register('org::allbinary::input::media::image::InputImageType', org::allbinary::input::media::image::InputImageType);

