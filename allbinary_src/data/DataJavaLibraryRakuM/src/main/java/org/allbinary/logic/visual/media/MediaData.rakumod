# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media
use v6.d;
need JR;
need java::lang::Object;
my $jci_MediaData;
my $jsf_MediaData__hashMap = Any;

class org::allbinary::logic::visual::media::MediaData is java::lang::Object {
    has $.jf_name is rw = Any;
    has $.jf_type is rw = Any;
    has $.jf_extension is rw = Any;

    submethod TWEAK() { $jci_MediaData or org::allbinary::logic::visual::media::MediaData.jclinit; }

    method jclinit() {
        return if $jci_MediaData;
        $jci_MediaData = True;
        $jsf_MediaData__hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
    }
    method jsget_hashMap() is rw { $jci_MediaData or org::allbinary::logic::visual::media::MediaData.jclinit; $jsf_MediaData__hashMap }

    method initFields_MediaData() {
        self;
    }
    method jinit_MediaData_1($a_Name is copy) {
        self.jinit_Object_0();
        self.initFields_MediaData();
        $!jf_name = $a_Name;
        $!jf_extension = (JR.s('.') ~ JR.s($!jf_name));
        $!jf_type = JR.c('org::allbinary::logic::visual::media::MediaTypeData').getInstance_0().jf_NOT_RESIZABLE_MEDIA;
        $jsf_MediaData__hashMap.put_2($a_Name, self);
        self;
    }
    method getName_0() {
        return $!jf_name;
    }
    method getType_0() {
        return $!jf_type;
    }
    method getExtension_0() {
        return $!jf_extension;
    }
    method isConvertableTo_1($mediaData is copy) {
        if (((JR.same(self, JR.c('org::allbinary::logic::visual::media::MediaDataFactory').getInstance_0().jf_GIF)) && (JR.same($mediaData, JR.c('org::allbinary::logic::visual::media::MediaDataFactory').getInstance_0().jf_JPG)))) {
            return True;
        }
        return False;
    }
    method toString_0() {
        return self.getName_0();
    }
    method get_1($a_Name is copy) {
        $jci_MediaData or org::allbinary::logic::visual::media::MediaData.jclinit;
        my $mediaData = $jsf_MediaData__hashMap.get_1($a_Name);
        if ((($mediaData).defined)) {
            return $mediaData;
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Such MediaData'));
        }
    }
    method getDefault_0() {
        $jci_MediaData or org::allbinary::logic::visual::media::MediaData.jclinit;
        return JR.c('org::allbinary::logic::visual::media::MediaDataFactory').getInstance_0().jf_JPG;
    }
    method toHashMap_0() {
        $jci_MediaData or org::allbinary::logic::visual::media::MediaData.jclinit;
        return $jsf_MediaData__hashMap;
    }
}


JR.register('org::allbinary::logic::visual::media::MediaData', org::allbinary::logic::visual::media::MediaData);

