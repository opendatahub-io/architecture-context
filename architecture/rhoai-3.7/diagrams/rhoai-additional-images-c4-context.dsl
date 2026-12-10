workspace {
    model {
        releaseEngineer = person "RHOAI Release Engineer" "Maintains the RHOAI release and disconnected mirror configuration"

        additionalImages = softwareSystem "rhoai-additional-images" "Placeholder repository for additional RHOAI images that the manifests don't reference (no images listed on rhoai-3.7)" {
            readme = container "README.md" "States the repository's intent; the only artifact" "Markdown"
        }

        releaseTooling = softwareSystem "RHOAI Release / Mirror-set Tooling" "Builds the operator bundle related-images and the disconnected mirror set" "Internal RHOAI"
        buildConfig = softwareSystem "RHOAI-Build-Config" "bundle/additional-images-patch.yaml lists extra images (toolbox, proxyv2, mariadb, oauth-proxy, ...)" "Internal RHOAI"

        releaseEngineer -> additionalImages "Would maintain the additional image list"
        additionalImages -> releaseTooling "Supplies the additional image list (intended; currently empty)" "Git, build-time"
        buildConfig -> releaseTooling "Supplies the additional images patch" "Git, build-time"
    }

    views {
        systemContext additionalImages "SystemContext" {
            include *
            autoLayout
        }

        container additionalImages "Containers" {
            include *
            autoLayout
        }

        styles {
            element "Internal RHOAI" {
                background #7ed321
            }
        }
    }
}
