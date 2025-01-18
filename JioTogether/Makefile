.PHONY: generate-api-backend-local

# Generate API client from local backend
# Requires openapi-generator-cli to be installed (brew install openapi-generator) and backend to be running
generate-api-backend-local:
	openapi-generator-cli generate -g dart-dio -i http://localhost:5002/swagger/doc.json -o ./lib/api_client/jiotogether_backend --additional-properties=pubName=jiotogether_backend
	cd ./lib/api_client/jiotogether_backend && flutter pub get && flutter pub run build_runner build --delete-conflicting-outputs

