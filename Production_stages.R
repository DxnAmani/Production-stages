#Generate a sequence of 200 input levels
x<-seq(from=.05,to=10,by=0.05)

#Calculate the tpp
tpp<- 5*x+x^2-0.1*(x^3)

#calculate the app
app<-tpp/x

#calculate the mpp
mpp<-5+2*x-0.3*(x^2)

#plot of tpp varies with x
plot(x,tpp,type="l",main = "Tpp Vs Input level",xlab = "Input level",ylab = "TPP")

#calculate the elasticity
elasticity<-mpp/app

#finding stage boundaries

#stage 1:From x=0 to where AP is maximized (MP=AP)
app_max_index<-which.max(app)#gives the position where app is maximum.
app_max_select<-x[app_max_index]#which value of x coincides with maximum app

#stage 2:from where AP is maximum to where MP =0
mpp_zero_index<-which.min(abs(mpp))#gives position where mpp is minimum.
mpp_zero_select<-x[mpp_zero_index]#which value of x coincides with minimum mpp

#draw vertical lines on the plot at these points to divide it into phases
plot(x,tpp,type="l",main = "Tpp Vs Input level",xlab = "Input level",ylab = "TPP")
    abline(v=app_max_select,col="red",lty=2,lwd=1.5)
    abline(v=mpp_zero_select,col="blue",lty=2,lwd=1.5)
#label the divided portions(stages)
par(mfrow = c(1, 2))   # 1 row, 2 columns
plot(x,tpp,type="l",main = "Tpp Vs Input level",xlab = "Input level",ylab = "TPP")
    abline(v=app_max_select,col="red",lty=2,lwd=1.5)
    abline(v=mpp_zero_select,col="blue",lty=2,lwd=1.5)
    text(4,20,"Stage I",col="red",cex=0.8)#labels stage I
    text(7,20,"Stage II",col="red",cex=0.8)#labels stage II
    text(9.5,20,"Stage III",col="red",cex=0.8)#labels stage III
    legend("bottomright",legend=c("tpp","App=0","mpp=0"), col=c("black","red","blue"),lwd=1,cex = 0.5)
#plot 2(app and mpp against x)
maximum_app<-which.max(app)
position_in_x<-x[maximum_app]
    
plot(x, mpp,type="l",main = "products Vs. Input level",xlab ="input level", ylab="products",col="green",lwd=2)
    lines(x,app,col="blue",lwd=1.5)
    abline(v=position_in_x,lty=2,lwd=1.5,col="red")
    abline(h=0,lty=2,lwd=1,col="gray")
    legend("bottomleft",legend = c("mpp","app"),col=c("green","blue"),lwd = 1.5,cex = 1)
    
#plot for factor elasticity
e<-mpp/app
plot(x,e,type="l",main = "factor elasticity",xlab = "input level",ylab="elasticity",lty=1,lwd=1)
