# Generated Code Do Not Modify
# package org.allbinary.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageCacheBase;

class org::allbinary::image::ImageCacheBase is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_imageFactory is rw = Any;
    has $.jf_hashtable is rw = Any;
    has $.jf_SIZE is rw = 0;
    has $.jf_widths is rw = Any;
    has $.jf_heights is rw = Any;
    has $.jf_listOfList is rw = Any;
    has $.jf_availableListOfList is rw = Any;
    has $.jf_volume is rw = 0;
    has $.jf_nextIndex is rw = 0;

    submethod TWEAK() { $jci_ImageCacheBase or org::allbinary::image::ImageCacheBase.jclinit; }

    method jclinit() {
        return if $jci_ImageCacheBase;
        $jci_ImageCacheBase = True;
    }

    method initFields_ImageCacheBase() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_imageFactory = JR.c('org::allbinary::image::ImageFactory').getInstance_0();
        $!jf_hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        $!jf_SIZE = 128;
        $!jf_widths = JR.newArray($!jf_SIZE, 0);
        $!jf_heights = JR.newArray($!jf_SIZE, 0);
        $!jf_listOfList = JR.newArray($!jf_SIZE, Any);
        $!jf_availableListOfList = JR.newArray($!jf_SIZE, Any);
        $!jf_volume = 0;
        $!jf_nextIndex = 0;
        self;
    }
    method jinit_ImageCacheBase_0() {
        self.jinit_Object_0();
        self.initFields_ImageCacheBase();
        {
            my $index = JR.i32($!jf_listOfList.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $!jf_listOfList[$index] = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        }
        }
        {
            my $index = JR.i32($!jf_availableListOfList.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $!jf_availableListOfList[$index] = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        }
        }
        self;
    }
    method getImage_1($resourceId is copy) {
        my $imageCanBeNull = $!jf_hashtable.get_1($resourceId);
        if ((!($imageCanBeNull).defined)) {
            return JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE;
        }
        return $imageCanBeNull;
    }
    method releaseAll_0() {
        {
            my $index = JR.i32($!jf_listOfList.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $!jf_availableListOfList[$index].clear_0();
            $!jf_availableListOfList[$index].addAllList_1($!jf_listOfList[$index]);
        }
        }
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('ImageCache: ').append_1(self.toString_0()).toString_0(), self, 'releaseAll');
    }
    method getIndexWH_2($width is copy, $height is copy) {
        my $foundIndex = JR.i32(-1);
        my $size = $!jf_widths.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            if ((($!jf_widths[$index] == $width) && ($!jf_heights[$index] == $height))) {
                $foundIndex = $index;
                return $foundIndex;
            }
        }
        }
        return $foundIndex;
    }
    method getFromAvailable_3($foundIndex is copy, $width is copy, $height is copy) {
        if (($foundIndex != JR.i32(-1))) {
            if (($!jf_availableListOfList[$foundIndex].size_0() > 0)) {
                my $list = $!jf_availableListOfList[$foundIndex];
                return $list.removeAt_1(JR.i32($list.size_0() - 1));
            }
        }
        return JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE;
    }
    method get_3($caller is copy, $width is copy, $height is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getWithKey_1($key is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method createImage_3($caller is copy, $width is copy, $height is copy) {
        return $!jf_imageFactory.createImage_3($caller, $width, $height);
    }
    method createImageFromInputStream_2($key is copy, $inputStream is copy) {
        return $!jf_imageFactory.createImageFromInputStream_2($key, $inputStream);
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        {
            my $index = JR.i32($!jf_nextIndex - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $width = $!jf_widths[$index];
            my $height = $!jf_heights[$index];
            my $total = $!jf_listOfList[$index].size_0();
            my $totalAvailable = $!jf_availableListOfList[$index].size_0();
            $stringBuffer.append_1(' w: ');
            $stringBuffer.appendint_1($width);
            $stringBuffer.append_1(' h: ');
            $stringBuffer.appendint_1($height);
            $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
            $stringBuffer.append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_TOTAL_LABEL);
            $stringBuffer.appendint_1($total);
            $stringBuffer.append_1(' available: ');
            $stringBuffer.appendint_1($totalAvailable);
        }
        }
        return $stringBuffer.toString_0();
    }
    method getHashtableP_0() {
        return $!jf_hashtable;
    }
    method init_1($image is copy) {
    }
    method initProgress_0() {
    }
}


JR.register('org::allbinary::image::ImageCacheBase', org::allbinary::image::ImageCacheBase);

