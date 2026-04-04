#!/bin/bash
gcloud container clusters get-credentials nap-demo --region "${TF_VAR_project_region}" --project "${TF_VAR_project_id}"
