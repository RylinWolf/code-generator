package com.wolfhouse.codegenerator.util.verifynode.common;

import com.wolfhouse.codegenerator.common.util.verify.VerifyException;
import com.wolfhouse.codegenerator.common.util.verify.VerifyStrategy;
import com.wolfhouse.codegenerator.common.util.verify.impl.StrLenVerifyNode;
import com.wolfhouse.codegenerator.util.verifynode.ServiceVerifyConstant;

/**
 * 密码验证节点
 *
 * @author Rylin Wolf
 */
public class PasswordVerifyNode extends StrLenVerifyNode {
    {
        this.allowNull = false;
        this.strategy = VerifyStrategy.WITH_CUSTOM_EXCEPTION;
        this.customException = new VerifyException(ServiceVerifyConstant.ILLEGAL_PASSWORD);
        min(8L).max(20L);
    }

    public PasswordVerifyNode(String target) {
        this.target(target);
    }
}
