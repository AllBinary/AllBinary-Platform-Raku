# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
my $jci_GeographicMapCellPositionBaseFactory;

class org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory is java::lang::Object {

    submethod TWEAK() { $jci_GeographicMapCellPositionBaseFactory or org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory.jclinit; }

    method jclinit() {
        return if $jci_GeographicMapCellPositionBaseFactory;
        $jci_GeographicMapCellPositionBaseFactory = True;
    }

    method initFields_GeographicMapCellPositionBaseFactory() {
        self;
    }

    method jinit_GeographicMapCellPositionBaseFactory_0() {
        self.jinit_Object_0();
        self.initFields_GeographicMapCellPositionBaseFactory();
        self;
    }
    method getInstance_1($geographicMapInterface is copy) {
        return JR.c('org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory').new.jinit_BasicGeographicMapCellPositionFactory_1($geographicMapInterface);
    }
}


JR.register('org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory', org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory);

