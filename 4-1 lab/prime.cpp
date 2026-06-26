#include<stdio.h>
#include<mpi.h>

int isPrime(int n)
{
    if (n < 2) return 0;

    for (int i = 2;i * i <= n;i++)
    {
        if (n % i == 0)
            return 0;
    }

    return 1;
}

int main(int argc, char* argv[])
{
    int rank, size;

    MPI_Init(&argc, &argv);

    MPI_Comm_rank(MPI_COMM_WORLD, &rank);
    MPI_Comm_size(MPI_COMM_WORLD, &size);

    int start = rank * 25 + 1;
    int end = start + 24;

    printf("Process %d:\n", rank);


    for (int i = start;i <= end;i++)
    {
        if (isPrime(i))
            printf("%d ", i);
    }

    printf("\n");

    MPI_Finalize();

    return 0;
}
