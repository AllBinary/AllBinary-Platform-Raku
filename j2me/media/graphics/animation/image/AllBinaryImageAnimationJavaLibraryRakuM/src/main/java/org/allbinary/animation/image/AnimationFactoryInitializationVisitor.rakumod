# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_AnimationFactoryInitializationVisitor;

class org::allbinary::animation::image::AnimationFactoryInitializationVisitor is java::lang::Object {
    has $.jf_width is rw = 0;
    has $.jf_height is rw = 0;
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;
    has $.jf_originalDx is rw = 0;
    has $.jf_originalDy is rw = 0;

    submethod TWEAK() { $jci_AnimationFactoryInitializationVisitor or org::allbinary::animation::image::AnimationFactoryInitializationVisitor.jclinit; }

    method jclinit() {
        return if $jci_AnimationFactoryInitializationVisitor;
        $jci_AnimationFactoryInitializationVisitor = True;
    }

    method initFields_AnimationFactoryInitializationVisitor() {
        self;
    }

    method jinit_AnimationFactoryInitializationVisitor_0() {
        self.jinit_Object_0();
        self.initFields_AnimationFactoryInitializationVisitor();
        self;
    }
    method visit_0() {
    }
    method toString_0() {
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        my $commonLabels = JR.c('org::allbinary::string::CommonLabels').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.c('org::allbinary::math::PositionStrings').getInstance_0().jf_DX_LABEL).appendfloat_1(JR.f32($!jf_dx));
        $stringBuffer.append_1(JR.c('org::allbinary::math::PositionStrings').getInstance_0().jf_DY_LABEL).appendfloat_1(JR.f32($!jf_dy));
        $stringBuffer.append_1($commonLabels.jf_WIDTH_LABEL);
        $stringBuffer.appendint_1($!jf_width);
        $stringBuffer.append_1($commonSeps.jf_SPACE);
        $stringBuffer.append_1($commonLabels.jf_HEIGHT_LABEL);
        $stringBuffer.appendint_1($!jf_height);
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::animation::image::AnimationFactoryInitializationVisitor', org::allbinary::animation::image::AnimationFactoryInitializationVisitor);

