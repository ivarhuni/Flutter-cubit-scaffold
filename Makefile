.PHONY: setup generate watch clean run test lint format

## First-time project setup
setup:
	flutter pub get
	dart run build_runner build --delete-conflicting-outputs

## Run code generation (chopper, json_serializable)
generate:
	dart run build_runner build --delete-conflicting-outputs

## Watch for changes and regenerate automatically
watch:
	dart run build_runner watch --delete-conflicting-outputs

## Generate platform directories (run once after cloning)
platforms:
	flutter create . --org com.example

## Clean build artifacts
clean:
	flutter clean
	dart run build_runner clean

## Run the app
run:
	flutter run

## Run all tests
test:
	flutter test

## Run linter
lint:
	flutter analyze

## Format code
format:
	dart format lib/ test/

## Run all checks before committing
check: format lint test
