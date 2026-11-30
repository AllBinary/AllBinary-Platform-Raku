# Generated Code Do Not Modify
# package org.allbinary.emulator.device
use v6.d;
need JR;
need java::lang::Object;
my $jci_TrueTypeFontUtilBase;

class org::allbinary::emulator::device::TrueTypeFontUtilBase is java::lang::Object {
    has $.jf_shortPattern is rw = Any;
    has $.jf_patternAsBytes is rw = Any;
    has $.jf_pattern is rw = Any;
    has $.jf_charArray is rw = Any;
    has $.jf__characterWidth is rw = Any;
    has $.jf_characterArray is rw = Any;
    has $.jf_size is rw = 0;
    has $.jf_lastCapIndex is rw = 0;
    has $.jf_currentFont is rw = Any;
    has $.jf_scale is rw = 0;
    has $.jf_CELLS_PER_ROW is rw = 0;
    has $.jf_fontSize is rw = 0;
    has $.jf_baseCharWidth is rw = 0;
    has $.jf_cellSize is rw = 0;
    has $.jf_textureSize is rw = 0;
    has $.jf_actualCellsPerRow is rw = 0;

    submethod TWEAK() { $jci_TrueTypeFontUtilBase or org::allbinary::emulator::device::TrueTypeFontUtilBase.jclinit; }

    method jclinit() {
        return if $jci_TrueTypeFontUtilBase;
        $jci_TrueTypeFontUtilBase = True;
    }

    method initFields_TrueTypeFontUtilBase() {
        $!jf_patternAsBytes = [32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 32, 32, 32, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 32, 32, 32, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 32, 32, 32, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 32, 32, 32, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 32, 32, 32, 33, 36, 37, 96, JR.i8(JR.i32(-62)), JR.i8(JR.i32(-84)), JR.i8(JR.i32(-62)), JR.i8(JR.i32(-84)), 34, JR.i8(JR.i32(-62)), JR.i8(JR.i32(-93)), JR.i8(JR.i32(-62)), JR.i8(JR.i32(-93)), 94, 38, 42, 40, 32, 32, 32, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 32, 32, 32, 64, 126, 44, 47, 60, 62, 92, 124, JR.i8(JR.i32(-62)), JR.i8(JR.i32(-82)), JR.i8(JR.i32(-62)), JR.i8(JR.i32(-82)), JR.i8(JR.i32(-62)), JR.i8(JR.i32(-87)), JR.i8(JR.i32(-62)), JR.i8(JR.i32(-87)),];
        $!jf_pattern = JR.newString($!jf_patternAsBytes);
        $!jf_charArray = [JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x6f), JR.i32(0x50), JR.i32(0x56), JR.i32(0x6b), JR.i32(0x51), JR.i32(0x52), JR.i32(0x5a), JR.i32(0x6a), JR.i32(0x5c), JR.i32(0x60), JR.i32(0x5b), JR.i32(0x62), JR.i32(0x72), JR.i32(0x63), JR.i32(0x4b), JR.i32(0x73), JR.i32(0x1), JR.i32(0x2), JR.i32(0x3), JR.i32(0x4), JR.i32(0x5), JR.i32(0x6), JR.i32(0x7), JR.i32(0x8), JR.i32(0x9), JR.i32(0xa), JR.i32(0x6c), JR.i32(0x69), JR.i32(0x74), JR.i32(0x64), JR.i32(0x75), JR.i32(0x4c), JR.i32(0x70), JR.i32(0xb), JR.i32(0xc), JR.i32(0x10), JR.i32(0x11), JR.i32(0x12), JR.i32(0x13), JR.i32(0x14), JR.i32(0x15), JR.i32(0x16), JR.i32(0x17), JR.i32(0x18), JR.i32(0x19), JR.i32(0x1a), JR.i32(0x1b), JR.i32(0x1c), JR.i32(0x20), JR.i32(0x21), JR.i32(0x22), JR.i32(0x23), JR.i32(0x24), JR.i32(0x25), JR.i32(0x26), JR.i32(0x27), JR.i32(0x28), JR.i32(0x29), JR.i32(0x2a), JR.i32(0x65), JR.i32(0x76), JR.i32(0x66), JR.i32(0x59), JR.i32(0x61), JR.i32(0x53), JR.i32(0x2b), JR.i32(0x2c), JR.i32(0x30), JR.i32(0x31), JR.i32(0x32), JR.i32(0x33), JR.i32(0x34), JR.i32(0x35), JR.i32(0x36), JR.i32(0x37), JR.i32(0x38), JR.i32(0x39), JR.i32(0x3a), JR.i32(0x3b), JR.i32(0x3c), JR.i32(0x40), JR.i32(0x41), JR.i32(0x42), JR.i32(0x43), JR.i32(0x44), JR.i32(0x45), JR.i32(0x46), JR.i32(0x47), JR.i32(0x48), JR.i32(0x49), JR.i32(0x4a), JR.i32(0x67), JR.i32(0x77), JR.i32(0x68), JR.i32(0x71), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x58), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x7b), JR.i32(0x0), JR.i32(0x0), JR.i32(0x55), JR.i32(0x0), JR.i32(0x79), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0), JR.i32(0x0),];
        $!jf__characterWidth = JR.newArray($!jf_pattern.length_0(), 0);
        $!jf_characterArray = JR.newArray(1, 0);
        $!jf_size = $!jf_pattern.length_0();
        $!jf_lastCapIndex = $!jf_pattern.indexOf_1(90);
        $!jf_currentFont = JR.c('javax::microedition::lcdui::Font').getDefaultFont_0();
        self;
    }
    method jinit_TrueTypeFontUtilBase_1($scale is copy) {
        self.jinit_Object_0();
        self.initFields_TrueTypeFontUtilBase();
        my $shortPattern = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        if (JR.c('org::allbinary::AvianUtil').isAvian_0()) {
            my $shortPatterAsByteArray = [32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, JR.i8(JR.i32(-62)), JR.i8(JR.i32(-84)), JR.i8(JR.i32(-62)), JR.i8(JR.i32(-84)), 34, JR.i8(JR.i32(-62)), JR.i8(JR.i32(-93)), JR.i8(JR.i32(-62)), JR.i8(JR.i32(-93)), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, JR.i8(JR.i32(-62)), JR.i8(JR.i32(-82)), JR.i8(JR.i32(-62)), JR.i8(JR.i32(-82)), JR.i8(JR.i32(-62)), JR.i8(JR.i32(-87)), JR.i8(JR.i32(-62)), JR.i8(JR.i32(-87)),];
            $shortPattern = JR.newString($shortPatterAsByteArray);
        } else {
            my $shortPatterAsByteArray = [32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, JR.i8(JR.i32(-62)), JR.i8(JR.i32(-84)), 34, JR.i8(JR.i32(-62)), JR.i8(JR.i32(-93)), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, JR.i8(JR.i32(-62)), JR.i8(JR.i32(-82)), JR.i8(JR.i32(-62)), JR.i8(JR.i32(-87)),];
            $shortPattern = JR.newString($shortPatterAsByteArray);
        }
        $!jf_shortPattern = $shortPattern;
        $!jf_scale = $scale;
        $!jf_CELLS_PER_ROW = 16;
        $!jf_fontSize = JR.i32((JR.i32(20 + 6)) * $!jf_scale);
        $!jf_baseCharWidth = JR.i32($!jf_fontSize + (JR.i32(6 * $!jf_scale)));
        $!jf_cellSize = JR.i32($!jf_fontSize + (JR.i32(6 * $!jf_scale)));
        $!jf_textureSize = self.getAsTextureSize_1(JR.i32($!jf_CELLS_PER_ROW * $!jf_cellSize));
        $!jf_actualCellsPerRow = JR.idiv($!jf_textureSize, $!jf_cellSize);
        self;
    }
    method getAsTextureSize_1($textureSize is copy) {
        if (($textureSize <= 64)) {
            $textureSize = 64;
        } elsif (($textureSize <= 128)) {
            $textureSize = 128;
        } elsif (($textureSize <= 256)) {
            $textureSize = 256;
        } elsif (($textureSize <= 512)) {
            $textureSize = 512;
        } elsif (($textureSize <= 1024)) {
            $textureSize = 1024;
        }
        return $textureSize;
    }
    method getCellSize_1($cellSize is copy) {
        if (($cellSize <= 16)) {
            $cellSize = 16;
        } elsif (($cellSize <= 32)) {
            $cellSize = 32;
        } elsif (($cellSize <= 64)) {
            $cellSize = 64;
        } elsif (($cellSize <= 128)) {
            $cellSize = 128;
        } elsif (($cellSize <= 256)) {
            $cellSize = 256;
        }
        return $cellSize;
    }
    method getYOffset_0() {
        return (JR.i32((JR.i32($!jf_scale - 1)) * $!jf_cellSize));
    }
}


JR.register('org::allbinary::emulator::device::TrueTypeFontUtilBase', org::allbinary::emulator::device::TrueTypeFontUtilBase);

