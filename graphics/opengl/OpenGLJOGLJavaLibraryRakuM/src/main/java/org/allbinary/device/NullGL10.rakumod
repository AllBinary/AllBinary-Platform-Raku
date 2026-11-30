# Generated Code Do Not Modify
# package org.allbinary.device
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::khronos::opengles::GL10;
my $jci_NullGL10;
my $jsf_NullGL10__NULL_GL10 = Any;

class org::allbinary::device::NullGL10 is java::lang::Object does javax::microedition::khronos::opengles::GL10 {

    submethod TWEAK() { $jci_NullGL10 or org::allbinary::device::NullGL10.jclinit; }

    method jclinit() {
        return if $jci_NullGL10;
        $jci_NullGL10 = True;
        $jsf_NullGL10__NULL_GL10 = JR.c('org::allbinary::device::NullGL10').new.jinit_NullGL10_0();
    }
    method jsget_NULL_GL10() is rw { $jci_NullGL10 or org::allbinary::device::NullGL10.jclinit; $jsf_NullGL10__NULL_GL10 }

    method initFields_NullGL10() {
        self;
    }

    method jinit_NullGL10_0() {
        self.jinit_Object_0();
        self.initFields_NullGL10();
        self;
    }
    method glActiveTexture_1($texture is copy) {
        return;
    }
    method glAlphaFunc_2($func is copy, $ref is copy) {
        return;
    }
    method glBindTexture_2($target is copy, $texture is copy) {
        return;
    }
    method glBlendFunc_2($sfactor is copy, $dfactor is copy) {
        return;
    }
    method glClear_1($mask is copy) {
        return;
    }
    method glClearColor_4($red is copy, $green is copy, $blue is copy, $alpha is copy) {
        return;
    }
    method glClearDepthf_1($depth is copy) {
        return;
    }
    method glClearStencil_1($s is copy) {
        return;
    }
    method glClientActiveTexture_1($texture is copy) {
        return;
    }
    method glColor4f_4($red is copy, $green is copy, $blue is copy, $alpha is copy) {
        return;
    }
    method glColorMask_4($red is copy, $green is copy, $blue is copy, $alpha is copy) {
        return;
    }
    method glColorPointer_4($size is copy, $type is copy, $stride is copy, $pointer is copy) {
        return;
    }
    method glCompressedTexImage2D_8($target is copy, $level is copy, $internalformat is copy, $width is copy, $height is copy, $border is copy, $imageSize is copy, $data is copy) {
        return;
    }
    method glCompressedTexSubImage2D_9($target is copy, $level is copy, $xoffset is copy, $yoffset is copy, $width is copy, $height is copy, $format is copy, $imageSize is copy, $data is copy) {
        return;
    }
    method glCopyTexImage2D_8($target is copy, $level is copy, $internalformat is copy, $x is copy, $y is copy, $width is copy, $height is copy, $border is copy) {
        return;
    }
    method glCopyTexSubImage2D_8($target is copy, $level is copy, $xoffset is copy, $yoffset is copy, $x is copy, $y is copy, $width is copy, $height is copy) {
        return;
    }
    method glCullFace_1($mode is copy) {
        return;
    }
    method glDeleteTextures_3($n is copy, $textures is copy, $offset is copy) {
        return;
    }
    method glDeleteTextures_2($n is copy, $textures is copy) {
        return;
    }
    method glDepthFunc_1($func is copy) {
        return;
    }
    method glDepthMask_1($flag is copy) {
        return;
    }
    method glDepthRangef_2($zNear is copy, $zFar is copy) {
        return;
    }
    method glDisable_1($cap is copy) {
        return;
    }
    method glDisableClientState_1($array is copy) {
        return;
    }
    method glDrawArrays_3($mode is copy, $first is copy, $count is copy) {
        return;
    }
    method glDrawElements_4($mode is copy, $count is copy, $type is copy, $indices is copy) {
        return;
    }
    method glEnable_1($cap is copy) {
        return;
    }
    method glEnableClientState_1($array is copy) {
        return;
    }
    method glFinish_0() {
        return;
    }
    method glFlush_0() {
        return;
    }
    method glFogf_2($pname is copy, $param is copy) {
        return;
    }
    method glFogfv_3($pname is copy, $params is copy, $offset is copy) {
        return;
    }
    method glFogfv_2($pname is copy, $params is copy) {
        return;
    }
    method glFrontFace_1($mode is copy) {
        return;
    }
    method glFrustumf_6($left is copy, $right is copy, $bottom is copy, $top is copy, $zNear is copy, $zFar is copy) {
        return;
    }
    method glGenTextures_3($n is copy, $textures is copy, $offset is copy) {
        return;
    }
    method glGenTextures_2($n is copy, $textures is copy) {
        return;
    }
    method glGetError_0() {
        return 0;
    }
    method glGetIntegerv_3($pname is copy, $params is copy, $offset is copy) {
        return;
    }
    method glGetIntegerv_2($pname is copy, $params is copy) {
        return;
    }
    method glGetString_1($name is copy) {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method glHint_2($target is copy, $mode is copy) {
        return;
    }
    method glLightModelf_2($pname is copy, $param is copy) {
        return;
    }
    method glLightModelfv_3($pname is copy, $params is copy, $offset is copy) {
        return;
    }
    method glLightModelfv_2($pname is copy, $params is copy) {
        return;
    }
    method glLightf_3($light is copy, $pname is copy, $param is copy) {
        return;
    }
    method glLightfv_4($light is copy, $pname is copy, $params is copy, $offset is copy) {
        return;
    }
    method glLightfv_3($light is copy, $pname is copy, $params is copy) {
        return;
    }
    method glLineWidth_1($width is copy) {
        return;
    }
    method glLoadIdentity_0() {
        return;
    }
    method glLoadMatrixf_2($m is copy, $offset is copy) {
        return;
    }
    method glLoadMatrixf_1($m is copy) {
        return;
    }
    method glLogicOp_1($opcode is copy) {
        return;
    }
    method glMaterialf_3($face is copy, $pname is copy, $param is copy) {
        return;
    }
    method glMaterialfv_4($face is copy, $pname is copy, $params is copy, $offset is copy) {
        return;
    }
    method glMaterialfv_3($face is copy, $pname is copy, $params is copy) {
        return;
    }
    method glMatrixMode_1($mode is copy) {
        return;
    }
    method glMultMatrixf_2($m is copy, $offset is copy) {
        return;
    }
    method glMultMatrixf_1($m is copy) {
        return;
    }
    method glMultiTexCoord4f_5($target is copy, $s is copy, $t is copy, $r is copy, $q is copy) {
        return;
    }
    method glNormal3f_3($nx is copy, $ny is copy, $nz is copy) {
        return;
    }
    method glNormalPointer_3($type is copy, $stride is copy, $pointer is copy) {
        return;
    }
    method glOrthof_6($left is copy, $right is copy, $bottom is copy, $top is copy, $zNear is copy, $zFar is copy) {
        return;
    }
    method glPixelStorei_2($pname is copy, $param is copy) {
        return;
    }
    method glPointSize_1($size is copy) {
        return;
    }
    method glPolygonOffset_2($factor is copy, $units is copy) {
        return;
    }
    method glPopMatrix_0() {
        return;
    }
    method glPushMatrix_0() {
        return;
    }
    method glReadPixels_7($x is copy, $y is copy, $width is copy, $height is copy, $format is copy, $type is copy, $pixels is copy) {
        return;
    }
    method glRotatef_4($angle is copy, $x is copy, $y is copy, $z is copy) {
        return;
    }
    method glRotatex_4($angle is copy, $x is copy, $y is copy, $z is copy) {
        return;
    }
    method glSampleCoverage_2($value is copy, $invert is copy) {
        return;
    }
    method glScalef_3($x is copy, $y is copy, $z is copy) {
        return;
    }
    method glScalex_3($x is copy, $y is copy, $z is copy) {
        return;
    }
    method glScissor_4($x is copy, $y is copy, $width is copy, $height is copy) {
        return;
    }
    method glShadeModel_1($mode is copy) {
        return;
    }
    method glStencilFunc_3($func is copy, $ref is copy, $mask is copy) {
        return;
    }
    method glStencilMask_1($mask is copy) {
        return;
    }
    method glStencilOp_3($fail is copy, $zfail is copy, $zpass is copy) {
        return;
    }
    method glTexCoordPointer_4($size is copy, $type is copy, $stride is copy, $pointer is copy) {
        return;
    }
    method glTexEnvf_3($target is copy, $pname is copy, $param is copy) {
        return;
    }
    method glTexEnvfv_4($target is copy, $pname is copy, $params is copy, $offset is copy) {
        return;
    }
    method glTexEnvfv_3($target is copy, $pname is copy, $params is copy) {
        return;
    }
    method glTexImage2D_9($target is copy, $level is copy, $internalformat is copy, $width is copy, $height is copy, $border is copy, $format is copy, $type is copy, $pixels is copy) {
        return;
    }
    method glTexParameterf_3($target is copy, $pname is copy, $param is copy) {
        return;
    }
    method glTexParameteri_3($target is copy, $pname is copy, $param is copy) {
        return;
    }
    method glTexSubImage2D_9($target is copy, $level is copy, $xoffset is copy, $yoffset is copy, $width is copy, $height is copy, $format is copy, $type is copy, $pixels is copy) {
        return;
    }
    method glTranslatef_3($x is copy, $y is copy, $z is copy) {
        return;
    }
    method glVertexPointer_4($size is copy, $type is copy, $stride is copy, $pointer is copy) {
        return;
    }
    method glViewport_4($x is copy, $y is copy, $width is copy, $height is copy) {
        return;
    }
    method glBegin_1($i is copy) {
        return;
    }
    method glEnd_0() {
        return;
    }
    method glVertex3f_3($f is copy, $f2 is copy, $f3 is copy) {
        return;
    }
    method glPolygonMode_2($i is copy, $i1 is copy) {
        return;
    }
}


JR.register('org::allbinary::device::NullGL10', org::allbinary::device::NullGL10);

