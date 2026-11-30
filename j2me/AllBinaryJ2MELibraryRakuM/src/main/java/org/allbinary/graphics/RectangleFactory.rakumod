# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_RectangleFactory;
my $jsf_RectangleFactory__SINGLETON = Any;
my $jsf_RectangleFactory__ARRAY_OF_ARRAYS = Any;

class org::allbinary::graphics::RectangleFactory is java::lang::Object {

    submethod TWEAK() { $jci_RectangleFactory or org::allbinary::graphics::RectangleFactory.jclinit; }

    method jclinit() {
        return if $jci_RectangleFactory;
        $jci_RectangleFactory = True;
        $jsf_RectangleFactory__SINGLETON = JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3(JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO, 0, 0);
        $jsf_RectangleFactory__ARRAY_OF_ARRAYS = JR.newArray2(0, 0, Any);
    }
    method jsget_SINGLETON() is rw { $jci_RectangleFactory or org::allbinary::graphics::RectangleFactory.jclinit; $jsf_RectangleFactory__SINGLETON }
    method jsget_ARRAY_OF_ARRAYS() is rw { $jci_RectangleFactory or org::allbinary::graphics::RectangleFactory.jclinit; $jsf_RectangleFactory__ARRAY_OF_ARRAYS }

    method initFields_RectangleFactory() {
        self;
    }

    method jinit_RectangleFactory_0() {
        self.jinit_Object_0();
        self.initFields_RectangleFactory();
        self;
    }
}


JR.register('org::allbinary::graphics::RectangleFactory', org::allbinary::graphics::RectangleFactory);

