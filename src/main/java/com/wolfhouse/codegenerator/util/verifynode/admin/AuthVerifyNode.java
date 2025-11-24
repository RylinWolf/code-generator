package com.wolfhouse.codegenerator.util.verifynode.admin;

import com.wolfhouse.codegenerator.mvc.mediator.UserAdminAuthMediator;

import java.util.Collection;

/**
 * @author Rylin Wolf
 */
public class AuthVerifyNode {
    public static AuthIdsExistVerifyNode idsExist(UserAdminAuthMediator mediator, Collection<Long> ids) {
        return new AuthIdsExistVerifyNode(ids, mediator);
    }
}
