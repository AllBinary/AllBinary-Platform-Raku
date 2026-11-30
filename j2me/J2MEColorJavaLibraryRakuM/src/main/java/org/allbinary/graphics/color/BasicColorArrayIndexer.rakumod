# Generated Code Do Not Modify
# package org.allbinary.graphics.color
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicColorArrayIndexer;

class org::allbinary::graphics::color::BasicColorArrayIndexer is java::lang::Object {
    has $.jf_basicColorArray is rw = Any;
    has $.jf_circularIndexUtil is rw = Any;

    submethod TWEAK() { $jci_BasicColorArrayIndexer or org::allbinary::graphics::color::BasicColorArrayIndexer.jclinit; }

    method jclinit() {
        return if $jci_BasicColorArrayIndexer;
        $jci_BasicColorArrayIndexer = True;
    }

    method initFields_BasicColorArrayIndexer() {
        self;
    }
    method jinit_BasicColorArrayIndexer_1($basicColorArray is copy) {
        self.jinit_Object_0();
        self.initFields_BasicColorArrayIndexer();
        $!jf_basicColorArray = $basicColorArray;
        $!jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1($!jf_basicColorArray.elems);
        self;
    }
    method next_0() {
        $!jf_circularIndexUtil.next_0();
    }
    method get_0() {
        return $!jf_basicColorArray[$!jf_circularIndexUtil.getIndex_0()];
    }
    method getBasicColorArray_0() {
        return $!jf_basicColorArray;
    }
}


JR.register('org::allbinary::graphics::color::BasicColorArrayIndexer', org::allbinary::graphics::color::BasicColorArrayIndexer);

