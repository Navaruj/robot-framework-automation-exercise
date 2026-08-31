# Foundational Robot Framework E-commerce Test Automation

> Foundational Selenium automation learning portfolio by Navaruj.

Portfolio project demonstrating maintainable web UI automation for the [Automation Exercise](https://automationexercise.com/) demo e-commerce application.

## Highlights

- Robot Framework with SeleniumLibrary
- Page Object-style reusable keywords and centralized locators
- Smoke and regression tags
- Data-driven negative login coverage
- Headless execution in GitHub Actions
- Robot Framework HTML logs and reports as CI artifacts

## Project structure

```text
.
├── .github/workflows/       # GitHub Actions CI
├── docs/                    # Test strategy and documentation
├── resources/
│   ├── common.resource      # Browser setup and teardown
│   └── pages/               # Page-level locators and keywords
├── tests/
│   ├── authentication/
│   ├── cart/
│   └── products/
├── variables/               # Environment configuration
├── results/                 # Generated reports (ignored by Git)
└── requirements.txt
```

## Prerequisites

- Python 3.10 or newer
- Google Chrome

Selenium Manager resolves the matching Chrome driver automatically.

## Setup

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

## Run tests

Run all tests:

```bash
robot --outputdir results tests
```

Run only the smoke suite in headless Chrome:

```bash
robot --variable HEADLESS:true --include smoke --outputdir results tests
```

Run a single suite:

```bash
robot --outputdir results tests/products/product_search_tests.robot
```

Open `results/report.html` for the summary and `results/log.html` for detailed execution logs.

## Test design

Test cases describe business behavior. Browser actions and locators are kept in page resource files so changes are maintained in one place. See [the test plan](docs/test-plan.md) for current and planned coverage.

## Application under test

Automation Exercise is a public practice website. This repository is an independent learning project and is not affiliated with the site owner.

## Current test coverage

- Product search
- Add product to cart
- Invalid login credentials
