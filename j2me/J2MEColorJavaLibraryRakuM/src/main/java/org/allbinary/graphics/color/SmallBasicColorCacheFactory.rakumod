# Generated Code Do Not Modify
# package org.allbinary.graphics.color
use v6.d;
need JR;
need java::lang::Object;
my $jci_SmallBasicColorCacheFactory;
my $jsf_SmallBasicColorCacheFactory__instance = Any;

class org::allbinary::graphics::color::SmallBasicColorCacheFactory is java::lang::Object {
    has $.jf_SIZE is rw = 0;
    has $.jf_INDEX_TO_COLOR is rw = Any;
    has $.jf_BASIC_COLOR_ARRAY is rw = Any;
    has $.jf_colorIndex is rw = 0;

    submethod TWEAK() { $jci_SmallBasicColorCacheFactory or org::allbinary::graphics::color::SmallBasicColorCacheFactory.jclinit; }

    method jclinit() {
        return if $jci_SmallBasicColorCacheFactory;
        $jci_SmallBasicColorCacheFactory = True;
        $jsf_SmallBasicColorCacheFactory__instance = JR.c('org::allbinary::graphics::color::SmallBasicColorCacheFactory').new.jinit_SmallBasicColorCacheFactory_0();
    }
    method jsget_instance() is rw { $jci_SmallBasicColorCacheFactory or org::allbinary::graphics::color::SmallBasicColorCacheFactory.jclinit; $jsf_SmallBasicColorCacheFactory__instance }

    method initFields_SmallBasicColorCacheFactory() {
        $!jf_SIZE = 255;
        $!jf_INDEX_TO_COLOR = JR.newArray($!jf_SIZE, 0);
        $!jf_BASIC_COLOR_ARRAY = JR.newArray($!jf_SIZE, Any);
        $!jf_colorIndex = 0;
        self;
    }
    method getInstance_0() {
        $jci_SmallBasicColorCacheFactory or org::allbinary::graphics::color::SmallBasicColorCacheFactory.jclinit;
        return $jsf_SmallBasicColorCacheFactory__instance;
    }
    method jinit_SmallBasicColorCacheFactory_0() {
        self.jinit_Object_0();
        self.initFields_SmallBasicColorCacheFactory();
        self;
    }
    method add_1($basicDefaultColor is copy) {
        $!jf_BASIC_COLOR_ARRAY[$!jf_colorIndex] = $basicDefaultColor;
        $!jf_INDEX_TO_COLOR[$!jf_colorIndex] = $basicDefaultColor.intValue_0();
        JR.inc('INT', $!jf_colorIndex, 1);
    }
    method getAndOrCreate_1($colorAsInt is copy) {
        my $basicColor = Any;
        {
            my $index = 0;
            loop (; ($index < $!jf_SIZE); JR.inc('INT', $index, 1)) {
            if (($!jf_INDEX_TO_COLOR[$index] == $colorAsInt)) {
                return $!jf_BASIC_COLOR_ARRAY[$index];
            }
        }
        }
        my $ALPHA_MASK = JR.i32(0xFF000000);
        $basicColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().createInstanceAN_3(($colorAsInt +& $ALPHA_MASK), ($colorAsInt +& JR.i32(0x00FFFFFF)), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        self.add_1($basicColor);
        return $basicColor;
    }
}


JR.register('org::allbinary::graphics::color::SmallBasicColorCacheFactory', org::allbinary::graphics::color::SmallBasicColorCacheFactory);

