package com.wolfhouse.codegenerator.util.verifynode.common;

import com.wolfhouse.codegenerator.common.util.verify.VerifyException;
import com.wolfhouse.codegenerator.common.util.verify.VerifyStrategy;
import com.wolfhouse.codegenerator.util.verifynode.ServiceVerifyConstant;

/**
 * @author Rylin Wolf
 */
public class PhoneVerifyNode extends com.wolfhouse.codegenerator.common.util.verify.impl.PhoneVerifyNode {
    {
        this.allowNull = true;
        this.strategy = VerifyStrategy.WITH_CUSTOM_EXCEPTION;
        this.customException = new VerifyException(ServiceVerifyConstant.ILLEGAL_PHONE);
    }

    public PhoneVerifyNode(String t) {
        this.target(t);
    }
}
