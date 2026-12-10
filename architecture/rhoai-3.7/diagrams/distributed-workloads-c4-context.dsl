workspace "distributed-workloads (RHOAI 3.7)" "Universal training images and the distributed workloads E2E test suite" {
    model {
        user = person "Data Scientist" "Runs workbenches and submits distributed TrainJobs"

        dw = softwareSystem "distributed-workloads" "RHOAI universal training images (CPU, CUDA, ROCm), used as Jupyter workbench and Trainer v2 runtime images" {
            cudaImage = container "odh-th-torch-cuda-py312" "Universal NVIDIA CUDA training/workbench image: Training Hub, PyTorch 2.13, vLLM, DeepSpeed, flash-attn, NCCL, OpenMPI + SSH launcher" "Container image (Python 3.12)"
            cpuImage = container "odh-th-torch-cpu-py312" "Universal CPU training/workbench image: Training Hub, PyTorch 2.13, OpenMPI + SSH launcher" "Container image (Python 3.12)"
            rocmImage = container "odh-th-torch-rocm-py312" "Universal AMD ROCm 7.14 training/workbench image: Training Hub, PyTorch 2.12, DeepSpeed, RCCL; no MPI/SSH" "Container image (Python 3.12)"
            entrypoint = container "entrypoint-universal.sh" "Starts JupyterLab on 8888/TCP if NOTEBOOK_ARGS is set, otherwise execs the provided command" "Shell"
            mpiWrapper = container "openshift-uid-exec.sh" "mpirun/mpiexec wrapper: registers arbitrary UID, waits for hostfile DNS, launches OpenMPI over SSH" "Shell"
            sshd = container "sshd (mpiuser)" "Port 2222/TCP, public key only, used for OpenMPI worker launch (CPU, CUDA)" "OpenSSH"
            e2eTests = container "E2E test suite" "Validates Trainer v2, KFTO v1, KubeRay, Kueue, NetworkPolicy, TLS profile and runtime image pinning (not shipped)" "Go 1.26"
        }

        trainer = softwareSystem "Kubeflow Trainer v2" "opendatahub-io/trainer: ClusterTrainingRuntimes and ImageStreams reference these images" "Internal RHOAI"
        notebookCtrl = softwareSystem "Notebook controller / odh-dashboard" "Offers the images as workbenches and injects NOTEBOOK_ARGS" "Internal RHOAI"
        notebooks = softwareSystem "Notebooks workbench images" "Jupyter minimal cpu/cuda/rocm base images (digest-pinned)" "Internal RHOAI"
        aipcc = softwareSystem "AIPCC base images" "Accelerator runtime and Python 3.12 on RHEL 9.8 (indirect base)" "Internal RHOAI"
        pipelinesComponents = softwareSystem "pipelines-components" "KFP fine-tuning components use the image as base_image" "Internal RHOAI"
        kueue = softwareSystem "Kueue" "Admission and quota for TrainJobs, PyTorchJobs, RayJobs (tested)" "Internal RHOAI"
        kuberay = softwareSystem "KubeRay / CodeFlare" "Ray-based training (tested)" "Internal RHOAI"
        kfto = softwareSystem "Training Operator (KFTO v1)" "Legacy PyTorchJob training (tested)" "Internal RHOAI"

        k8s = softwareSystem "Kubernetes API" "OpenShift API server" "External"
        rhaiPypi = softwareSystem "RHEL AI PyPI index" "console.redhat.com public-rhai rhoai/3.6 wheels" "External"
        konflux = softwareSystem "Konflux" "Hermetic multi-arch image builds (Hermeto/cachi2 prefetch)" "External"
        storage = softwareSystem "S3 / Hugging Face / MLflow" "Customer-controlled model, dataset, checkpoint and tracking services" "External"

        user -> notebookCtrl "Selects workbench image" "HTTPS/443, OpenShift OAuth"
        user -> dw "Writes training code in workbench (JupyterLab)" "HTTPS/443 via platform gateway"
        dw -> k8s "Creates and watches TrainJobs (Kubeflow SDK, E2E tests)" "HTTPS/6443, TLS 1.2+"
        trainer -> dw "Runs images as TrainJob runtime, overrides command"
        notebookCtrl -> dw "Runs images as workbench, injects NOTEBOOK_ARGS" "HTTP/8888"
        pipelinesComponents -> dw "Uses image as base_image"
        dw -> notebooks "Built FROM (BASE_IMAGE)"
        notebooks -> aipcc "Built FROM"
        dw -> rhaiPypi "Installs Python wheels at build time"
        konflux -> dw "Builds and publishes to quay.io/rhoai"
        dw -> storage "Loads data/models, uploads checkpoints, tracks experiments" "HTTPS/443"
        dw -> trainer "Validates runtimes, NetworkPolicy, TLS profile (E2E tests)"
        dw -> kueue "Validates queueing (E2E tests)"
        dw -> kuberay "Validates Ray training (E2E tests)"
        dw -> kfto "Validates PyTorchJob training (E2E tests)"

        entrypoint -> cudaImage "Entrypoint of"
        entrypoint -> cpuImage "Entrypoint of"
        entrypoint -> rocmImage "Entrypoint of"
        mpiWrapper -> sshd "Launches OpenMPI workers" "SSH/2222, public key, no host key verification"
        cudaImage -> storage "Model/dataset I/O" "HTTPS/443"
        e2eTests -> k8s "Drives cluster APIs" "HTTPS/6443"
    }

    views {
        systemContext dw "SystemContext" {
            include *
            autoLayout
        }

        container dw "Containers" {
            include *
            autoLayout
        }

        styles {
            element "Person" {
                shape person
                background #08427b
                color #ffffff
            }
            element "External" {
                background #999999
            }
            element "Internal RHOAI" {
                background #7ed321
            }
        }
    }
}
