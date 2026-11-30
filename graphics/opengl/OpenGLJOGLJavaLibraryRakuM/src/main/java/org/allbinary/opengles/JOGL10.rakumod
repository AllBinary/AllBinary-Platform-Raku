# Generated Code Do Not Modify
# package org.allbinary.opengles
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::khronos::opengles::GL10;
my $jci_JOGL10;

class org::allbinary::opengles::JOGL10 is java::lang::Object does javax::microedition::khronos::opengles::GL10 {
    has $.jf_RED is rw = Any;
    has $.jf_GREEN is rw = Any;
    has $.jf_BLUE is rw = Any;
    has $.jf_ALPHA is rw = Any;
    has $.jf_PNAME is rw = Any;
    has $.jf__PNAME is rw = Any;
    has $.jf_PARAM is rw = Any;
    has $.jf_PARAMS is rw = Any;
    has $.jf_LIGHT is rw = Any;
    has $.jf_FACE is rw = Any;
    has $.jf_TARGET is rw = Any;
    has $.jf_gl10 is rw = Any;
    has $.jf_glu is rw = Any;
    has $.jf_GL_LINE is rw = 0;
    has $.jf_GL_QUAD_STRIP is rw = 0;

    submethod TWEAK() { $jci_JOGL10 or org::allbinary::opengles::JOGL10.jclinit; }

    method jclinit() {
        return if $jci_JOGL10;
        $jci_JOGL10 = True;
    }

    method initFields_JOGL10() {
        $!jf_RED = 'red: ';
        $!jf_GREEN = ' green: ';
        $!jf_BLUE = ' blue: ';
        $!jf_ALPHA = ' alpha: ';
        $!jf_PNAME = 'pname: ';
        $!jf__PNAME = ' pname: ';
        $!jf_PARAM = ' param: ';
        $!jf_PARAMS = ' params: ';
        $!jf_LIGHT = 'light: ';
        $!jf_FACE = 'face: ';
        $!jf_TARGET = 'target: ';
        self;
    }
    method jinit_JOGL10_2($gl is copy, $gl2 is copy) {
        self.jinit_Object_0();
        self.initFields_JOGL10();
        $!jf_gl10 = $gl2;
        $!jf_glu = JR.c('com::jogamp::opengl::glu::GLU').createGLU_1($!jf_gl10);
        $!jf_GL_LINE = JR.c('com::jogamp::opengl::GL2').jsget_GL_LINE;
        $!jf_GL_QUAD_STRIP = JR.c('com::jogamp::opengl::GL2').jsget_GL_QUAD_STRIP;
        self;
    }
    method getJOGLGL_0() {
        return $!jf_gl10;
    }
    method glActiveTexture_1($texture is copy) {
        $!jf_gl10.glActiveTexture_1($texture);
    }
    method glAlphaFunc_2($func is copy, $ref is copy) {
        $!jf_gl10.glAlphaFunc_2($func, $ref);
    }
    method glBindTexture_2($target is copy, $texture is copy) {
        $!jf_gl10.glBindTexture_2($target, $texture);
    }
    method glBlendFunc_2($sfactor is copy, $dfactor is copy) {
        $!jf_gl10.glBlendFunc_2($sfactor, $dfactor);
    }
    method glClear_1($mask is copy) {
        $!jf_gl10.glClear_1($mask);
    }
    method glClearColor_4($red is copy, $green is copy, $blue is copy, $alpha is copy) {
        $!jf_gl10.glClearColor_4($red, $green, $blue, $alpha);
    }
    method glClearDepthf_1($depth is copy) {
        $!jf_gl10.glClearDepthf_1($depth);
    }
    method glClearStencil_1($s is copy) {
        $!jf_gl10.glClearStencil_1($s);
    }
    method glClientActiveTexture_1($texture is copy) {
        $!jf_gl10.glClientActiveTexture_1($texture);
    }
    method glColor4f_4($red is copy, $green is copy, $blue is copy, $alpha is copy) {
        $!jf_gl10.glColor4f_4($red, $green, $blue, $alpha);
    }
    method glColorMask_4($red is copy, $green is copy, $blue is copy, $alpha is copy) {
        $!jf_gl10.glColorMask_4($red, $green, $blue, $alpha);
    }
    method glColorPointer_4($size is copy, $type is copy, $stride is copy, $pointer is copy) {
        $!jf_gl10.glColorPointer_4($size, $type, $stride, $pointer);
    }
    method glCompressedTexImage2D_8($target is copy, $level is copy, $internalformat is copy, $width is copy, $height is copy, $border is copy, $imageSize is copy, $data is copy) {
        $!jf_gl10.glCompressedTexImage2D_8($target, $level, $internalformat, $width, $height, $border, $imageSize, $data);
    }
    method glCompressedTexSubImage2D_9($target is copy, $level is copy, $xoffset is copy, $yoffset is copy, $width is copy, $height is copy, $format is copy, $imageSize is copy, $data is copy) {
        $!jf_gl10.glCompressedTexSubImage2D_9($target, $level, $xoffset, $yoffset, $width, $height, $format, $imageSize, $data);
    }
    method glCopyTexImage2D_8($target is copy, $level is copy, $internalformat is copy, $x is copy, $y is copy, $width is copy, $height is copy, $border is copy) {
        $!jf_gl10.glCopyTexImage2D_8($target, $level, $internalformat, $x, $y, $width, $height, $border);
    }
    method glCopyTexSubImage2D_8($target is copy, $level is copy, $xoffset is copy, $yoffset is copy, $x is copy, $y is copy, $width is copy, $height is copy) {
        $!jf_gl10.glCopyTexSubImage2D_8($target, $level, $xoffset, $yoffset, $x, $y, $width, $height);
    }
    method glCullFace_1($mode is copy) {
        $!jf_gl10.glCullFace_1($mode);
    }
    method glDeleteTextures_3($n is copy, $textures is copy, $offset is copy) {
        $!jf_gl10.glDeleteTextures_3($n, $textures, $offset);
    }
    method glDeleteTextures_2($n is copy, $textures is copy) {
        $!jf_gl10.glDeleteTextures_2($n, $textures);
    }
    method glDepthFunc_1($func is copy) {
        $!jf_gl10.glDepthFunc_1($func);
    }
    method glDepthMask_1($flag is copy) {
        $!jf_gl10.glDepthMask_1($flag);
    }
    method glDepthRangef_2($zNear is copy, $zFar is copy) {
        $!jf_gl10.glDepthRangef_2($zNear, $zFar);
    }
    method glDisable_1($cap is copy) {
        $!jf_gl10.glDisable_1($cap);
    }
    method glDisableClientState_1($array is copy) {
        $!jf_gl10.glDisableClientState_1($array);
    }
    method glDrawArrays_3($mode is copy, $first is copy, $count is copy) {
        $!jf_gl10.glDrawArrays_3($mode, $first, $count);
    }
    method glDrawElements_4($mode is copy, $count is copy, $type is copy, $indices is copy) {
        $!jf_gl10.glDrawElements_4($mode, $count, $type, $indices);
    }
    method glEnable_1($cap is copy) {
        $!jf_gl10.glEnable_1($cap);
    }
    method glEnableClientState_1($array is copy) {
        $!jf_gl10.glEnableClientState_1($array);
    }
    method glFinish_0() {
        $!jf_gl10.glFinish_0();
    }
    method glFlush_0() {
        $!jf_gl10.glFlush_0();
    }
    method glFogf_2($pname is copy, $param is copy) {
        $!jf_gl10.glFogf_2($pname, $param);
    }
    method glFogfv_3($pname is copy, $params is copy, $offset is copy) {
        $!jf_gl10.glFogfv_3($pname, $params, $offset);
    }
    method glFogfv_2($pname is copy, $params is copy) {
        $!jf_gl10.glFogfv_2($pname, $params);
    }
    method glFrontFace_1($mode is copy) {
        $!jf_gl10.glFrontFace_1($mode);
    }
    method glFrustumf_6($left is copy, $right is copy, $bottom is copy, $top is copy, $zNear is copy, $zFar is copy) {
        $!jf_gl10.glFrustumf_6($left, $right, $bottom, $top, $zNear, $zFar);
    }
    method glGenTextures_3($n is copy, $textures is copy, $offset is copy) {
        $!jf_gl10.glGenTextures_3($n, $textures, $offset);
    }
    method glGenTextures_2($n is copy, $textures is copy) {
        $!jf_gl10.glGenTextures_2($n, $textures);
    }
    method glGetError_0() {
        return $!jf_gl10.glGetError_0();
    }
    method glGetIntegerv_3($pname is copy, $params is copy, $offset is copy) {
        $!jf_gl10.glGetIntegerv_3($pname, $params, $offset);
    }
    method glGetIntegerv_2($pname is copy, $params is copy) {
        $!jf_gl10.glGetIntegerv_2($pname, $params);
    }
    method glGetString_1($name is copy) {
        return $!jf_gl10.glGetString_1($name);
    }
    method glHint_2($target is copy, $mode is copy) {
        $!jf_gl10.glHint_2($target, $mode);
    }
    method glLightModelf_2($pname is copy, $param is copy) {
        $!jf_gl10.glLightModelf_2($pname, $param);
    }
    method glLightModelfv_3($pname is copy, $params is copy, $offset is copy) {
        $!jf_gl10.glLightModelfv_3($pname, $params, $offset);
    }
    method glLightModelfv_2($pname is copy, $params is copy) {
        $!jf_gl10.glLightModelfv_2($pname, $params);
    }
    method glLightf_3($light is copy, $pname is copy, $param is copy) {
        $!jf_gl10.glLightf_3($light, $pname, $param);
    }
    method glLightfv_4($light is copy, $pname is copy, $params is copy, $offset is copy) {
        $!jf_gl10.glLightfv_4($light, $pname, $params, $offset);
    }
    method glLightfv_3($light is copy, $pname is copy, $params is copy) {
        $!jf_gl10.glLightfv_3($light, $pname, $params);
    }
    method glLineWidth_1($width is copy) {
        $!jf_gl10.glLineWidth_1($width);
    }
    method glLoadIdentity_0() {
        $!jf_gl10.glLoadIdentity_0();
    }
    method glLoadMatrixf_2($m is copy, $offset is copy) {
        $!jf_gl10.glLoadMatrixf_2($m, $offset);
    }
    method glLoadMatrixf_1($m is copy) {
        $!jf_gl10.glLoadMatrixf_1($m);
    }
    method glLogicOp_1($opcode is copy) {
        $!jf_gl10.glLogicOp_1($opcode);
    }
    method glMaterialf_3($face is copy, $pname is copy, $param is copy) {
        $!jf_gl10.glMaterialf_3($face, $pname, $param);
    }
    method glMaterialfv_4($face is copy, $pname is copy, $params is copy, $offset is copy) {
        $!jf_gl10.glMaterialfv_4($face, $pname, $params, $offset);
    }
    method glMaterialfv_3($face is copy, $pname is copy, $params is copy) {
        $!jf_gl10.glMaterialfv_3($face, $pname, $params);
    }
    method glMatrixMode_1($mode is copy) {
        $!jf_gl10.glMatrixMode_1($mode);
    }
    method glMultMatrixf_2($m is copy, $offset is copy) {
        $!jf_gl10.glMultMatrixf_2($m, $offset);
    }
    method glMultMatrixf_1($m is copy) {
        $!jf_gl10.glMultMatrixf_1($m);
    }
    method glMultiTexCoord4f_5($target is copy, $s is copy, $t is copy, $r is copy, $q is copy) {
        $!jf_gl10.glMultiTexCoord4f_5($target, $s, $t, $r, $q);
    }
    method glNormal3f_3($nx is copy, $ny is copy, $nz is copy) {
        $!jf_gl10.glNormal3f_3($nx, $ny, $nz);
    }
    method glNormalPointer_3($type is copy, $stride is copy, $pointer is copy) {
        $!jf_gl10.glNormalPointer_3($type, $stride, $pointer);
    }
    method glOrthof_6($left is copy, $right is copy, $bottom is copy, $top is copy, $zNear is copy, $zFar is copy) {
        $!jf_gl10.glOrthof_6($left, $right, $bottom, $top, $zNear, $zFar);
    }
    method glPixelStorei_2($pname is copy, $param is copy) {
        $!jf_gl10.glPixelStorei_2($pname, $param);
    }
    method glPointSize_1($size is copy) {
        $!jf_gl10.glPointSize_1($size);
    }
    method glPolygonOffset_2($factor is copy, $units is copy) {
        $!jf_gl10.glPolygonOffset_2($factor, $units);
    }
    method glPopMatrix_0() {
        $!jf_gl10.glPopMatrix_0();
    }
    method glPushMatrix_0() {
        $!jf_gl10.glPushMatrix_0();
    }
    method glReadPixels_7($x is copy, $y is copy, $width is copy, $height is copy, $format is copy, $type is copy, $pixels is copy) {
        $!jf_gl10.glReadPixels_7($x, $y, $width, $height, $format, $type, $pixels);
    }
    method glRotatef_4($angle is copy, $x is copy, $y is copy, $z is copy) {
        $!jf_gl10.glRotatef_4($angle, $x, $y, $z);
    }
    method glRotatex_4($angle is copy, $x is copy, $y is copy, $z is copy) {
        $!jf_gl10.glRotatef_4($angle, $x, $y, $z);
    }
    method glSampleCoverage_2($value is copy, $invert is copy) {
        $!jf_gl10.glSampleCoverage_2($value, $invert);
    }
    method glScalef_3($x is copy, $y is copy, $z is copy) {
        $!jf_gl10.glScalef_3($x, $y, $z);
    }
    method glScalex_3($x is copy, $y is copy, $z is copy) {
        $!jf_gl10.glScalef_3($x, $y, $z);
    }
    method glScissor_4($x is copy, $y is copy, $width is copy, $height is copy) {
        $!jf_gl10.glScissor_4($x, $y, $width, $height);
    }
    method glShadeModel_1($mode is copy) {
        $!jf_gl10.glShadeModel_1($mode);
    }
    method glStencilFunc_3($func is copy, $ref is copy, $mask is copy) {
        $!jf_gl10.glStencilFunc_3($func, $ref, $mask);
    }
    method glStencilMask_1($mask is copy) {
        $!jf_gl10.glStencilMask_1($mask);
    }
    method glStencilOp_3($fail is copy, $zfail is copy, $zpass is copy) {
        $!jf_gl10.glStencilOp_3($fail, $zfail, $zpass);
    }
    method glTexCoordPointer_4($size is copy, $type is copy, $stride is copy, $pointer is copy) {
        $!jf_gl10.glTexCoordPointer_4($size, $type, $stride, $pointer);
    }
    method glTexEnvf_3($target is copy, $pname is copy, $param is copy) {
        $!jf_gl10.glTexEnvf_3($target, $pname, $param);
    }
    method glTexEnvfv_4($target is copy, $pname is copy, $params is copy, $offset is copy) {
        $!jf_gl10.glTexEnvfv_4($target, $pname, $params, $offset);
    }
    method glTexEnvfv_3($target is copy, $pname is copy, $params is copy) {
        $!jf_gl10.glTexEnvfv_3($target, $pname, $params);
    }
    method glTexImage2D_9($target is copy, $level is copy, $internalformat is copy, $width is copy, $height is copy, $border is copy, $format is copy, $type is copy, $pixels is copy) {
        $!jf_gl10.glTexImage2D_9($target, $level, $internalformat, $width, $height, $border, $format, $type, $pixels);
    }
    method glTexParameterf_3($target is copy, $pname is copy, $param is copy) {
        $!jf_gl10.glTexParameterf_3($target, $pname, $param);
    }
    method glTexParameteri_3($target is copy, $pname is copy, $param is copy) {
        $!jf_gl10.glTexParameteri_3($target, $pname, $param);
    }
    method glTexSubImage2D_9($target is copy, $level is copy, $xoffset is copy, $yoffset is copy, $width is copy, $height is copy, $format is copy, $type is copy, $pixels is copy) {
        $!jf_gl10.glTexSubImage2D_9($target, $level, $xoffset, $yoffset, $width, $height, $format, $type, $pixels);
    }
    method glTranslatef_3($x is copy, $y is copy, $z is copy) {
        $!jf_gl10.glTranslatef_3($x, $y, $z);
    }
    method glVertexPointer_4($size is copy, $type is copy, $stride is copy, $pointer is copy) {
        $!jf_gl10.glVertexPointer_4($size, $type, $stride, $pointer);
    }
    method glViewport_4($x is copy, $y is copy, $width is copy, $height is copy) {
        $!jf_gl10.glViewport_4($x, $y, $width, $height);
    }
    method glBegin_1($i is copy) {
        $!jf_gl10.glBegin_1($i);
    }
    method glEnd_0() {
        $!jf_gl10.glEnd_0();
    }
    method glVertex3f_3($f is copy, $f2 is copy, $f3 is copy) {
        $!jf_gl10.glVertex3f_3($f, $f2, $f3);
    }
    method glPolygonMode_2($i is copy, $i1 is copy) {
        $!jf_gl10.glPolygonMode_2($i, $i1);
    }
}


JR.register('org::allbinary::opengles::JOGL10', org::allbinary::opengles::JOGL10);

