# Remove old data
sudo rm -rf data images
echo "> Old data directories removed"

# Create new data directories
mkdir data images
echo "> New data directories created"

# Set permissions
sudo chmod -R a+rxw images
sudo chown -R $USER:$USER images
echo "> New data directories permissions set"