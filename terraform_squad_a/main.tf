resource "google_artifact_registry_repository" "frontend_repo" {
  location      = var.region
  repository_id = "reskilling-hackathon-frontend"
  description   = "Repositorio para la imagen Docker del frontend"
  format        = "DOCKER"
}


resource "google_cloud_run_v2_service" "name" {
    name     = "frontend"
    location = var.region
    project  = var.project_id
    deletion_protection = false
    template {
        service_account = var.sa
        containers {
        image = "${var.frontend_image_name}"
        
        ports {
            container_port = 8080
        }

        env {
            name  = "BACKEND_SERVICE"
            value = var.backend_service_url 
        }
        }
}
}

resource "google_cloud_run_v2_service_iam_member" "public_access" {
  location = google_cloud_run_v2_service.name.location
  name     = google_cloud_run_v2_service.name.name
  project  = google_cloud_run_v2_service.name.project
  role     = "roles/run.invoker"
  member   = "allUsers" 
}


resource "google_project_iam_member" "hackaton_sa_developer_connect_viewer" {
  project = var.project_id
  role    = "roles/developerconnect.readTokenAccessor" 
  member  = "serviceAccount:${var.sa}"
}

resource "google_project_iam_member" "hackaton_sa_run_services_get" {
  project = var.project_id
  role    = "roles/run.developer" 
  member  = "serviceAccount:${var.sa}"
}

resource "google_project_iam_member" "hackaton_sa_service_account_user" {
  project = var.project_id
  role    = "roles/iam.serviceAccountUser" 
  member  = "serviceAccount:${var.sa}"
}
