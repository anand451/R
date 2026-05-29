1 Write a R program for different types of data structures in R.  
# 1. Vector (one-dimensional, same type)  
vec <- c(10, 20, 30, 40, 50)  
print("Vector:")  
print(vec)  
# 2. Matrix (2D, same type)  
mat <- matrix(1:9, nrow = 3, ncol = 3)  
print("Matrix:")  
print(mat)  
# 3. Array (multi-dimensional, same type)  
arr <- array(1:12, dim = c(3, 2, 2))  
print("Array:")  
print(arr)  
# 4. List (collection of different types)  
lst <- list(Name = "Megha", Age = 22, Marks = c(90, 85, 88))  
print("List:")  
print(lst)  
# 5. Data Frame (tabular data, different column types allowed)  
df <- data.frame(  
ID = c(1, 2, 3),  
Name = c("Ravi", "Sneha", "Kiran"),  
Score = c(85, 92, 78)  
)  
print("Data Frame:")  
print(df)  
# 6. Factor (categorical data)  
colors <- factor(c("Red", "Blue", "Green", "Red", "Blue"))  
print("Factor:")  
print(colors) 


2 Write a R program that include variables, constants, datatypes.  
# 1. Variables (assigned using <- or =)  
name <- "xyz"        
age <- 22              
height <- 5.4          
# character variable  
# numeric (integer-like)  
# numeric (double)  
is_student <- TRUE    # logical  
# Printing variables  
print("Variables:")  
print(name)  
print(age)  
print(height)  
print(is_student)  
# 2. Constants  
# In R, constants are usually just values assigned to variables   
# that we don't change later.  
PI <- 3.14159  
GRAVITY <- 9.8  
print("Constants:")  
print(PI)  
print(GRAVITY)  
# 3. Data Types Examples  
num_var <- 25           
# numeric  
int_var <- as.integer(25)   # integer  
char_var <- "Hello R"  # character  
log_var <- FALSE        
# logical  
complex_var <- 2 + 3i  # complex number  
print("Data Types:")  
print(num_var)  
print(int_var)  
print(char_var)  
print(log_var)  
print(complex_var)  
# Checking the type of variables  
print("Checking Types:")  
print(class(num_var))        
print(class(int_var))        
print(class(char_var))       
print(class(log_var))        
# "numeric"  
# "integer"  
# "character"  
# "logical"  
print(class(complex_var))   # "complex" 


3 Write a R program that include different operators, control structures, default values for  
arguments, returning complex objects  
print("Implementation of different operators, control structures, default values for arguments,  
returning complex objects")   
add<-function(a,b=c(1,3,5,7))   
{   
res<-a+b   
return(res)   
}   
myvec1<-c(2,4,6,8)   
myvec2<-c(11,12,13,14)   
z<-add(myvec1,myvec2)   
cat("Result of vectors\n")   
print(z)   
result<-ifelse(test=(z%%2==0),yes="Even",no="Odd")   
print(result)  


4  Write R program for quick sort implementation, binary search tree.  
#Quick Sort:   
print("Implementation of Quick Sort")   
QuickSort<-function(x){   
if(length(x)<=1){   
return (x)}   
pivot<-x[1]   
rest<-x[-1]   
pivot_less<-QuickSort(rest[rest<pivot])   
pivot_greater<-QuickSort(rest[rest>pivot])   
return(c(pivot_less,pivot,pivot_greater))   
}   
x<-c(11,-1,25,100,37,8)   
QuickSort(x)  
#Binary search tree   
print("Implementation of binary search tree")   
Node<-function(key){   
list(left=NULL,key=key,right=NULL)   
}   
Insert<-function(root,key){   
if(is.null(root)){   
return(Node(key))   
}else if(root$key>key){   
root$left<-Insert(root$left,key)   
}else if(root$key<key){   
root$right<-Insert(root$right,key)   
}else{   
cat("Element already exist\n")   
}   
return(root)   
}   
Inorder<-function(root){   
if(!is.null(root))   
{   
Inorder(root$left)   
print(root$key)   
Inorder(root$right)   
}   
}   
root=NULL   
root<-Insert(root,3)   
root<-Insert(root,7)root<-Insert(root,10)   
root<-Insert(root,15)   
root<-Insert(root,18)   
root<-Insert(root,20)   
root<-Insert(root,1)   
root<-Insert(root,2)   
Inorder(root) 


5.Write a R program for calculating cumulative sums,and products minima maxima and calculus. 
print("Calculating cumulative sums,products,minima and maxima.")  
x<-c(1,15,17,32,-1,0,14,18,27,2)  
csum<-cumsum(x)  
cprod<-cumprod(x)  
cmin<-cummin(x)  
cmax<-cummax(x)  
Result<-data.frame(x,csum,cprod,cmin,cmax)  
print(Result)  
print("Calculating the calculus")  
cal<-expression(x^3+5*x^2+x)  
result1<-D(cal,'x')  
cat("Differentiation\n")  
print(result1)  
Inte<-function(x){ 2 * x + x^2 + 5 * x^3}  
result2<-integrate(Inte,lower=0,upper=10)  
cat("Integration\n")  
print(result2) 


6. Write a R program for finding stationary distribution of markanovchains. 
transition<-  
matrix(data=c(0.2,0.6,0.2,0.3,0,0.7,0.5,0,0.5),nrow=3,ncol=3,byrow=TRUE)  
cat("Matrix\n")  
transition  
Stationary<-function(transition){  
stopifnot(is.matrix(transition)&(nrow(transition)==ncol(transition))&&all((transition>=0)&(transition<=1)))  
p<-diag(nrow(transition))-transition  
A<-rbind(t(p),rep(1,ncol(p)))  
b<-c(rep(0,nrow(p)),1)  
res<-qr.solve(A,b)  
names(res)<-paste0("State",1:nrow(p))  
return(res)  
}  
result<-Stationary(transition)  
cat("Stationary distribution\n")  
result 


7 Write a R program that include linear algebra operations on vectors and matrices.  
# 1. VECTORS  
vec1 <- c(2, 4, 6)  
vec2 <- c(1, 3, 5)  
# Vector addition  
add_vec <- vec1 + vec2  
print("Vector Addition:")  
print(add_vec)  
# Vector subtraction  
sub_vec <- vec1 - vec2  
print("Vector Subtraction:")  
print(sub_vec)  
# Dot product  
dot_product <- sum(vec1 * vec2)  
print("Dot Product of vec1 and vec2:")  
print(dot_product)  
# Scalar multiplication  
scalar_mul <- 3 * vec1  
print("Scalar Multiplication (3 * vec1):")  
print(scalar_mul)  
# -------------------------------  
# 2. MATRICES  
mat1 <- matrix(c(1, 2, 3, 4), nrow = 2, byrow = TRUE)  
mat2 <- matrix(c(5, 6, 7, 8), nrow = 2, byrow = TRUE)  
print("Matrix 1:")  
print(mat1)  
print("Matrix 2:")  
print(mat2)  
# Matrix addition  
mat_add <- mat1 + mat2  
print("Matrix Addition:")  
print(mat_add)  
# Matrix subtraction  
mat_sub <- mat1 - mat2  
print("Matrix Subtraction:")  
print(mat_sub)  
# Matrix multiplication (element-wise)  
mat_elem_mul <- mat1 * mat2  
print("Element-wise Multiplication:")  
print(mat_elem_mul)  
# Matrix multiplication (algebraic)  
mat_mul <- mat1 %*% mat2  
print("Matrix Multiplication (mat1 %*% mat2):")  
print(mat_mul)  
# Transpose of a matrix  
mat_transpose <- t(mat1)  
print("Transpose of Matrix 1:")  
print(mat_transpose)  
# Determinant of a matrix  
det_mat1 <- det(mat1)  
print("Determinant of Matrix 1:")  
print(det_mat1)  
# Inverse of a matrix (if non-singular)  
solve(mat1)  


8.  Write a R program for any visual representation of anobject with creating graphs using graphic  
functions: Plot(), Hist(), Linechart(), Pie(), Boxplot(), Scatterplots().  
#Plot()   
print("Creating graph using Plot() function")   
x<-c(10,20,30,40,50)   
y<-c(35,45,55,65,75)   
plot(x,y,col="purple",xlab="Heat",ylab="Temp",pch=8,cex=0.8,main="Relation between   
Heat and Temperature")  
#Hist()   
print("Creating graph using Hist() function")   
z<-c(2,8,5,3,0,7,6,9,1)   
hist(z,col = "skyblue",xlab="Distance",xlim=c(0,10),ylim=c(0,5),breaks=5,border =   
"red",main = "Histogram of Distance")  
#Line Chart   
print("Creating graph using Line chart() function")   
p<-c(1,2,3,4,5,6,7)   
q<-c(3,8,7,5,7,1,2)   
plot(p,q,col="blue",xlab="Time",ylab="Distance",main = "Relation between Time and   
Distance",type = "l")  
#Pie()   
print("Creating graph using pie() function")   
v1<-c(5,8,9,3,4,2)   
v2<-c("Grapes","Mango","Apple","Kiwi","Pineapple","Watermelon")   
pie(v1,labels = v2,radius = 1,clockwise = FALSE,init.angle = 90,col =   
rainbow(length(v1)),main = "Fruits")   
legend("bottomleft",v2,fill=rainbow(length(v1)),cex=0.6)  
#Boxplot()   
print("Creating graph using Boxplot() function")   
x<-c(20,38,42,25,57,48,33,54,40,28)   
boxplot(x,col = "pink",ylab="Weight of students",main="Plotting Boxplot")


9  Write R program for with any data-set containing data frame objects, indexing and sub setting  
data frames, and employ manipulating and analyzing data.   
library(dplyr)   
print("Importing in-built dataset")   
input<-mtcars[1:5,1:11]   
print(input)   
print("Filter function")   
f 
ilter(input,am==0)   
print("Select function")   
select(input,wt)   
print("Arrange function")   
arrange(input,hp,descending=TRUE)   
print("Mutate function")   
mutate(input,ddisp=disp*2)   
print("Rename function")   
rename(input,weight=wt)   
print("Summary of dataset")   
summary(input)   
print("Summarizing dataset")   
summarize(input,mean(cyl))   
print("Distinct function")   
d<-distinct(input,gear)print(d)   
print("Histogram")   
hist(input$mpg,col="blue",main="Histogram representing mileage ") 


10. Write a program to create an any application of Linear Regression in multivariate context for predictive purpose 
print("Application of Linear Regression in multivariate context for predictive purpose")  
cat("mtcars dataset is loaded\n")  
mtcars  
input<-mtcars[c("mpg","wt","cyl")]  
x<-input[1:32, ]  
a<-lm(formula=mpg~wt+cyl,x)  
cat("Determining coefficients of regression model\n")  
a  
Y<-mtcars[c("wt","cyl")]  
nd<-Y[1:5, ]  
cat("Values to be predicted\n")  
nd  
result<-predict(a,nd)  
cat("Compare\n")  
compare<-data.frame(Predicted=result,actual=mtcars$mpg[1:5])  
compare 
