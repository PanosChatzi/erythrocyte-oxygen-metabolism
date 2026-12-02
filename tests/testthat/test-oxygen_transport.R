# Tests for compute_oxygen_capacity
test_that("compute_oxygen_capacity returns expected value for standard inputs", {
  result <- compute_oxygen_capacity(bind = 1.39, hb = 15, sat = 0.972, po2 = 100)
  expected <- (1.39 * 15 * 0.972) + (0.0225 * (100 / 7.50062))
  expect_equal(result, expected)
})

test_that("compute_oxygen_capacity returns positive value for valid inputs", {
  result <- compute_oxygen_capacity(bind = 1.34, hb = 12, sat = 0.9, po2 = 80)
  expect_true(result > 0)
})

# Tests for compute_oxygen_capacity_2
test_that("compute_oxygen_capacity_2 returns expected value for standard inputs", {
  result <- compute_oxygen_capacity_2(bind = 1.36, hb = 150, sat = 0.972, po2 = 100)
  expected <- (1.36 * 150 * 0.972) + (0.03 * 100)
  expect_equal(result, expected)
})

test_that("compute_oxygen_capacity_2 returns higher value when hemoglobin increases", {
  result1 <- compute_oxygen_capacity_2(hb = 150)
  result2 <- compute_oxygen_capacity_2(hb = 160)
  expect_true(result2 > result1)
})

# Tests for compute_oxygen_dash
test_that("compute_oxygen_dash returns positive value for standard inputs", {
  result <- compute_oxygen_dash(po2 = 100, hct = 0.45, sat = 0.972)
  expect_true(result > 0)
})

test_that("compute_oxygen_dash returns expected value in mL O2 / 100 mL blood (mL O2 / dL)", {
  result <- compute_oxygen_dash(
    po2 = 100,
    hct = 0.45,
    sat = 0.972,
    blood_hb = 150,
    temp = 37,
    water_plasma = 0.94,
    water_rbc = 0.65
  )

  blood_w <- (1 - 0.45) * 0.94 + 0.45 * 0.65
  ao2 <- (1.37 - 0.0137 * (37 - 37) + 0.00058 * ((37 - 37)^2)) * ((10^(-6)) / 0.94)
  hb <- 150 / 64458
  erythro_hb <- hb / 0.45
  expected <- (blood_w * ao2 * 100 + 4 * 0.45 * erythro_hb * 0.972) * 22.256 * 100

  expect_equal(result, expected, tolerance = 1e-6)
  expect_true(result > 15 && result < 25)
})

test_that("compute_oxygen_dash increases with higher saturation", {
  result1 <- compute_oxygen_dash(sat = 0.9)
  result2 <- compute_oxygen_dash(sat = 0.95)
  expect_true(result2 > result1)
})

# Tests for compute_oxygen_delivery
test_that("compute_oxygen_delivery converts units and returns mL O2 / min", {
  result <- compute_oxygen_delivery(co = 5, total.oxygen = 20)
  expect_equal(result, 1000)
})

test_that("compute_oxygen_delivery uses default cardiac output of 5 L/min", {
  result <- compute_oxygen_delivery(total.oxygen = 20)
  expect_equal(result, 1000)
})

test_that("compute_oxygen_delivery composes cleanly with compute_oxygen_dash", {
  content <- compute_oxygen_dash()
  result <- compute_oxygen_delivery(co = 5, total.oxygen = content)
  expect_equal(result, 5 * content * 10)
})

test_that("compute_oxygen_delivery is exported in rbcOxy namespace", {
  expect_true("compute_oxygen_delivery" %in% getNamespaceExports("rbcOxy"))
})

test_that("compute_oxygen_delivery increases with higher cardiac output", {
  result1 <- compute_oxygen_delivery(co = 5, total.oxygen = 20)
  result2 <- compute_oxygen_delivery(co = 6, total.oxygen = 20)
  expect_true(result2 > result1)
})
