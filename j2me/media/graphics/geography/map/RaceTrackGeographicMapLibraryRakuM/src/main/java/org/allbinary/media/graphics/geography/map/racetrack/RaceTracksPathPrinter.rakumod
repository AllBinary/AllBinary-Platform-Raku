# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
my $jci_RaceTracksPathPrinter;

class org::allbinary::media::graphics::geography::map::racetrack::RaceTracksPathPrinter is java::lang::Object {

    submethod TWEAK() { $jci_RaceTracksPathPrinter or org::allbinary::media::graphics::geography::map::racetrack::RaceTracksPathPrinter.jclinit; }

    method jclinit() {
        return if $jci_RaceTracksPathPrinter;
        $jci_RaceTracksPathPrinter = True;
    }

    method initFields_RaceTracksPathPrinter() {
        self;
    }

    method jinit_RaceTracksPathPrinter_0() {
        self.jinit_Object_0();
        self.initFields_RaceTracksPathPrinter();
        self;
    }
    method printPath_1($list is copy) {
        my $size = $list.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $anyType = $list.get_1($index);
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('pathList.add(cellPositionFactory.getInstance').append_1($anyType.toString_0()).append_1(');').toString_0(), self, 'printPath');
        }
        }
    }
    method printPaths_1($list is copy) {
        my $size = $list.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            JR.c('java::lang::System').jsget_out.println_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(' Path ').appendint_1($index).append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_COLON_SEP).toString_0());
            self.printPath_1($list.get_1($index));
        }
        }
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::RaceTracksPathPrinter', org::allbinary::media::graphics::geography::map::racetrack::RaceTracksPathPrinter);

