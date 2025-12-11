library("tuneR");
original<-readWave("the_entertainer.wav");
originalvector<-as.matrix(original@left);
nelements<-dim(originalvector)[1]*dim(originalvector)[2];
blocksize<-100;
nblocks<-floor(nelements/blocksize);
featuredata<-matrix(0,nblocks,blocksize);
for (blockindex in 1:nblocks)
{
  featuredata[blockindex,]<-t(originalvector[((blockindex-1)*blocksize+1):((blockindex-1)*blocksize+blocksize)]);
}

# -------------------your code begins here----------------

# Insert your code here to compute a PCA reconstruction of the feature data into 
# a new matrix called reconstructed_featuredata

# Compute the mean of the feature data
mean_featuredata<-apply(featuredata,2,mean);
# standardize the feature data
standardized_featuredata<-featuredata-mean_featuredata;
# Compute the covariance matrix of the standardized feature data
covariance_matrix<-cov(standardized_featuredata);
# Perform SVD on the covariance matrix
svd_result<-svd(covariance_matrix);
# Extract the principal components
principalcomponents<-svd_result$v;
# Project the feature data to the principal components
num_component_keep = 2
reconstructed_featuredata<-standardized_featuredata %*%
                            principalcomponents[,1:num_component_keep] %*%
                            t(principalcomponents[,1:num_component_keep]) + 
                          mean_featuredata;

# round to nearest integer
reconstructed_featuredata<-round(reconstructed_featuredata);  

# if any number larger than max(featuredata) or smaller than min(featuredata), 
# set it to max(featuredata) or min(featuredata)
reconstructed_featuredata[reconstructed_featuredata>max(featuredata)]<-max(featuredata);
reconstructed_featuredata[reconstructed_featuredata<min(featuredata)]<-min(featuredata);


# -------------------your code ends here----------------


reconstructedvector<-matrix(0,nblocks*blocksize,1);
for (blockindex in 1:nblocks)
{
  reconstructedvector[((blockindex-1)*blocksize+1):((blockindex-1)*blocksize+blocksize)]<-t(reconstructed_featuredata[blockindex,]);
}

reconstructedaudio<-original;
reconstructedaudio@left<-as.vector(reconstructedvector);

writeWave(reconstructedaudio,"pca_musicreconstruction.wav");
