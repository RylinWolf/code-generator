package com.wolfhouse.codegenerator.config.util;

import com.wolfhouse.codegenerator.common.util.beanutil.ThrowUtil;
import com.wolfhouse.codegenerator.exception.ServiceException;
import jakarta.annotation.PostConstruct;
import org.springframework.context.annotation.Configuration;

/**
 * @author Rylin Wolf
 */
@Configuration
public class ThrowUtilConfig {
    @PostConstruct
    public void exceptionInit() {
        ThrowUtil.exceptionClazz = ServiceException.class;
    }
}
