#Load data
dat <- read.csv(
  'data/used_car_prices.csv')

#Inspect data
head(dat)
summary(dat)

X = dat$Mileage10K
y = dat$PriceK

#Section 1: Descriptive statistics
nrow(dat)
mean(y)
median(y)
sd(y)

hist(y,
    main="Used Car Prices",
    xlab="Price (in thousads)")

plot(X, y,
    main="Price vs. Mileage",
    xlab="Mileage (in ten-thousands)",
    ylab="Prices (in thousands)")

# Section 2: Confidence interval
t.test(y, conf.level = 0.95)

# Welch two-sample t test
t.test(y ~ Automatic,
       data = dat,
       var.equal = FALSE)

#Section 3: Simple regression
m1 <- lm(y ~ X,
         data = dat)
summary(m1)
plot(X, y,
     xlab = "Mileage (in ten-thousands)",
     ylab = "Prices (in thousands)")
abline(m1, col = "blue", lwd = 2)

# Section 4: Multiple regression
m2 <- lm(y ~ X +
           AgeYears + Automatic,
         data = dat)
summary(m2)

# Section 5: Interaction
m3 <- lm(y ~ X *
           Automatic + AgeYears,
         data = dat)
summary(m3)
