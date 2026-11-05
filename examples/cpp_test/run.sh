echo "setting up source and build locations"
cmake -S . -B build
echo "buildnig"
cmake --build build
echo " rubnning mpi and OMP test on rank 2 and thread count 2"
OMP_NUM_THREADS=2 mpirun -np 2 ./build/cpp_test
echo " test sucess "
