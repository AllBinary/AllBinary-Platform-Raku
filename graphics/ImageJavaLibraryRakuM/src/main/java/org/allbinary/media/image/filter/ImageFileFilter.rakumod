# Generated Code Do Not Modify
# package org.allbinary.media.image.filter
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::filechooser::FileFilter;
my $jci_ImageFileFilter;

class org::allbinary::media::image::filter::ImageFileFilter is javax::swing::filechooser::FileFilter {

    submethod TWEAK() { $jci_ImageFileFilter or org::allbinary::media::image::filter::ImageFileFilter.jclinit; }

    method jclinit() {
        return if $jci_ImageFileFilter;
        $jci_ImageFileFilter = True;
        javax::swing::filechooser::FileFilter.jclinit;
    }

    method initFields_ImageFileFilter() {
        self;
    }

    method jinit_ImageFileFilter_0() {
        self.jinit_FileFilter_0();
        self.initFields_ImageFileFilter();
        self;
    }
    method accept_1($f is copy) {
        if ($f.isDirectory_0()) {
            return True;
        }
        my $s = $f.getName_0();
        my $i = $s.lastIndexOf_1(46);
        if ((($i > 0) && ($i < JR.i32($s.length_0() - 1)))) {
            my $ext = $s.substring_1(JR.i32($i + 1)).toLowerCase_0();
            if (($ext.equals_1('jpg') || $ext.equals_1('jpeg'))) {
                return True;
            }
        }
        return False;
    }
    method getDescription_0() {
        return 'Accepts .jpg and .jpeg files';
    }
}


JR.register('org::allbinary::media::image::filter::ImageFileFilter', org::allbinary::media::image::filter::ImageFileFilter);

