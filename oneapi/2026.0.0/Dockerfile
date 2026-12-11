ARG UBUNTU_VERSION=22.04
ARG CUDA_VERSION=12.3.2
FROM ubuntu:${UBUNTU_VERSION} AS builder
ENV DEBIAN_FRONTEND=noninteractive

# Tunables
ARG INTEL_ONEAPI_VERSION=2026.0.0.564
ARG CMAKE_VERSION=3.29.6

RUN apt update && \
    apt upgrade -y && \
    # Installing what we need:
    # wget             is to download cmake and Intel OneAPI compiler installers
    # curl             is to download the NVIDIA add-on
    # ca-certificates  is for HTTPS certificates
    apt install --no-install-recommends -y wget curl ca-certificates && \
    # Download and install Intel OneAPI standalone compiler
    wget --no-verbose -O /tmp/intel_dpcpp.sh https://registrationcenter-download.intel.com/akdlm/IRC_NAS/e2f4cda3-8891-4d0e-bf60-00d19c4e3e27/intel-dpcpp-cpp-compiler-${INTEL_ONEAPI_VERSION}_offline.sh && \
    echo "4a40e1919aaf5e473290d1bdbff98a41ee0ee69baef3f5ed7040c34a94344bb8 /tmp/intel_dpcpp.sh" > /tmp/checksum.txt && \
    sha256sum --check /tmp/checksum.txt && \
    sh /tmp/intel_dpcpp.sh -a --action install --components intel.oneapi.lin.dpcpp-cpp-compiler --silent --eula accept && \
    # Install Cmake
    wget -O /tmp/install-cmake -q https://github.com/Kitware/CMake/releases/download/v${CMAKE_VERSION}/cmake-${CMAKE_VERSION}-linux-x86_64.sh && \
    chmod +x /tmp/install-cmake && \
    /tmp/install-cmake --skip-license --prefix=/usr/local && \
    # Install the NVIDIA adapter built from SYCL 7.0.0
    curl --fail-with-body -L "https://github.com/fbarbari/oneapi-plugins/releases/download/release-45/oneapi-ur-cuda-linux-x86_64-2026.0.sh" -o /tmp/oneapi-ur-cuda-linux-x86_64-2026.0.sh && \
    echo "b3167379ee4675c65cc9e78c528b5e649b4fb15efbdae66100046aae28aff8bd  /tmp/oneapi-ur-cuda-linux-x86_64-2026.0.sh" | sha256sum -c - && \
    chmod +x /tmp/oneapi-ur-cuda-linux-x86_64-2026.0.sh && \
    /tmp/oneapi-ur-cuda-linux-x86_64-2026.0.sh --oneapi-root /opt/intel/oneapi

FROM nvidia/cuda:${CUDA_VERSION}-devel-ubuntu${UBUNTU_VERSION}
COPY --from=builder /opt/intel /opt/intel
COPY --from=builder /usr/local/bin /usr/local/bin
COPY --from=builder /usr/local/share /usr/local/share

COPY entrypoint.sh /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
