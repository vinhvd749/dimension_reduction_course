library("fastICA")
musicmix01<-readWave("my_1.wav");
musicmix01_vector<-as.matrix(musicmix01@left);

musicmix02<-readWave("my_2.wav");
musicmix02_vector<-as.matrix(musicmix02@left);

# cut them to the same length
musicmix01_vector = musicmix01_vector[1000000:2000000];
musicmix02_vector = musicmix02_vector[1000000:2000000];

# Mix the music with some random weights
mix_1 <- 0.7 * musicmix01_vector + 0.3 * musicmix02_vector;
mix_2 <- 0.3 * musicmix01_vector + 0.6 * musicmix02_vector;

# Write the mixed music to a file
musicmix01@left<-as.vector(mix_1);
musicmix01@right<-as.vector(mix_1);
writeWave(musicmix01,"my_mix_1.wav");

musicmix02@left<-as.vector(mix_2);
musicmix02@right<-as.vector(mix_2);
writeWave(musicmix02,"my_mix_2.wav");


# plot mixed music
#plot(mix_1, type="l", col="red")
#lines(mix_2, col="blue")



# Perform ICA
X <- cbind(mix_1, mix_2)
a <- fastICA(X, 2, alg.typ = "deflation",verbose = TRUE, method = "R")

scale = 1500
my_s = round(a$S*scale)

musicmix01@left<-as.vector(my_s[,1]);
musicmix01@right<-as.vector(my_s[,1]);
writeWave(musicmix01,"un_mix_1.wav");

musicmix02@left<-as.vector(my_s[,2]);
musicmix02@right<-as.vector(my_s[2]);
writeWave(musicmix02,"un_mix_2.wav");



S <- cbind(sin((1:1000)/20), rep((((1:200)-100)/100), 5))
S = S*100
A <- matrix(c(0.291, 0.6557, -0.5439, 0.5572), 2, 2)
X <- S %*% A
