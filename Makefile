.PHONY: run test test-a2a deploy clean

run:
	bun src/index.ts

test: test.sh
	bash test.sh

test-a2a: test-a2a.sh
	bash test-a2a.sh

deploy:
	gcloud run deploy illustra-ts \
	--source . \
	--region asia-south1 \
	--port 8080 \
	--set-env-vars-file .env \
	--allow-unauthenticated

clean:
	rm -rf node_modules