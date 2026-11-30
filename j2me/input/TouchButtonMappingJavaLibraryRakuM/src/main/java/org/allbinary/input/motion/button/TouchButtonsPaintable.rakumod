# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
my $jci_TouchButtonsPaintable;

class org::allbinary::input::motion::button::TouchButtonsPaintable is org::allbinary::graphics::paint::Paintable {
    has $.jf_foregroundBasicColor is rw = Any;
    has $.jf_foregroundColor is rw = 0;
    has $.jf_basicSetColorUtil is rw = Any;
    has $.jf_touchButtonFactory is rw = Any;

    submethod TWEAK() { $jci_TouchButtonsPaintable or org::allbinary::input::motion::button::TouchButtonsPaintable.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonsPaintable;
        $jci_TouchButtonsPaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_TouchButtonsPaintable() {
        $!jf_basicSetColorUtil = JR.c('org::allbinary::graphics::color::BasicColorSetUtil').getInstance_0();
        $!jf_touchButtonFactory = JR.c('org::allbinary::input::motion::button::TouchButtonFactory').getInstance_0();
        self;
    }
    method jinit_TouchButtonsPaintable_1($basicColor is copy) {
        self.jinit_Paintable_0();
        self.initFields_TouchButtonsPaintable();
        $!jf_foregroundBasicColor = $basicColor;
        $!jf_foregroundColor = $basicColor.intValue_0();
        self;
    }
    method paint_1($graphics is copy) {
        my $list = $!jf_touchButtonFactory.getList_0();
        $!jf_basicSetColorUtil.setBasicColorP3_3($graphics, $!jf_foregroundBasicColor, $!jf_foregroundColor);
        my $touchButton = Any;
        {
            my $index = $list.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $touchButton = $list.jf_objectArray[$index];
            $touchButton.paint_1($graphics);
        }
        }
        {
            my $index = $list.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $touchButton = $list.jf_objectArray[$index];
            $touchButton.paintHint_1($graphics);
        }
        }
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonsPaintable', org::allbinary::input::motion::button::TouchButtonsPaintable);

