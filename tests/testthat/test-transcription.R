test_that("manual and AI datasets have 30 distinct x values", {
  typed <- read.csv(
    system.file("extdata", "typed.csv",
                package = "ecquadMonica")
  )
  
  ai <- read.csv(
    system.file("extdata", "ai.csv",
                package = "ecquadMonica")
  )
  
  expect_equal(nrow(typed), 30L)
  expect_equal(nrow(ai), 30L)
  
  expect_equal(length(unique(typed$x)), 30L)
  expect_equal(length(unique(ai$x)), 30L)
  
  expect_equal(sort(typed$x), sort(ai$x))
  expect_false(anyNA(typed$y))
})