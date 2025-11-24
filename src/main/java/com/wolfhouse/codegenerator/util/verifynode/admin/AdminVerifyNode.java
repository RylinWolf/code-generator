package com.wolfhouse.codegenerator.util.verifynode.admin;

import com.wolfhouse.codegenerator.mvc.mediator.UserAdminAuthMediator;

/**
 * @author Rylin Wolf
 */
public class AdminVerifyNode {
    public static IsAdminVerifyNode isAdmin(UserAdminAuthMediator mediator, Boolean reversed) {
        return new IsAdminVerifyNode(mediator, reversed);
    }

    public static AdminNameNotExistVerifyNode nameExist(UserAdminAuthMediator mediator, String adminName) {
        return new AdminNameNotExistVerifyNode(adminName, mediator);
    }
}
