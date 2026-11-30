# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
my $jci_ShapeTypeFactory;
my $jsf_ShapeTypeFactory__instance = Any;

class org::allbinary::animation::ShapeTypeFactory is java::lang::Object {
    has $.jf_KEY_LINE is rw = Any;
    has $.jf_KEY_CIRCLE is rw = Any;
    has $.jf_KEY_RECTANGLE is rw = Any;
    has $.jf_KEY_RECT is rw = Any;
    has $.jf_LINE is rw = Any;
    has $.jf_CIRCLE is rw = Any;
    has $.jf_RECTANGLE is rw = Any;

    submethod TWEAK() { $jci_ShapeTypeFactory or org::allbinary::animation::ShapeTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_ShapeTypeFactory;
        $jci_ShapeTypeFactory = True;
        $jsf_ShapeTypeFactory__instance = JR.c('org::allbinary::animation::ShapeTypeFactory').new.jinit_ShapeTypeFactory_0();
    }
    method jsget_instance() is rw { $jci_ShapeTypeFactory or org::allbinary::animation::ShapeTypeFactory.jclinit; $jsf_ShapeTypeFactory__instance }

    method initFields_ShapeTypeFactory() {
        $!jf_KEY_LINE = 'line';
        $!jf_KEY_CIRCLE = 'circle';
        $!jf_KEY_RECTANGLE = 'rectangle';
        $!jf_KEY_RECT = 'rect';
        self;
    }
    method getInstance_0() {
        $jci_ShapeTypeFactory or org::allbinary::animation::ShapeTypeFactory.jclinit;
        return $jsf_ShapeTypeFactory__instance;
    }
    method jinit_ShapeTypeFactory_0() {
        self.jinit_Object_0();
        self.initFields_ShapeTypeFactory();
        $!jf_LINE = JR.c('org::allbinary::animation::ShapeType').new.jinit_ShapeType_1($!jf_KEY_LINE);
        $!jf_CIRCLE = JR.c('org::allbinary::animation::ShapeType').new.jinit_ShapeType_1($!jf_KEY_CIRCLE);
        $!jf_RECTANGLE = JR.c('org::allbinary::animation::ShapeType').new.jinit_ShapeType_1($!jf_KEY_RECTANGLE);
        self;
    }
}


JR.register('org::allbinary::animation::ShapeTypeFactory', org::allbinary::animation::ShapeTypeFactory);

