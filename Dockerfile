# Usage:
#
# docker build -t binwalk .
# docker run --rm -ti -v $binaries_dir:/work -w /work binwalk binwalk [-e --run-as=root] mybinaryfile.bin
# (note: make sure $binaries_dir can be writable by the user in the container)
#
FROM python:alpine AS builder
RUN apk add --no-cache git
RUN git clone -b v2.3.4 https://github.com/refirmlabs/binwalk
RUN pip wheel ./binwalk

FROM python:alpine
COPY --from=builder /binwalk*.whl /
RUN pip install /binwalk*.whl
CMD binwalk
