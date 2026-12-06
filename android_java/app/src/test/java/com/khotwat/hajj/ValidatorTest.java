package com.khotwat.hajj;

import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertNull;

import com.khotwat.hajj.data.Validator;

import org.junit.Test;

public class ValidatorTest {
    @Test public void validEmailPasses() { assertNull(Validator.email("haj@example.com")); }
    @Test public void badEmailFails() { assertNotNull(Validator.email("haj@")); }
    @Test public void emptyEmailFails() { assertNotNull(Validator.email("  ")); }
    @Test public void shortPasswordFails() { assertNotNull(Validator.password("1234567")); }
    @Test public void longPasswordPasses() { assertNull(Validator.password("12345678")); }
    @Test public void shortNameFails() { assertNotNull(Validator.name("ab")); }
    @Test public void phoneWithSpacesPasses() { assertNull(Validator.phone("55 123 4567")); }
    @Test public void shortPhoneFails() { assertNotNull(Validator.phone("123")); }
}
