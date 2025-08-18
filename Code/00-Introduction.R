# Packages -------------------------------------------------------

install.packages("ggplot2")
library(ggplot2)



# Calculator ----------------------------------------------------

2 + 5

4 * 8

2^3

sqrt(4)

log(4)

?log		   # help search with "?"



# Data structures -----------------------------------------------

# Assignment operators
x = 8
x

x <- 7
x

x + 5

2 * x


# Vectors
y <- c(1, 2, 3, 4, 5)
y

z <- c(6:10)
z

y + z

y * z

z[2]			      # second element of z
z[-2]		      	# all elements of z except the second
z[1:3]	      	# first, second, and third elements of z
z <- c(z, 11)  	# append value "11" to z

log(y)
sum(y)
which(z > 7)



# Data frames
v1 <- c("TNG", "DS9", "LD")
v2 <- c(1987, 1993, 2020)
v3 <- c(178, 176, 50)

dat <- data.frame(show = v1, release_year = v2, episodes = v3)
dat
dat[2, 3]       # element in second row and third column
dat[, 1]        # entire first column
dat$show
dat[, c(1, 3)]  # first and third columns
dat[1,]         # entire first row
dat[c(1, 3), ]  # first and third rows



# Data import/export ---------------------------------------------

save(dat, file = "my_data_frame.RData")
rm(dat)
dat
load(file = "my_data_frame.RData")
dat
write.csv(dat, file = "my_data_frame.csv")


?read.csv

#data <- read.csv(file = "filename.whatever", ...) 
#data <- read.csv(file = "C:\\Users\\tcook14\\Documents\\my_data.csv")
#data <- read.csv(file = "C:/Users/tcook14/Documents/my_data.csv")

# full file path not needed if file is in working directory
#data <- read.csv(file = "my_data.csv")
getwd()         # get working directory

penguins <- read.csv(file = "https://raw.githubusercontent.com/tylerlewiscook/UCO-AppliedRegression-Fall2025/refs/heads/main/Data/penguins.csv")
str(penguins)



