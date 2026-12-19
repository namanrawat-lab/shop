# Acme shop

The Acme online shop: Drupal 11 with a custom cart, deployed by Azure Pipelines.
main is always deployable. Work on a short branch and open a pull request.

## Run it locally
composer install
vendor/bin/drush site:install --existing-config

Before a release, follow docs/release-checklist.md.

Test: ruleset check.
