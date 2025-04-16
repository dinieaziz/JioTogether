.PHONY: generate-api-backend-local

# Generate API client from local backend
# Requires openapi-generator-cli to be installed (brew install openapi-generator) and backend to be running
generate-api-backend-local:
	openapi-generator-cli generate \
		-g dart-dio \
		-i http://localhost:5002/swagger/doc.json \
		-o ./api_client/jiotogether_backend \
		--additional-properties=pubName=jiotogether_backend,excludeTests=true

	# Ensure build runner cleanup before regeneration
	cd ./api_client/jiotogether_backend && \
		flutter pub get && \
		flutter pub run build_runner clean && \
		flutter pub run build_runner build --delete-conflicting-outputs

	# Remove the generated test directory (not needed)
	rm -rf ./api_client/jiotogether_backend/test

	# Final pub get to ensure all dependencies are up to date
	flutter pub get


