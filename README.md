Because I cannot run Linux ARM64 syscalls on my Macbook, I run them inside a Linux container using Docker.

Use the provided Dockerfile:

``` shell
docker build -t arm64-dev .
```


Once ready, open a shell inside the docker container using the `arm` script:

``` shell
./arm
```

Inside the shell, use the Makefile to run a specific program:

``` shell
# given a program named myprogram.s
make TARGET=myprogram run
```

..and use the same Makefile to clean artifacts:

``` shell
make TARGET=myprogram clean
```
