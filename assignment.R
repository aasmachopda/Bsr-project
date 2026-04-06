# 
Day <- 1:15
Defective_c <- c(3,5,2,6,4,1,7,3,5,4,2,6,3,8,4)
df <- data.frame(Day, Defective_c)
df
n<- 50
p<- 0.70 
dbinom(5,n,p)
max_defective <-max(Defective_c)
x<-1:max_defective
x
mean<- n*p #1. finding mean
mean

variance <- n*p*(1-p)#1. variance
variance
sd<-sqrt(variance) #1. standard deviation
sd
probabilities <- dbinom (x,n,p)
probabilities
binom_df <-data.frame(defective_chips = x, Probability = probabilities)
binom_df
prob_exact_10<- dbinom(10,n, p)
prob_exact_10# 2.exact value of ten


#3. diagramm ploting
barplot(probabilities,
        names.arg = x,
        main = "Binomial Distribution (n=50, p= 0.70)",
        xlab = "Number of Defective Chips",
        ylab = "Probability",
        col= "lightblue")


#=======pbinom function======= 


# 4. atleast 5 chips is defective 

pbinom(5,n,p,lower.tail=FALSE)
# second method
1-pbinom(5,n,p) #easy

# 5. atmost 4 chips defective
dbinom(0,n,p)+dbinom(1,n,p)+dbinom(2,n,p)+dbinom(3,n,p)+dbinom(4,n,p)#dbinom(2,n,p)
#pbinom(2,n,p)
pbinom(4,n,p)


# 6.more than 
1-pbinom(6,n,p)

#7, less than 
pbinom(7,n,p)
