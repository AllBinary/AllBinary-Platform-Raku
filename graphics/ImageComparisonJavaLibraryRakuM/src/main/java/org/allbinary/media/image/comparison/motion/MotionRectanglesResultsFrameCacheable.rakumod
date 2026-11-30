# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::CacheableInterface;
my $jci_MotionRectanglesResultsFrameCacheable;

class org::allbinary::media::image::comparison::motion::MotionRectanglesResultsFrameCacheable is java::lang::Object does org::allbinary::logic::util::cache::CacheableInterface {
    has $.jf_motionRectangles is rw = Any;
    has $.jf_frame is rw = Any;

    submethod TWEAK() { $jci_MotionRectanglesResultsFrameCacheable or org::allbinary::media::image::comparison::motion::MotionRectanglesResultsFrameCacheable.jclinit; }

    method jclinit() {
        return if $jci_MotionRectanglesResultsFrameCacheable;
        $jci_MotionRectanglesResultsFrameCacheable = True;
    }

    method initFields_MotionRectanglesResultsFrameCacheable() {
        self;
    }
    method jinit_MotionRectanglesResultsFrameCacheable_2($motionRectangles is copy, $frame is copy) {
        self.jinit_Object_0();
        self.initFields_MotionRectanglesResultsFrameCacheable();
        $!jf_frame = $frame;
        self.setMotionRectangles_1($motionRectangles);
        self;
    }
    method getKey_0() {
        return $!jf_frame;
    }
    method getMotionRectangles_0() {
        return $!jf_motionRectangles;
    }
    method setMotionRectangles_1($motionRectangles is copy) {
        $!jf_motionRectangles = $motionRectangles;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.getClass(self).getName_0());
        $stringBuffer.append_1(' Frame: ');
        $stringBuffer.append_1(self.getKey_0().toString_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::media::image::comparison::motion::MotionRectanglesResultsFrameCacheable', org::allbinary::media::image::comparison::motion::MotionRectanglesResultsFrameCacheable);

