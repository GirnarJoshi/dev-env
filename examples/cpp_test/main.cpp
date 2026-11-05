#include <armadillo>
#include <iostream>
#include <mpi.h>
#include <omp.h>

int main(int argc, char **argv) {
  MPI_Init(&argc, &argv);

  int rank = 0, size = 0;
  MPI_Comm_rank(MPI_COMM_WORLD, &rank);
  MPI_Comm_size(MPI_COMM_WORLD, &size);

  // OpenMP: count how many threads this process gets
  int nthreads = 0;
#pragma omp parallel
  {
#pragma omp single
    nthreads = omp_get_num_threads();
  }

  // Armadillo: a determinant needs LAPACK, so this checks linking too
  arma::arma_rng::set_seed(rank);
  arma::mat A = arma::randu<arma::mat>(3, 3);
  double d = arma::det(A);

  std::cout << "MPI rank " << rank << " of " << size
            << " | OpenMP threads: " << nthreads
            << " | Armadillo det(A) = " << d << std::endl;

  MPI_Finalize();
  return 0;
}
