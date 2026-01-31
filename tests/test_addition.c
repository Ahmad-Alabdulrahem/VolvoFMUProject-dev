#include "unity.h"
#include "addition.h"

void setUp(void)
{
    // Code to set up before each test
}

void tearDown(void)
{
    // Code to clean up after each test
}

void test_addition(void)
{
    int a = 5, b = 7;
    TEST_ASSERT_EQUAL(12, add(&a, &b));

    a = 0;
    b = 0;
    TEST_ASSERT_EQUAL(0, add(&a, &b));

    a = -3;
    b = -2;
    TEST_ASSERT_EQUAL(-5, add(&a, &b));
}

int main(void)
{
    UNITY_BEGIN();
    RUN_TEST(test_addition);
    return UNITY_END();
}
