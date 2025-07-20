#! /bin/bash

docker login

# # Build & push backend services
# for svc in user product cart order; do
#   cd backend/$svc-service
#   docker build -t prag1402/devops-ecommerce-$svc-service:latest . --env-file .env
#   docker push prag1402/devops-ecommerce-$svc-service:latest
#   cd -
# done

BUILD_ARGS=""
    while IFS='=' read -r key value; do
      if [[ ! -z "$key" && ! "$key" =~ ^# ]]; then # Ignore empty lines and comments
        BUILD_ARGS+="--build-arg $key=\"$value\" "
      fi
    done < ./frontend/.env


# Frontend
cd frontend
docker build -t prag1402/devops-ecommerce-frontend:latest $BUILD_ARGS .
docker push prag1402/devops-ecommerce-frontend:latest
cd -