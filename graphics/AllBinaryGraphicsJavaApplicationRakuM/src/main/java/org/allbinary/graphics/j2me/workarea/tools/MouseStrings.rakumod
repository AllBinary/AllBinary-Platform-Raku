# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
use v6.d;
need JR;
need java::lang::Object;
my $jci_MouseStrings;
my $jsf_MouseStrings__instance = Any;

class org::allbinary::graphics::j2me::workarea::tools::MouseStrings is java::lang::Object {
    has $.jf_MOUSE_PRESSED is rw = Any;
    has $.jf_MOUSE_RELEASED is rw = Any;
    has $.jf_MOUSE_CLICKED is rw = Any;
    has $.jf_MOUSE_DRAGGED is rw = Any;
    has $.jf_MOUSE_MOVED is rw = Any;
    has $.jf_MOUSE_PRESSED_LABEL is rw = Any;
    has $.jf_MOUSE_RELEASED_LABEL is rw = Any;
    has $.jf_MOUSE_CLICKED_LABEL is rw = Any;
    has $.jf_MOUSE_DRAGGED_LABEL is rw = Any;
    has $.jf_MOUSE_MOVED_LABEL is rw = Any;

    submethod TWEAK() { $jci_MouseStrings or org::allbinary::graphics::j2me::workarea::tools::MouseStrings.jclinit; }

    method jclinit() {
        return if $jci_MouseStrings;
        $jci_MouseStrings = True;
        $jsf_MouseStrings__instance = JR.c('org::allbinary::graphics::j2me::workarea::tools::MouseStrings').new.jinit_MouseStrings_0();
    }
    method jsget_instance() is rw { $jci_MouseStrings or org::allbinary::graphics::j2me::workarea::tools::MouseStrings.jclinit; $jsf_MouseStrings__instance }

    method initFields_MouseStrings() {
        $!jf_MOUSE_PRESSED = 'mousePressed';
        $!jf_MOUSE_RELEASED = 'mouseReleased';
        $!jf_MOUSE_CLICKED = 'mouseClicked';
        $!jf_MOUSE_DRAGGED = 'mouseDragged';
        $!jf_MOUSE_MOVED = 'mouseMoved';
        $!jf_MOUSE_PRESSED_LABEL = (JR.s('MousePressed') ~ JR.s(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COLON_SEP));
        $!jf_MOUSE_RELEASED_LABEL = (JR.s('MouseReleased') ~ JR.s(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COLON_SEP));
        $!jf_MOUSE_CLICKED_LABEL = (JR.s('MouseClicked') ~ JR.s(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COLON_SEP));
        $!jf_MOUSE_DRAGGED_LABEL = (JR.s('MouseDragged') ~ JR.s(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COLON_SEP));
        $!jf_MOUSE_MOVED_LABEL = (JR.s('MouseMoved') ~ JR.s(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COLON_SEP));
        self;
    }

    method jinit_MouseStrings_0() {
        self.jinit_Object_0();
        self.initFields_MouseStrings();
        self;
    }
    method getInstance_0() {
        $jci_MouseStrings or org::allbinary::graphics::j2me::workarea::tools::MouseStrings.jclinit;
        return $jsf_MouseStrings__instance;
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::tools::MouseStrings', org::allbinary::graphics::j2me::workarea::tools::MouseStrings);

