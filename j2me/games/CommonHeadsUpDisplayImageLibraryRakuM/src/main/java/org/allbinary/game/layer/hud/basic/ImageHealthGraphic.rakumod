# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud.basic
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::hud::basic::HealthGraphic;
my $jci_ImageHealthGraphic;

class org::allbinary::game::layer::hud::basic::ImageHealthGraphic is org::allbinary::game::layer::hud::basic::HealthGraphic {
    has $.jf_image is rw = Any;

    submethod TWEAK() { $jci_ImageHealthGraphic or org::allbinary::game::layer::hud::basic::ImageHealthGraphic.jclinit; }

    method jclinit() {
        return if $jci_ImageHealthGraphic;
        $jci_ImageHealthGraphic = True;
        org::allbinary::game::layer::hud::basic::HealthGraphic.jclinit;
    }

    method initFields_ImageHealthGraphic() {
        self;
    }
    method jinit_ImageHealthGraphic_4($animationInterface is copy, $healthInterface is copy, $location is copy, $direction is copy) {
        self.jinit_HealthGraphic_4($animationInterface, $healthInterface, $location, $direction);
        self.initFields_ImageHealthGraphic();
        $!jf_image = JR.newArray(self.jf_healthInterface.getMaxHealth_0(), Any);
        my $imageCacheFactory = JR.c('org::allbinary::image::ImageCacheFactory').getInstance_0();
        {
            my $numOfHealth = 0;
            loop (; ($numOfHealth <= self.jf_max); JR.inc('INT', $numOfHealth, 1)) {
            $!jf_image[$numOfHealth] = $imageCacheFactory.get_3(self, JR.i32($numOfHealth + JR.i32(1 * 10)), 10);
        }
        }
        {
            my $numOfHealth = 0;
            loop (; ($numOfHealth <= self.jf_max); JR.inc('INT', $numOfHealth, 1)) {
            {
                my $index = 0;
                loop (; ($index < $numOfHealth); JR.inc('INT', $index, 1)) {
                self.jf_animationInterface.paint_3($!jf_image[$numOfHealth].getGraphics_0(), JR.i32($numOfHealth * 10), 0);
            }
            }
        }
        }
        self;
    }
    method paint_1($graphics is copy) {
        $graphics.drawImage_4($!jf_image[self.jf_max], self.jf_x, self.jf_y, JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT);
    }
}


JR.register('org::allbinary::game::layer::hud::basic::ImageHealthGraphic', org::allbinary::game::layer::hud::basic::ImageHealthGraphic);

