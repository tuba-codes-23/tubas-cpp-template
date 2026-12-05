#!/bin/bash

start_time=$(date +%s)
WORK_DIR=`pwd`

if [ -d "./bin" ]; then
    echo "Cleaning old bin directory..."
    rm -rf ./bin
fi
echo "Creating bin..."
mkdir bin

if [ -d "./build" ]; then
    echo "Cleaning old build..."
    rm -rf ./build
fi
echo "Creating build directory..."
mkdir build

cd build
echo "Building {{project_name}}..."
if [[ -z "$CMAKEFLAGS" ]]; then
    ### from ./build
    cmake ../ 
    cmake --build .
else
    echo "using custom cmake flags: $CMAKEFLAGS"
    ### from ./build
    cmake ../ $CMAKEFLAGS
    cmake --build .
fi

### from ./build
echo "Installing {{project_name}} binaries..."
mv ./bin/* ../bin/.
cd ..

end_time=$(date +%s)
elapsed_time=$((end_time - start_time))

echo "{{project_name}} build finished in $elapsed_time seconds!"
