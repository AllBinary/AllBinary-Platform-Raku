# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::InitUpdatePaintable;
my $jci_OverlayPaintable;

class org::allbinary::game::displayable::canvas::OverlayPaintable is org::allbinary::graphics::paint::InitUpdatePaintable {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_OverlayPaintable or org::allbinary::game::displayable::canvas::OverlayPaintable.jclinit; }

    method jclinit() {
        return if $jci_OverlayPaintable;
        $jci_OverlayPaintable = True;
        org::allbinary::graphics::paint::InitUpdatePaintable.jclinit;
    }

    method initFields_OverlayPaintable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_OverlayPaintable_0() {
        self.jinit_InitUpdatePaintable_0();
        self.initFields_OverlayPaintable();
        self;
    }
    method update_0() {
        {
            CATCH { default {
                my $jcaughtN68614 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68614, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68614;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_UPDATE, $e);
                } else {
                    JR.throw($jcaughtN68614);
                }
            } }
        }
    }
    method paint_1($graphics is copy) {
    }
}


JR.register('org::allbinary::game::displayable::canvas::OverlayPaintable', org::allbinary::game::displayable::canvas::OverlayPaintable);

