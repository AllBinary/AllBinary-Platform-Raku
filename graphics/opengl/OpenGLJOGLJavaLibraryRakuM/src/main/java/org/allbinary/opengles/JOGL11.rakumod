# Generated Code Do Not Modify
# package org.allbinary.opengles
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::opengles::JOGL10;
need javax::microedition::khronos::opengles::GL11;
my $jci_JOGL11;

class org::allbinary::opengles::JOGL11 is org::allbinary::opengles::JOGL10 does javax::microedition::khronos::opengles::GL11 {
    has $.jf_gl11 is rw = Any;

    submethod TWEAK() { $jci_JOGL11 or org::allbinary::opengles::JOGL11.jclinit; }

    method jclinit() {
        return if $jci_JOGL11;
        $jci_JOGL11 = True;
        org::allbinary::opengles::JOGL10.jclinit;
    }

    method initFields_JOGL11() {
        self;
    }
    method jinit_JOGL11_1($gl is copy) {
        self.jinit_JOGL11_2($gl, $gl);
        self;
    }
    method jinit_JOGL11_2($gl is copy, $gl2 is copy) {
        self.jinit_JOGL10_2($gl, $gl2);
        self.initFields_JOGL11();
        $!jf_gl11 = self.getJOGLGL_0();
        self;
    }
    method glBindBuffer_2($target is copy, $buffer is copy) {
        $!jf_gl11.glBindBuffer_2($target, $buffer);
    }
    method glBufferData_4($target is copy, $size is copy, $data is copy, $usage is copy) {
        $!jf_gl11.glBufferData_4($target, $size, $data, $usage);
    }
    method glBufferSubData_4($target is copy, $offset is copy, $size is copy, $data is copy) {
        $!jf_gl11.glBufferSubData_4($target, $offset, $size, $data);
    }
    method glClipPlanef_3($plane is copy, $equation is copy, $offset is copy) {
        $!jf_gl11.glClipPlanef_3($plane, $equation, $offset);
    }
    method glClipPlanef_2($plane is copy, $equation is copy) {
        $!jf_gl11.glClipPlanef_2($plane, $equation);
    }
    method glColor4ub_4($red is copy, $green is copy, $blue is copy, $alpha is copy) {
        $!jf_gl11.glColor4ub_4($red, $green, $blue, $alpha);
    }
    method glColorPointer_4($size is copy, $type is copy, $stride is copy, $offset is copy) {
        $!jf_gl11.glColorPointer_4($size, $type, $stride, $offset);
    }
    method glDeleteBuffers_3($n is copy, $buffers is copy, $offset is copy) {
        $!jf_gl11.glDeleteBuffers_3($n, $buffers, $offset);
    }
    method glDeleteBuffers_2($n is copy, $buffers is copy) {
        $!jf_gl11.glDeleteBuffers_2($n, $buffers);
    }
    method glDrawElements_4($mode is copy, $count is copy, $type is copy, $offset is copy) {
        $!jf_gl11.glDrawElements_4($mode, $count, $type, $offset);
    }
    method glGenBuffers_3($n is copy, $buffers is copy, $offset is copy) {
        $!jf_gl11.glGenBuffers_3($n, $buffers, $offset);
    }
    method glGenBuffers_2($n is copy, $buffers is copy) {
        $!jf_gl11.glGenBuffers_2($n, $buffers);
    }
    method glGetBufferParameteriv_4($target is copy, $pname is copy, $params is copy, $offset is copy) {
        $!jf_gl11.glGetBufferParameteriv_4($target, $pname, $params, $offset);
    }
    method glGetBufferParameteriv_3($target is copy, $pname is copy, $params is copy) {
        $!jf_gl11.glGetBufferParameteriv_3($target, $pname, $params);
    }
    method glGetClipPlanef_3($pname is copy, $eqn is copy, $offset is copy) {
        $!jf_gl11.glGetClipPlanef_3($pname, $eqn, $offset);
    }
    method glGetClipPlanef_2($pname is copy, $eqn is copy) {
        $!jf_gl11.glGetClipPlanef_2($pname, $eqn);
    }
    method glGetFloatv_3($pname is copy, $params is copy, $offset is copy) {
        $!jf_gl11.glGetFloatv_3($pname, $params, $offset);
    }
    method glGetFloatv_2($pname is copy, $params is copy) {
        $!jf_gl11.glGetFloatv_2($pname, $params);
    }
    method glGetLightfv_4($light is copy, $pname is copy, $params is copy, $offset is copy) {
        $!jf_gl11.glGetLightfv_4($light, $pname, $params, $offset);
    }
    method glGetLightfv_3($light is copy, $pname is copy, $params is copy) {
        $!jf_gl11.glGetLightfv_3($light, $pname, $params);
    }
    method glGetMaterialfv_4($face is copy, $pname is copy, $params is copy, $offset is copy) {
        $!jf_gl11.glGetMaterialfv_4($face, $pname, $params, $offset);
    }
    method glGetMaterialfv_3($face is copy, $pname is copy, $params is copy) {
        $!jf_gl11.glGetMaterialfv_3($face, $pname, $params);
    }
    method glGetTexEnviv_4($env is copy, $pname is copy, $params is copy, $offset is copy) {
        $!jf_gl11.glGetTexEnviv_4($env, $pname, $params, $offset);
    }
    method glGetTexEnviv_3($env is copy, $pname is copy, $params is copy) {
        $!jf_gl11.glGetTexEnviv_3($env, $pname, $params);
    }
    method glGetTexParameterfv_4($target is copy, $pname is copy, $params is copy, $offset is copy) {
        $!jf_gl11.glGetTexParameterfv_4($target, $pname, $params, $offset);
    }
    method glGetTexParameterfv_3($target is copy, $pname is copy, $params is copy) {
        $!jf_gl11.glGetTexParameterfv_3($target, $pname, $params);
    }
    method glGetTexParameteriv_4($target is copy, $pname is copy, $params is copy, $offset is copy) {
        $!jf_gl11.glGetTexParameteriv_4($target, $pname, $params, $offset);
    }
    method glGetTexParameteriv_3($target is copy, $pname is copy, $params is copy) {
        $!jf_gl11.glGetTexParameteriv_3($target, $pname, $params);
    }
    method glIsBuffer_1($buffer is copy) {
        return $!jf_gl11.glIsBuffer_1($buffer);
    }
    method glIsEnabled_1($cap is copy) {
        return $!jf_gl11.glIsEnabled_1($cap);
    }
    method glIsTexture_1($texture is copy) {
        return $!jf_gl11.glIsTexture_1($texture);
    }
    method glNormalPointer_3($type is copy, $stride is copy, $offset is copy) {
        $!jf_gl11.glNormalPointer_3($type, $stride, $offset);
    }
    method glPointParameterf_2($pname is copy, $param is copy) {
        $!jf_gl11.glPointParameterf_2($pname, $param);
    }
    method glPointParameterfv_3($pname is copy, $params is copy, $offset is copy) {
        $!jf_gl11.glPointParameterfv_3($pname, $params, $offset);
    }
    method glPointParameterfv_2($pname is copy, $params is copy) {
        $!jf_gl11.glPointParameterfv_2($pname, $params);
    }
    method glTexCoordPointer_4($size is copy, $type is copy, $stride is copy, $offset is copy) {
        $!jf_gl11.glTexCoordPointer_4($size, $type, $stride, $offset);
    }
    method glTexEnvi_3($target is copy, $pname is copy, $param is copy) {
        $!jf_gl11.glTexEnvi_3($target, $pname, $param);
    }
    method glTexEnviv_4($target is copy, $pname is copy, $params is copy, $offset is copy) {
        $!jf_gl11.glTexEnviv_4($target, $pname, $params, $offset);
    }
    method glTexEnviv_3($target is copy, $pname is copy, $params is copy) {
        $!jf_gl11.glTexEnviv_3($target, $pname, $params);
    }
    method glTexParameterfv_4($target is copy, $pname is copy, $params is copy, $offset is copy) {
        $!jf_gl11.glTexParameterfv_4($target, $pname, $params, $offset);
    }
    method glTexParameterfv_3($target is copy, $pname is copy, $params is copy) {
        $!jf_gl11.glTexParameterfv_3($target, $pname, $params);
    }
    method glTexParameteri_3($target is copy, $pname is copy, $param is copy) {
        $!jf_gl11.glTexParameteri_3($target, $pname, $param);
    }
    method glTexParameteriv_4($target is copy, $pname is copy, $params is copy, $offset is copy) {
        $!jf_gl11.glTexParameteriv_4($target, $pname, $params, $offset);
    }
    method glTexParameteriv_3($target is copy, $pname is copy, $params is copy) {
        $!jf_gl11.glTexParameteriv_3($target, $pname, $params);
    }
    method glTexParameterxv_4($target is copy, $pname is copy, $params is copy, $offset is copy) {
        $!jf_gl11.glTexParameteriv_4($target, $pname, $params, $offset);
    }
    method glVertexPointer_4($size is copy, $type is copy, $stride is copy, $offset is copy) {
        $!jf_gl11.glVertexPointer_4($size, $type, $stride, $offset);
    }
}


JR.register('org::allbinary::opengles::JOGL11', org::allbinary::opengles::JOGL11);

