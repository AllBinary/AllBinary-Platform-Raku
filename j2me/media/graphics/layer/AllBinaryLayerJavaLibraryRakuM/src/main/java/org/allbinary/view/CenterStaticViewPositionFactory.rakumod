# Generated Code Do Not Modify
# package org.allbinary.view
use v6.d;
need JR;
need java::lang::Object;
my $jci_CenterStaticViewPositionFactory;

class org::allbinary::view::CenterStaticViewPositionFactory is java::lang::Object {

    submethod TWEAK() { $jci_CenterStaticViewPositionFactory or org::allbinary::view::CenterStaticViewPositionFactory.jclinit; }

    method jclinit() {
        return if $jci_CenterStaticViewPositionFactory;
        $jci_CenterStaticViewPositionFactory = True;
    }

    method initFields_CenterStaticViewPositionFactory() {
        self;
    }
    method jinit_CenterStaticViewPositionFactory_0() {
        self.jinit_Object_0();
        self.initFields_CenterStaticViewPositionFactory();
        self;
    }
    method getInstance_1($z is copy) {
        my $displayInfoSingleton = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        return JR.c('org::allbinary::view::StaticViewPosition').new.jinit_StaticViewPosition_3((JR.shr($displayInfoSingleton.getLastWidth_0(), 1)), (JR.shr($displayInfoSingleton.getLastHeight_0(), 1)), $z);
    }
}


JR.register('org::allbinary::view::CenterStaticViewPositionFactory', org::allbinary::view::CenterStaticViewPositionFactory);

